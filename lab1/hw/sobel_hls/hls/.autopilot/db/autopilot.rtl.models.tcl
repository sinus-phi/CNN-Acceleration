set SynModuleInfo {
  {SRCNAME entry_proc MODELNAME entry_proc RTLNAME hls_sobel_entry_proc}
  {SRCNAME Block_entry_proc MODELNAME Block_entry_proc RTLNAME hls_sobel_Block_entry_proc
    SUBMODULES {
      {MODELNAME hls_sobel_mul_32s_32s_32_3_1 RTLNAME hls_sobel_mul_32s_32s_32_3_1 BINDTYPE op TYPE mul IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME load_gray MODELNAME load_gray RTLNAME hls_sobel_load_gray
    SUBMODULES {
      {MODELNAME hls_sobel_mac_muladd_8ns_5ns_12ns_13_4_1 RTLNAME hls_sobel_mac_muladd_8ns_5ns_12ns_13_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
    }
  }
  {SRCNAME sobel_core_Pipeline_COL MODELNAME sobel_core_Pipeline_COL RTLNAME hls_sobel_sobel_core_Pipeline_COL
    SUBMODULES {
      {MODELNAME hls_sobel_sobel_core_Pipeline_COL_row_m2_RAM_2P_BRAM_1R1W RTLNAME hls_sobel_sobel_core_Pipeline_COL_row_m2_RAM_2P_BRAM_1R1W BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME hls_sobel_flow_control_loop_pipe_sequential_init RTLNAME hls_sobel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME hls_sobel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME sobel_core MODELNAME sobel_core RTLNAME hls_sobel_sobel_core}
  {SRCNAME store_result_Pipeline_STORE MODELNAME store_result_Pipeline_STORE RTLNAME hls_sobel_store_result_Pipeline_STORE}
  {SRCNAME store_result MODELNAME store_result RTLNAME hls_sobel_store_result}
  {SRCNAME hls_sobel MODELNAME hls_sobel RTLNAME hls_sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME hls_sobel_fifo_w64_d5_S RTLNAME hls_sobel_fifo_w64_d5_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME img_out_c_U}
      {MODELNAME hls_sobel_fifo_w32_d3_S RTLNAME hls_sobel_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME W_c_U}
      {MODELNAME hls_sobel_fifo_w32_d3_S RTLNAME hls_sobel_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME H_c_U}
      {MODELNAME hls_sobel_fifo_w32_d2_S RTLNAME hls_sobel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c1_channel_U}
      {MODELNAME hls_sobel_fifo_w14_d64_S RTLNAME hls_sobel_fifo_w14_d64_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME gray_s_U}
      {MODELNAME hls_sobel_fifo_w32_d3_S RTLNAME hls_sobel_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c_U}
      {MODELNAME hls_sobel_fifo_w8_d64_S RTLNAME hls_sobel_fifo_w8_d64_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME out_s_U}
      {MODELNAME hls_sobel_start_for_store_result_U0 RTLNAME hls_sobel_start_for_store_result_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_store_result_U0_U}
      {MODELNAME hls_sobel_start_for_sobel_core_U0 RTLNAME hls_sobel_start_for_sobel_core_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_sobel_core_U0_U}
      {MODELNAME hls_sobel_gmem0_m_axi RTLNAME hls_sobel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME hls_sobel_gmem1_m_axi RTLNAME hls_sobel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME hls_sobel_control_s_axi RTLNAME hls_sobel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
