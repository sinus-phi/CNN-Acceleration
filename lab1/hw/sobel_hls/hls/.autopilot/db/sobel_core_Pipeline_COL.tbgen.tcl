set moduleName sobel_core_Pipeline_COL
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type loop_auto_rewind
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 10
set C_modelName {sobel_core_Pipeline_COL}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ W_1 int 31 regular  }
	{ empty int 30 regular  }
	{ ir int 31 regular  }
	{ select_ln70 int 33 regular  }
	{ gray_s int 14 regular {fifo 0 volatile }  }
	{ icmp_ln75_1 int 1 regular  }
	{ out_s int 8 regular {fifo 1 volatile }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "W_1", "interface" : "wire", "bitwidth" : 31, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 30, "direction" : "READONLY"} , 
 	{ "Name" : "ir", "interface" : "wire", "bitwidth" : 31, "direction" : "READONLY"} , 
 	{ "Name" : "select_ln70", "interface" : "wire", "bitwidth" : 33, "direction" : "READONLY"} , 
 	{ "Name" : "gray_s", "interface" : "fifo", "bitwidth" : 14, "direction" : "READONLY"} , 
 	{ "Name" : "icmp_ln75_1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "out_s", "interface" : "fifo", "bitwidth" : 8, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 21
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ gray_s_dout sc_in sc_lv 14 signal 4 } 
	{ gray_s_empty_n sc_in sc_logic 1 signal 4 } 
	{ gray_s_read sc_out sc_logic 1 signal 4 } 
	{ gray_s_num_data_valid sc_in sc_lv 7 signal 4 } 
	{ gray_s_fifo_cap sc_in sc_lv 7 signal 4 } 
	{ out_s_din sc_out sc_lv 8 signal 6 } 
	{ out_s_full_n sc_in sc_logic 1 signal 6 } 
	{ out_s_write sc_out sc_logic 1 signal 6 } 
	{ out_s_num_data_valid sc_in sc_lv 32 signal 6 } 
	{ out_s_fifo_cap sc_in sc_lv 32 signal 6 } 
	{ W_1 sc_in sc_lv 31 signal 0 } 
	{ empty sc_in sc_lv 30 signal 1 } 
	{ ir sc_in sc_lv 31 signal 2 } 
	{ select_ln70 sc_in sc_lv 33 signal 3 } 
	{ icmp_ln75_1 sc_in sc_lv 1 signal 5 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "gray_s_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":14, "type": "signal", "bundle":{"name": "gray_s", "role": "dout" }} , 
 	{ "name": "gray_s_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gray_s", "role": "empty_n" }} , 
 	{ "name": "gray_s_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gray_s", "role": "read" }} , 
 	{ "name": "gray_s_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "gray_s", "role": "num_data_valid" }} , 
 	{ "name": "gray_s_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "gray_s", "role": "fifo_cap" }} , 
 	{ "name": "out_s_din", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "out_s", "role": "din" }} , 
 	{ "name": "out_s_full_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_s", "role": "full_n" }} , 
 	{ "name": "out_s_write", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_s", "role": "write" }} , 
 	{ "name": "out_s_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "out_s", "role": "num_data_valid" }} , 
 	{ "name": "out_s_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "out_s", "role": "fifo_cap" }} , 
 	{ "name": "W_1", "direction": "in", "datatype": "sc_lv", "bitwidth":31, "type": "signal", "bundle":{"name": "W_1", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":30, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "ir", "direction": "in", "datatype": "sc_lv", "bitwidth":31, "type": "signal", "bundle":{"name": "ir", "role": "default" }} , 
 	{ "name": "select_ln70", "direction": "in", "datatype": "sc_lv", "bitwidth":33, "type": "signal", "bundle":{"name": "select_ln70", "role": "default" }} , 
 	{ "name": "icmp_ln75_1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp_ln75_1", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	sobel_core_Pipeline_COL {
		W_1 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		ir {Type I LastRead 0 FirstWrite -1}
		select_ln70 {Type I LastRead 0 FirstWrite -1}
		gray_s {Type I LastRead 1 FirstWrite -1}
		icmp_ln75_1 {Type I LastRead 0 FirstWrite -1}
		out_s {Type O LastRead -1 FirstWrite 6}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "136", "Max" : "4616"}
	, {"Name" : "Interval", "Min" : "130", "Max" : "4610"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	W_1 { ap_none {  { W_1 in_data 0 31 } } }
	empty { ap_none {  { empty in_data 0 30 } } }
	ir { ap_none {  { ir in_data 0 31 } } }
	select_ln70 { ap_none {  { select_ln70 in_data 0 33 } } }
	gray_s { ap_fifo {  { gray_s_dout fifo_data_out 0 14 }  { gray_s_empty_n fifo_status_empty 0 1 }  { gray_s_read fifo_data_in 1 1 }  { gray_s_num_data_valid fifo_update 0 7 }  { gray_s_fifo_cap fifo_data 0 7 } } }
	icmp_ln75_1 { ap_none {  { icmp_ln75_1 in_data 0 1 } } }
	out_s { ap_fifo {  { out_s_din fifo_data_out 1 8 }  { out_s_full_n fifo_status_empty 0 1 }  { out_s_write fifo_data_in 1 1 }  { out_s_num_data_valid fifo_update 0 32 }  { out_s_fifo_cap fifo_data 0 32 } } }
}
