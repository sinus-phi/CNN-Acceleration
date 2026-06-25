#include "sobel.h"

/*
 * Edge detection with the Sobel operator, streaming dataflow implementation.
 *
 * The 3x3 Sobel kernels are separable:
 *      Gx = [1;2;1] * ([1 0 -1] * A)   ->  [[1,0,-1],[2,0,-2],[1,0,-1]]
 *      Gy = [1;0;-1] * ([1 2 1] * A)   ->  [[1,2,1],[0,0,0],[-1,-2,-1]]
 * Both Gx and Gy operate on the SAME 3x3 grayscale window, so a single
 * line-buffer / sliding-window stage produces the final output in one pass.
 *
 * The image is streamed through three dataflow processes connected by FIFOs:
 *      load_gray  ->  sobel_core  ->  store_result
 * so only two image rows are ever kept on chip (the line buffers), which is
 * what allows the kernel to support images up to 4096x4096 on the small
 * xc7z020 device.
 */


/* ---- Stage 1: read pixels from DRAM and convert to (scaled) grayscale ---- */
static void load_gray(
		const int N,
		const pixel_t *img_in,
		hls::stream<gray_t> &gray_s)
{
LOAD:
	for (int i = 0; i < N; i++) {
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_TRIPCOUNT min=16384 max=16777216
		pixel_t px = img_in[i];
		/* g32 = 7*r + 23*g + 2*b == 32 * (0.21875 r + 0.71875 g + 0.0625 b) */
		gray_t g = (gray_t)(px.r * 7 + px.g * 23 + px.b * 2);
		gray_s.write(g);
	}
}


/* ---- Stage 2: sliding-window Sobel with zero padding (single pass) ------- */
static void sobel_core(
		const int W,
		const int H,
		hls::stream<gray_t> &gray_s,
		hls::stream<uint8_t> &out_s)
{
	/* Two line buffers: the two image rows above the current input row. */
	gray_t row_m1[SOBEL_MAX_WIDTH];   /* input row (ir-1) */
	gray_t row_m2[SOBEL_MAX_WIDTH];   /* input row (ir-2) */
#pragma HLS BIND_STORAGE variable=row_m1 type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=row_m2 type=ram_2p impl=bram

	/* 3x3 window registers. Rows: m2 (top), m1 (mid), c0 (bottom). */
	/* Columns inside the window: index 0 = left, 1 = center, 2 = right. */
	gray_t w_m2_0, w_m2_1, w_m2_2;
	gray_t w_m1_0, w_m1_1, w_m1_2;
	gray_t w_c0_0, w_c0_1, w_c0_2;

	/*
	 * Iterate one extra row and one extra column (ir<=H, ic<=W) so the
	 * window has been fully shifted in to emit the last image row/column.
	 * Output pixel produced at iteration (ir,ic) is at (ir-1, ic-1).
	 */
ROW:
	for (int ir = 0; ir <= H; ir++) {
#pragma HLS LOOP_TRIPCOUNT min=129 max=4609
		/* Reset the column window at the start of every row (left zero pad). */
		w_m2_0 = w_m2_1 = w_m2_2 = 0;
		w_m1_0 = w_m1_1 = w_m1_2 = 0;
		w_c0_0 = w_c0_1 = w_c0_2 = 0;
COL:
		for (int ic = 0; ic <= W; ic++) {
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_TRIPCOUNT min=129 max=4609
			gray_t in_val = 0, up1 = 0, up2 = 0;

			if (ir < H && ic < W) {
				/* Normal pixel: read new sample, fetch the two above it. */
				in_val = gray_s.read();
				up1 = (ir >= 1) ? row_m1[ic] : (gray_t)0;
				up2 = (ir >= 2) ? row_m2[ic] : (gray_t)0;
				/* Advance the line buffers for the next row. */
				row_m2[ic] = up1;
				row_m1[ic] = in_val;
			} else if (ic < W) {
				/* ir == H: flushing bottom border, current row is zero pad. */
				up1 = row_m1[ic];
				up2 = row_m2[ic];
				in_val = 0;
			}
			/* else (ic == W): right border, everything stays zero. */

			/* Shift window left, insert the new right column at logical col ic. */
			w_m2_0 = w_m2_1; w_m2_1 = w_m2_2; w_m2_2 = up2;
			w_m1_0 = w_m1_1; w_m1_1 = w_m1_2; w_m1_2 = up1;
			w_c0_0 = w_c0_1; w_c0_1 = w_c0_2; w_c0_2 = in_val;

			if (ir >= 1 && ic >= 1) {
				/* Center pixel = (ir-1, ic-1). Promote to signed first. */
				conv_t a = (conv_t)w_m2_0, b = (conv_t)w_m2_1, c = (conv_t)w_m2_2;
				conv_t d = (conv_t)w_m1_0,                     f = (conv_t)w_m1_2;
				conv_t g = (conv_t)w_c0_0, h = (conv_t)w_c0_1, i = (conv_t)w_c0_2;

				/* Gx = [[1,0,-1],[2,0,-2],[1,0,-1]] */
				conv_t gx = (a - c) + ((d - f) << 1) + (g - i);
				/* Gy = [[1,2,1],[0,0,0],[-1,-2,-1]] */
				conv_t gy = (a + (b << 1) + c) - (g + (h << 1) + i);

				conv_t agx = (gx < 0) ? (conv_t)(-gx) : gx;
				conv_t agy = (gy < 0) ? (conv_t)(-gy) : gy;
				/* R = (|Gx|+|Gy|)/4, and undo the 32x grayscale scale: >>(2+5). */
				conv_t mag = (agx + agy) >> 7;
				out_s.write((uint8_t)mag);
			}
		}
	}
}


/* ---- Stage 3: write the resulting bytes back to DRAM --------------------- */
static void store_result(
		const int N,
		hls::stream<uint8_t> &out_s,
		uint8_t *img_out)
{
STORE:
	for (int i = 0; i < N; i++) {
#pragma HLS PIPELINE II=1
#pragma HLS LOOP_TRIPCOUNT min=16384 max=16777216
		img_out[i] = out_s.read();
	}
}


void hls_sobel(
		const int W,
		const int H,
		const pixel_t img_in[],
		uint8_t img_out[]
		)
{
	/*
	 * img_in and img_out live on SEPARATE AXI bundles. This lets the 8-bit
	 * output writes match their port width (so they can burst instead of
	 * issuing one single-beat transaction per byte), and lets reads and
	 * writes use two different HP ports in parallel.
	 */
#pragma HLS INTERFACE mode=m_axi port=img_in  bundle=gmem0 depth=(RTL_SIM_HEIGHT*RTL_SIM_WIDTH) offset=slave
#pragma HLS INTERFACE mode=m_axi port=img_out bundle=gmem1 depth=(RTL_SIM_HEIGHT*RTL_SIM_WIDTH) offset=slave
#pragma HLS INTERFACE mode=s_axilite port=img_in
#pragma HLS INTERFACE mode=s_axilite port=img_out
#pragma HLS INTERFACE mode=s_axilite port=W
#pragma HLS INTERFACE mode=s_axilite port=H
#pragma HLS INTERFACE mode=s_axilite port=return

	const int N = W * H;

#pragma HLS DATAFLOW
	hls::stream<gray_t>  gray_s;
#pragma HLS STREAM variable=gray_s depth=64
	hls::stream<uint8_t> out_s;
#pragma HLS STREAM variable=out_s depth=64

	load_gray(N, img_in, gray_s);
	sobel_core(W, H, gray_s, out_s);
	store_result(N, out_s, img_out);
}
