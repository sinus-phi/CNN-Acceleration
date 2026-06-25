import sys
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


def main():
    w = int(sys.argv[1]) if len(sys.argv) > 1 else 32
    h = int(sys.argv[2]) if len(sys.argv) > 2 else w
    timeout_s = float(sys.argv[3]) if len(sys.argv) > 3 else 5.0

    print(f"loading {BIT_PATH}", flush=True)
    ol = Overlay(BIT_PATH)
    ip = ol.hls_sobel_0
    print(f"ip={ip}", flush=True)

    rng = np.random.default_rng(123)
    rgb = rng.integers(0, 256, size=(h, w, 3), dtype=np.uint8)
    inb = allocate(shape=(h * w,), dtype=np.uint32)
    outb = allocate(shape=(h * w,), dtype=np.uint8)
    try:
        flat = rgb.reshape(-1, 3).astype(np.uint32)
        inb[:] = flat[:, 0] | (flat[:, 1] << 8) | (flat[:, 2] << 16)
        outb[:] = 0
        inb.sync_to_device()
        outb.sync_to_device()

        a_in = int(inb.device_address)
        a_out = int(outb.device_address)
        print(f"input_addr=0x{a_in:016x} output_addr=0x{a_out:016x}", flush=True)
        print(f"CTRL before=0x{ip.read(R_CTRL):08x}", flush=True)

        ip.write(R_W, w)
        ip.write(R_H, h)
        ip.write(R_IN_LO, a_in & 0xFFFFFFFF)
        ip.write(R_IN_HI, (a_in >> 32) & 0xFFFFFFFF)
        ip.write(R_OUT_LO, a_out & 0xFFFFFFFF)
        ip.write(R_OUT_HI, (a_out >> 32) & 0xFFFFFFFF)
        print(
            "regs W=%d H=%d IN=0x%08x_%08x OUT=0x%08x_%08x"
            % (
                ip.read(R_W),
                ip.read(R_H),
                ip.read(R_IN_HI),
                ip.read(R_IN_LO),
                ip.read(R_OUT_HI),
                ip.read(R_OUT_LO),
            ),
            flush=True,
        )

        t0 = time.perf_counter()
        ip.write(R_CTRL, 0x01)
        done = False
        last = 0
        while time.perf_counter() - t0 < timeout_s:
            last = ip.read(R_CTRL)
            if last & 0x2:
                done = True
                break
        elapsed_ms = (time.perf_counter() - t0) * 1000.0
        print(f"CTRL after=0x{last:08x} done={done} kernel_ms={elapsed_ms:.3f}", flush=True)
        if not done:
            raise TimeoutError("AP_DONE did not assert")

        outb.sync_from_device()
        hw = np.array(outb).reshape(h, w)
        ref = ref_sobel(rgb)
        diff = np.abs(hw.astype(np.int32) - ref.astype(np.int32))
        print(
            "result sum=%d ref_sum=%d maxdiff=%d avgdiff=%.6f nonzero=%d"
            % (int(hw.sum()), int(ref.sum()), int(diff.max()), float(diff.mean()), int(np.count_nonzero(hw))),
            flush=True,
        )
        if diff.max() != 0:
            idx = np.argwhere(diff != 0)[:8]
            print("first_diff_indices=%s" % idx.tolist(), flush=True)
        return 0 if done and diff.max() == 0 else 2
    finally:
        inb.freebuffer()
        outb.freebuffer()


if __name__ == "__main__":
    raise SystemExit(main())
