open_project C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_bd_design [get_files design_1.bd]

puts "=== hls_sobel intf pins ==="
foreach p [get_bd_intf_pins hls_sobel_0/*] {
  puts "$p MODE=[get_property MODE $p] VLNV=[get_property VLNV $p]"
}

puts "=== PS intf pins ==="
foreach p [get_bd_intf_pins processing_system7_0/*] {
  if {[regexp {M_AXI_GP0|S_AXI_HP0|S_AXI_HP2} $p]} {
    puts "$p MODE=[get_property MODE $p] VLNV=[get_property VLNV $p]"
  }
}

puts "=== gmem0 net endpoints ==="
set n0 [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins hls_sobel_0/m_axi_gmem0]]
puts "gmem0_net=$n0"
if {$n0 ne ""} {
  foreach p [get_bd_intf_pins -quiet -of_objects $n0] {
    puts "  $p"
  }
}

puts "=== gmem1 net endpoints ==="
set n1 [get_bd_intf_nets -quiet -of_objects [get_bd_intf_pins hls_sobel_0/m_axi_gmem1]]
puts "gmem1_net=$n1"
if {$n1 ne ""} {
  foreach p [get_bd_intf_pins -quiet -of_objects $n1] {
    puts "  $p"
  }
}

puts "=== cells ==="
foreach c [get_bd_cells] {
  puts "$c VLNV=[get_property VLNV $c]"
}

puts "=== clocks/resets near hp/sobel/interconnect ==="
foreach p [get_bd_pins -quiet */*] {
  if {[regexp {(ACLK|ARESET|areset|ap_clk|ap_rst|FCLK_CLK0|M_AXI_GP0_ACLK|S_AXI_HP[02]_ACLK)} $p]} {
    set net [get_bd_nets -quiet -of_objects $p]
    puts "$p NET=$net"
  }
}

puts "=== addr segs ==="
foreach s [get_bd_addr_segs] {
  catch {puts "$s OFF=[get_property OFFSET $s] RANGE=[get_property RANGE $s]"}
}

close_project
