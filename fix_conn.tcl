open_project C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_bd_design [get_files design_1.bd]
set net [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins hls_sobel_0/m_axi_gmem1]]
puts "GMEM1_NET_BEFORE=[list $net]"
if {$net eq ""} {
  puts "gmem1 unconnected -> applying automation to S_AXI_HP2"
  if {[catch {
    apply_bd_automation -rule xilinx.com:bd_rule:axi4 -config { \
      Clk_master {Auto} Clk_slave {Auto} Clk_xbar {Auto} \
      Master {/hls_sobel_0/m_axi_gmem1} Slave {/processing_system7_0/S_AXI_HP2} \
      ddr_seg {Auto} intc_ip {Auto} master_apm {0} } \
      [get_bd_intf_pins hls_sobel_0/m_axi_gmem1]
  } err]} { puts "AUTOMATION_ERR: $err" }
}
assign_bd_address
puts "=== FINAL segs ==="
foreach s [get_bd_addr_segs] { catch { puts "  $s off=[get_property OFFSET $s] range=[get_property RANGE $s]" } }
validate_bd_design
save_bd_design
puts "FIX_DONE_OK"
