
set TopModule "hls_sobel"
set ClockPeriod 8
set ClockList ap_clk
set AxiliteClockList {}
set HasVivadoClockPeriod 0
set CombLogicFlag 0
set PipelineFlag 1
set DataflowTaskPipelineFlag 1
set TrivialPipelineFlag 0
set noPortSwitchingFlag 1
set FloatingPointFlag 0
set FftOrFirFlag 0
set NbRWValue 0
set intNbAccess 0
set NewDSPMapping 1
set HasDSPModule 1
set ResetLevelFlag 0
set ResetStyle control
set ResetSyncFlag 1
set ResetRegisterFlag 1
set ResetVariableFlag 0
set ResetRegisterNum 3
set FsmEncStyle onehot
set MaxFanout 0
set RtlPrefix {}
set RtlSubPrefix hls_sobel_
set ExtraCCFlags {}
set ExtraCLdFlags {}
set SynCheckOptions {}
set PresynOptions {}
set PreprocOptions {}
set RtlWriterOptions {}
set CbcGenFlag 0
set CasGenFlag 0
set CasMonitorFlag 0
set AutoSimOptions {}
set ExportMCPathFlag 0
set SCTraceFileName mytrace
set SCTraceFileFormat vcd
set SCTraceOption all
set TargetInfo xc7z020:-clg400:-1
set SourceFiles {sc {} c ../../src/sobel.cpp}
set SourceFlags {sc {} c {{-IC:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/src -IC:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util}}}
set DirectiveFile {}
set TBFiles {verilog {C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/util.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/ref_sobel.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/src/tb_sobel.cpp} bc {C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/util.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/ref_sobel.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/src/tb_sobel.cpp} vhdl {C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/util.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/ref_sobel.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/src/tb_sobel.cpp} sc {C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/util.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/ref_sobel.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/src/tb_sobel.cpp} cas {C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/util.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/util/ref_sobel.cpp C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab1/hw/src/tb_sobel.cpp} c {}}
set SpecLanguage C
set TVInFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TVOutFiles {bc {} c {} sc {} cas {} vhdl {} verilog {}}
set TBTops {verilog {} bc {} vhdl {} sc {} cas {} c {}}
set TBInstNames {verilog {} bc {} vhdl {} sc {} cas {} c {}}
set XDCFiles {}
set ExtraGlobalOptions {"area_timing" 1 "clock_gate" 1 "impl_flow" map "power_gate" 0}
set TBTVFileNotFound {}
set AppFile {}
set ApsFile hls.aps
set AvePath ../../.
set DefaultPlatform DefaultPlatform
set multiClockList {}
set SCPortClockMap {}
set intNbAccess 0
set PlatformFiles {{DefaultPlatform {xilinx/zynq/zynq}}}
set HPFPO 0
