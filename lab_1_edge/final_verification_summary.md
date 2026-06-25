# Final Verification Summary

Date: 2026-06-14

## Root Cause

The kernel was not blocked by the PYNQ SD image or by FPGA discovery.
The Vivado block design had `hls_sobel_0/m_axi_gmem1` left unconnected, so the
HLS kernel could read input from DDR through `m_axi_gmem0` but stalled when it
tried to write output through `m_axi_gmem1`.

## Fix

The block design now maps both HLS AXI master ports to PS DDR:

- `m_axi_gmem0 -> processing_system7_0/S_AXI_HP0`
- `m_axi_gmem1 -> processing_system7_0/S_AXI_HP2`
- `s_axi_control` remains at `0x40000000`

Vivado implementation completed successfully and met timing:

- `write_bitstream Complete!`
- setup slack: `0.509 ns`
- hold slack: `0.017 ns`

## Generated Artifacts

- Bitstream: `lab_1_edge/lab_1_edge.runs/impl_1/design_1_wrapper.bit`
- HWH: `lab_1_edge/lab_1_edge.gen/sources_1/bd/design_1/hw_handoff/design_1.hwh`
- XSA: `lab_1_edge/design_1_wrapper_post_fix.xsa`
- Timing report: `lab_1_edge/post_fix_timing_summary.rpt`
- Utilization report: `lab_1_edge/post_fix_utilization.rpt`

The deployed board copies are:

- `/home/xilinx/sobel/sobel.bit`
- `/home/xilinx/sobel/sobel.hwh`
- `/home/xilinx/sobel/sobel_host.py`

SHA256 checksums matched between local and board:

- bit: `4a99f6a50b659ca4ab32f592cc5e221ba7933a25cbb1757a3e26f73cc6365b4e`
- hwh: `5133a950035b088e173d3c3389e9b717bc8daad9d75828e37506012a85d76c49`

## Hardware Validation

PYNQ diagnostic:

- 32x32 input
- `CTRL before=0x00000004`
- `CTRL after=0x0000000e`
- `done=True`
- `maxdiff=0`
- `avgdiff=0.000000`

## Benchmarks

Hardware benchmark on PYNQ-Z2, 5 timed repetitions per size:

| Size | Best kernel ms | Avg kernel ms | Best host total ms | Avg host total ms | Max diff |
| --- | ---: | ---: | ---: | ---: | ---: |
| 128x128 | 0.156560 | 0.160325 | 4.100339 | 4.266069 | 0 |
| 256x256 | 0.552019 | 0.557893 | 15.792850 | 16.147134 | 0 |
| 512x512 | 2.151336 | 2.158294 | 59.686732 | 59.833792 | 0 |
| 1024x1024 | 8.475016 | 8.484135 | 232.980911 | 233.566949 | 0 |

Cortex-A9 C++ reference baseline on PYNQ-Z2, 3 repetitions per size:

| Size | Best SW ms | Avg SW ms |
| --- | ---: | ---: |
| 128x128 | 6.500 | 7.128 |
| 256x256 | 35.496 | 36.181 |
| 512x512 | 233.342 | 234.211 |
| 1024x1024 | 1105.785 | 1111.069 |

HLS C/RTL cosimulation prediction for the 128x128 test case:

- `17832` cycles
- at 150 MHz target clock (`6.67 ns`), approximately `0.119 ms`

Measured 128x128 hardware kernel time was `0.156 ms` best / `0.160 ms` average.
This is close to the HLS estimate once Python MMIO polling overhead is included.
