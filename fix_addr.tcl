set proj C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_project $proj
open_bd_design [get_files design_1.bd]
puts "=== BEFORE: assigned segs ==="
foreach s [get_bd_addr_segs] { puts "  $s" }
assign_bd_address
puts "=== AFTER: assigned segs ==="
foreach s [get_bd_addr_segs] { catch { puts "  $s  off=[get_property OFFSET $s] range=[get_property RANGE $s]" } }
validate_bd_design
save_bd_design
puts "ASSIGN_DONE_OK"
