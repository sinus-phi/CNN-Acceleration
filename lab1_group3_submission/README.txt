Submission contents
===================

report.pdf
  Final report.

lab1/hw/src
  HLS Sobel kernel and C/RTL testbench.

lab1/hw/config
  Vitis HLS and v++ link configuration. Paths are relative to lab1/hw.

lab1/hw/platform/pynqz2
  PYNQ-Z2 platform used by link.cfg.

lab1/hw/sobel.bit and lab1/hw/sobel.hwh
  Final Vivado overlay used for board validation.

lab1/hw/sobel_host.py
  PYNQ host script for the final overlay. Copy sobel.bit, sobel.hwh, and
  sobel_host.py to the same directory on the PYNQ-Z2 board, source the XRT
  environment, then run:

    sudo bash -lc 'source /etc/profile.d/xrt_setup.sh; python3 sobel_host.py'

Notes
=====

The Windows Vitis 2025.2 v++ link step failed in system_link, so no valid
sobel.xclbin is included. The submitted executable hardware artifact is the
Vivado-generated PYNQ overlay pair sobel.bit/sobel.hwh, validated on the board
with zero pixel difference against the fixed-point checker for all measured
benchmark sizes.


DISCLAIMER
=====
Previously mentioned bypass strategy was guided and supported by Claude Code Opus 4.8