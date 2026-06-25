set ModuleHierarchy {[{
"Name" : "hls_sobel", "RefName" : "hls_sobel","ID" : "0","Type" : "dataflow",
"SubInsts" : [
	{"Name" : "mul_loc_c1_channel_U", "RefName" : "Block_entry_proc","ID" : "1","Type" : "sequential"},
	{"Name" : "entry_proc_U0", "RefName" : "entry_proc","ID" : "2","Type" : "sequential"},
	{"Name" : "load_gray_U0", "RefName" : "load_gray","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "LOAD","RefName" : "LOAD","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "sobel_core_U0", "RefName" : "sobel_core","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "ROW","RefName" : "ROW","ID" : "6","Type" : "no",
		"SubInsts" : [
		{"Name" : "grp_sobel_core_Pipeline_COL_fu_78", "RefName" : "sobel_core_Pipeline_COL","ID" : "7","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "COL","RefName" : "COL","ID" : "8","Type" : "pipeline"},]},]},]},
	{"Name" : "store_result_U0", "RefName" : "store_result","ID" : "9","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_store_result_Pipeline_STORE_fu_75", "RefName" : "store_result_Pipeline_STORE","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "STORE","RefName" : "STORE","ID" : "11","Type" : "pipeline"},]},]},]
}]}