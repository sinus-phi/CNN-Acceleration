import argparse
import time

import numpy as np
from pynq import Overlay, allocate


BIT_PATH = "/home/xilinx/sobel/sobel.bit"

R_CTRL = 0x00
R_W = 0x10
R_H = 0x18
R_IN_LO = 0x20
R_IN_HI = 0x24
R_OUT_LO = 0x2C
R_OUT_HI = 0x30

GR, GG, GB = 0.21875, 0.71875, 0.0625


def ref_sobel(rgb):
    h, w, _ = rgb.shape
    gray = rgb[:, :, 0] * GR + rgb[:, :, 1] * GG + rgb[:, :, 2] * GB
    pad = np.zeros((h + 2, w + 2), dtype=np.float64)
    pad[1 : h + 1, 1 : w + 1] = gray

    def at(dy, dx):
        return pad[1 + dy : 1 + dy + h, 1 + dx : 1 + dx + w]

    gx = (at(-1, -1) - at(-1, 1)) + 2 * (at(0, -1) - at(0, 1)) + (
        at(1, -1) - at(1, 1)
    )
    gy = (at(-1, -1) + 2 * at(-1, 0) + at(-1, 1)) - (
        at(1, -1) + 2 * at(1, 0) + at(1, 1)
    )
    return ((np.abs(gx) + np.abs(gy)) / 4.0).astype(np.uint8)


def wait_done(ip, timeout_s):
    t0 = time.perf_counter()
    ctrl = 0
    while time.perf_counter() - t0 < timeout_s:
        ctrl = ip.read(R_CTRL)
        if ctrl & 0x2:
            return (time.perf_counter() - t0) * 1000.0, ctrl
    raise TimeoutError(f"AP_DONE timeout, last CTRL=0x{ctrl:08x}")


def run_once(ip, rgb, inb, outb, timeout_s):
    h, w, _ = rgb.shape
    flat = rgb.reshape(-1, 3).astype(np.uint32)

    t0 = time.perf_counter()
    inb[:] = flat[:, 0] | (flat[:, 1] << 8) | (flat[:, 2] << 16)
    outb[:] = 0
    t1 = time.perf_counter()
    inb.sync_to_device()
    outb.sync_to_device()
    t2 = time.perf_counter()

    a_in = int(inb.device_address)
    a_out = int(outb.device_address)
    ip.write(R_W, w)
    ip.write(R_H, h)
    ip.write(R_IN_LO, a_in & 0xFFFFFFFF)
    ip.write(R_IN_HI, (a_in >> 32) & 0xFFFFFFFF)
    ip.write(R_OUT_LO, a_out & 0xFFFFFFFF)
    ip.write(R_OUT_HI, (a_out >> 32) & 0xFFFFFFFF)
    t3 = time.perf_counter()

    ip.write(R_CTRL, 0x01)
    kernel_ms, ctrl = wait_done(ip, timeout_s)
    # This HLS IP exposes ap_continue; release ap_done for the next transaction.
    ip.write(R_CTRL, 0x10)
    t4 = time.perf_counter()
    outb.sync_from_device()
    t5 = time.perf_counter()

    return {
        "fill_ms": (t1 - t0) * 1000.0,
        "sync_in_ms": (t2 - t1) * 1000.0,
        "regs_ms": (t3 - t2) * 1000.0,
        "kernel_ms": kernel_ms,
        "done_to_sync_ms": (t4 - t3) * 1000.0 - kernel_ms,
        "sync_out_ms": (t5 - t4) * 1000.0,
        "ctrl": ctrl,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--sizes", default="128,256,512,1024")
    parser.add_argument("--reps", type=int, default=5)
    parser.add_argument("--timeout", type=float, default=10.0)
    args = parser.parse_args()

    sizes = [int(x) for x in args.sizes.split(",") if x.strip()]
    rng = np.random.default_rng(1)

    print(f"loading {BIT_PATH}", flush=True)
    ol = Overlay(BIT_PATH)
    ip = ol.hls_sobel_0
    print("BENCH_CSV size,reps,best_kernel_ms,avg_kernel_ms,best_total_ms,avg_total_ms,py_ref_ms,maxdiff,avgdiff,ctrl", flush=True)

    for size in sizes:
        w = h = size
        rgb = rng.integers(0, 256, size=(h, w, 3), dtype=np.uint8)
        inb = allocate(shape=(h * w,), dtype=np.uint32)
        outb = allocate(shape=(h * w,), dtype=np.uint8)
        try:
            ref_t0 = time.perf_counter()
            ref = ref_sobel(rgb)
            py_ref_ms = (time.perf_counter() - ref_t0) * 1000.0

            timings = []
            # One untimed warm-up keeps first transaction/setup noise out of the result.
            run_once(ip, rgb, inb, outb, args.timeout)
            for _ in range(args.reps):
                t = run_once(ip, rgb, inb, outb, args.timeout)
                total = t["fill_ms"] + t["sync_in_ms"] + t["regs_ms"] + t["kernel_ms"] + t["sync_out_ms"]
                t["total_ms"] = total
                timings.append(t)

            outb.sync_from_device()
            hw = np.array(outb).reshape(h, w)
            diff = np.abs(hw.astype(np.int32) - ref.astype(np.int32))
            kernels = [t["kernel_ms"] for t in timings]
            totals = [t["total_ms"] for t in timings]
            print(
                "BENCH_CSV %dx%d,%d,%.6f,%.6f,%.6f,%.6f,%.6f,%d,%.6f,0x%08x"
                % (
                    w,
                    h,
                    args.reps,
                    min(kernels),
                    sum(kernels) / len(kernels),
                    min(totals),
                    sum(totals) / len(totals),
                    py_ref_ms,
                    int(diff.max()),
                    float(diff.mean()),
                    int(timings[-1]["ctrl"]),
                ),
                flush=True,
            )
        finally:
            inb.freebuffer()
            outb.freebuffer()


if __name__ == "__main__":
    raise SystemExit(main())
