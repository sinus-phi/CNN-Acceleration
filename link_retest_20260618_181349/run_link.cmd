@echo off
cd /d "C:\Users\pjw98\Documents\TUM\SS26\CNN-PL_SS26\link_retest_20260618_181349"
"C:\Xilinx\2025.2\Vitis\bin\v++.bat" -l -t hw --config config\link.cfg -o sobel.xclbin sobel_hls\hls_sobel.xo
