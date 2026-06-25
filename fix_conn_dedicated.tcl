open_project C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_bd_design [get_files design_1.bd]

# Keep the existing memory interconnect as input-only: gmem0 -> HP0.
set hp2_net [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins processing_system7_0/S_AXI_HP2]]
if {$hp2_net ne ""} {
  puts "DISCONNECT_EXISTING_HP2_NET=$hp2_net"
  delete_bd_objs $hp2_net
}
set_property -dict [list CONFIG.NUM_MI {1}] [get_bd_cells axi_mem_intercon]

# Add a dedicated 1x1 SmartConnect for output writes: gmem1 -> HP2.
if {[llength [get_bd_cells -quiet axi_smc_gmem1]] == 0} {
  create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 axi_smc_gmem1
  set_property -dict [list CONFIG.NUM_SI {1} CONFIG.NUM_MI {1}] [get_bd_cells axi_smc_gmem1]
}

set gmem1_net [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins hls_sobel_0/m_axi_gmem1]]
if {$gmem1_net eq ""} {
  connect_bd_intf_net [get_bd_intf_pins hls_sobel_0/m_axi_gmem1] [get_bd_intf_pins axi_smc_gmem1/S00_AXI]
}
if {[get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins axi_smc_gmem1/M00_AXI]] eq ""} {
  connect_bd_intf_net [get_bd_intf_pins axi_smc_gmem1/M00_AXI] [get_bd_intf_pins processing_system7_0/S_AXI_HP2]
}

foreach p [list axi_smc_gmem1/aclk] {
  if {[llength [get_bd_pins -quiet $p]] && [get_bd_nets -quiet -of_objects [get_bd_pins $p]] eq ""} {
    connect_bd_net [get_bd_pins hls_sobel_0/ap_clk] [get_bd_pins $p]
  }
}
foreach p [list axi_smc_gmem1/aresetn] {
  if {[llength [get_bd_pins -quiet $p]] && [get_bd_nets -quiet -of_objects [get_bd_pins $p]] eq ""} {
    connect_bd_net [get_bd_pins hls_sobel_0/ap_rst_n] [get_bd_pins $p]
  }
}

set hp0_seg [get_bd_addr_segs processing_system7_0/S_AXI_HP0/HP0_DDR_LOWOCM]
set hp2_seg [get_bd_addr_segs processing_system7_0/S_AXI_HP2/HP2_DDR_LOWOCM]
set as0 [get_bd_addr_spaces hls_sobel_0/Data_m_axi_gmem0]
set as1 [get_bd_addr_spaces hls_sobel_0/Data_m_axi_gmem1]

catch {exclude_bd_addr_seg -target_address_space $as0 $hp2_seg}
foreach seg [get_bd_addr_segs -quiet hls_sobel_0/Data_m_axi_gmem1/*] {
  delete_bd_addr_seg $seg
}
create_bd_addr_seg -range 0x20000000 -offset 0x00000000 $as1 $hp2_seg SEG_processing_system7_0_HP2_DDR_LOWOCM

validate_bd_design
save_bd_design

puts "=== FINAL interface endpoints ==="
foreach n [list \
  [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins hls_sobel_0/m_axi_gmem0]] \
  [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins hls_sobel_0/m_axi_gmem1]] \
] {
  puts "NET=$n"
  foreach p [get_bd_intf_pins -quiet -of_objects $n] {
    puts "  $p"
  }
}

puts "=== FINAL hls_sobel master address map ==="
foreach s [get_bd_addr_segs hls_sobel_0/Data_m_axi_gmem*/*] {
  puts "$s off=[get_property OFFSET $s] range=[get_property RANGE $s]"
}
puts "FIX_DEDICATED_DONE_OK"

close_project
