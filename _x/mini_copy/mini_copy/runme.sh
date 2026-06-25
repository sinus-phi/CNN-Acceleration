#!/bin/bash

# 
# v++(TM)
# runme.sh: a v++-generated Runs Script for UNIX
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
# 

echo "This script was generated under a different operating system."
echo "Please update the PATH and LD_LIBRARY_PATH variables below, before executing this script"
exit

if [ -z "$PATH" ]; then
  PATH=C:\AMDDesignTools\2025.2\Vitis/bin:C:/AMDDesignTools/2025.2/Vitis/bin:C:/AMDDesignTools/2025.2/Vitis/bin
else
  PATH=C:\AMDDesignTools\2025.2\Vitis/bin:C:/AMDDesignTools/2025.2/Vitis/bin:C:/AMDDesignTools/2025.2/Vitis/bin:$PATH
fi
export PATH

if [ -z "$LD_LIBRARY_PATH" ]; then
  LD_LIBRARY_PATH=
else
  LD_LIBRARY_PATH=:$LD_LIBRARY_PATH
fi
export LD_LIBRARY_PATH

HD_PWD='C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/_x/mini_copy/mini_copy'
cd "$HD_PWD"

HD_LOG=runme.log
/bin/touch $HD_LOG

ISEStep="./ISEWrap.sh"
EAStep()
{
     $ISEStep $HD_LOG "$@" >> $HD_LOG 2>&1
     if [ $? -ne 0 ]
     then
         exit
     fi
}

# pre-commands:
export RDI_DEPENDENCY=VITIS_HLS_SETUP


EAStep loader -exec vitis_hls -f mini_copy.tcl -messageDb vitis_hls.pb
