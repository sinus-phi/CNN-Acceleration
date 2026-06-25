@echo off
call C:\Xilinx\2025.2\Vitis\settings64.bat
call C:\Xilinx\2025.2\Vivado\settings64.bat
cd /d "C:\Users\pjw98\Documents\TUM\SS26\CNN-PL_SS26\link_retest_20260618_181503"
v++ -l -t hw --config config\link.cfg -o sobel.xclbin sobel_hls\hls_sobel.xo
