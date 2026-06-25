open_project C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_bd_design [get_files design_1.bd]

set intercon [get_bd_cells axi_mem_intercon]
set_property -dict [list CONFIG.NUM_SI {2}] $intercon

set gmem1_pin [get_bd_intf_pins hls_sobel_0/m_axi_gmem1]
set s01_pin [get_bd_intf_pins axi_mem_intercon/S01_AXI]
set gmem1_net [get_bd_intf_nets -quiet -of_objects $gmem1_pin]
if {$gmem1_net eq ""} {
  connect_bd_intf_net $gmem1_pin $s01_pin
  puts "CONNECTED_GMEM1_TO_S01"
} else {
  puts "GMEM1_ALREADY_CONNECTED=$gmem1_net"
}

foreach p [list axi_mem_intercon/S01_ACLK] {
  if {[llength [get_bd_pins -quiet $p]] && [get_bd_nets -quiet -of_objects [get_bd_pins $p]] eq ""} {
    connect_bd_net [get_bd_pins hls_sobel_0/ap_clk] [get_bd_pins $p]
  }
}
foreach p [list axi_mem_intercon/S01_ARESETN] {
  if {[llength [get_bd_pins -quiet $p]] && [get_bd_nets -quiet -of_objects [get_bd_pins $p]] eq ""} {
    connect_bd_net [get_bd_pins hls_sobel_0/ap_rst_n] [get_bd_pins $p]
  }
}

set hp0_seg [get_bd_addr_segs processing_system7_0/S_AXI_HP0/HP0_DDR_LOWOCM]
set hp2_seg [get_bd_addr_segs processing_system7_0/S_AXI_HP2/HP2_DDR_LOWOCM]
set as0 [get_bd_addr_spaces hls_sobel_0/Data_m_axi_gmem0]
set as1 [get_bd_addr_spaces hls_sobel_0/Data_m_axi_gmem1]

# Keep the two HLS m_axi ports disjoint at the BD address map level:
# input gmem0 uses HP0; output gmem1 uses HP2.  Both HP ports target PS DDR.
catch {exclude_bd_addr_seg -target_address_space $as0 $hp2_seg}
catch {exclude_bd_addr_seg -target_address_space $as1 $hp0_seg}

foreach seg [get_bd_addr_segs -quiet hls_sobel_0/Data_m_axi_gmem1/*] {
  delete_bd_addr_seg $seg
}
create_bd_addr_seg -range 0x20000000 -offset 0x00000000 $as1 $hp2_seg SEG_processing_system7_0_HP2_DDR_LOWOCM

validate_bd_design
save_bd_design

puts "=== FINAL hls_sobel master address map ==="
foreach s [get_bd_addr_segs hls_sobel_0/Data_m_axi_gmem*/*] {
  puts "$s off=[get_property OFFSET $s] range=[get_property RANGE $s]"
}
puts "FIX_CONN2_DONE_OK"

close_project
