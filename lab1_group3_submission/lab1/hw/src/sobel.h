#ifndef SOBEL_H
#define SOBEL_H

#include "util.h"

/* HLS datatypes / streams */
#include "ap_int.h"
#include "hls_stream.h"

/*
 * Set this to the Width and Height used in the C/RTL Co-Simulation.
 * It only sizes the m_axi "depth" hint used by the cosim memory model,
 * so it must be >= the image size passed via sim.argv in hls.cfg.
 * The real hardware uses the runtime W/H arguments (up to 4096x4096).
 */
#define RTL_SIM_WIDTH  128
#define RTL_SIM_HEIGHT 128

/*
 * Maximum supported image width. Sizes the on-chip line buffers.
 * Must be >= the largest width we ever feed (assignment requires 4096,
 * the testbench allows up to MAX_IMAGE_WIDTH).
 */
#define SOBEL_MAX_WIDTH MAX_IMAGE_WIDTH

/*
 * Fixed-point datatypes (integer / scale-1/32 fixed point).
 *
 *   gray_t : grayscale value scaled by 32, i.e. g32 = 7*r + 23*g + 2*b.
 *            Range [0, 32*255] = [0, 8160]  -> 14 bits, exact.
 *   conv_t : signed accumulator for the Gx/Gy convolutions and the
 *            magnitude. Max |Gx| = 4*8160 = 32640, |Gx|+|Gy| <= 65280,
 *            both fit in a signed 18-bit integer (+-131071).
 *
 * Because the grayscale weights and the Sobel kernels are exact in this
 * 1/32 fixed-point grid, the whole pipeline is computed without any
 * rounding error relative to the real-valued specification.
 */
typedef ap_uint<14> gray_t;
typedef ap_int<18>  conv_t;

void hls_sobel(
		const int width,
		const int height,
		const pixel_t img_in[],
		uint8_t img_out[]
		);

#endif
