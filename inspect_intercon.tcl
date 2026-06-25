open_project C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_bd_design [get_files design_1.bd]

puts "=== axi_mem_intercon intf pins ==="
foreach p [get_bd_intf_pins axi_mem_intercon/*] {
  set net [get_bd_intf_nets -quiet -of_objects $p]
  puts "$p MODE=[get_property MODE $p] NET=$net"
  if {$net ne ""} {
    foreach ep [get_bd_intf_pins -quiet -of_objects $net] {
      puts "  EP $ep"
    }
  }
}

puts "=== axi_mem_intercon properties ==="
foreach prop [lsort [list_property [get_bd_cells axi_mem_intercon]]] {
  if {[regexp {NUM|CONFIG|SI|MI|STRATEGY|PROTOCOL} $prop]} {
    catch {puts "$prop=[get_property $prop [get_bd_cells axi_mem_intercon]]"}
  }
}

close_project
