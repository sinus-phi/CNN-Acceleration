/*
 * Standalone CPU (scalar-C) baseline for the Sobel reference, timed on the
 * board's Cortex-A9. Mirrors the SW side of the lab's comparison: it runs the
 * provided ref_sobel() on a random image and reports wall-clock time.
 *
 *   ./sw_bench <width> <height> [reps]
 */
#include "util.h"
#include "ref_sobel.h"

int main(int argc, char **argv)
{
	if (argc < 3) {
		printf("usage: %s <width> <height> [reps]\n", argv[0]);
		return 1;
	}
	int W = atoi(argv[1]);
	int H = atoi(argv[2]);
	int reps = (argc > 3) ? atoi(argv[3]) : 1;

	srand(1);
	bitmap_t *bm = randBMP(W, H);

	double best = 1e30, sum = 0.0;
	for (int i = 0; i < reps; i++) {
		struct timespec t0 = mtick();
		bitmap_t *out = ref_sobel(bm);
		double ms = mtock(t0);
		if (ms < best) best = ms;
		sum += ms;
		freeBMP(out);
	}
	printf("SW_RESULT %dx%d reps=%d best_ms=%.3f avg_ms=%.3f\n",
	       W, H, reps, best, sum / reps);
	freeBMP(bm);
	return 0;
}
