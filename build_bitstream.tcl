open_project C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.xpr
open_bd_design [get_files design_1.bd]

validate_bd_design
save_bd_design
generate_target all [get_files design_1.bd]
export_ip_user_files -of_objects [get_files design_1.bd] -no_script -sync -force -quiet
update_compile_order -fileset sources_1

reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1

set status [get_property STATUS [get_runs impl_1]]
puts "IMPL_1_STATUS=$status"
if {![string match "*write_bitstream Complete*" $status]} {
  puts "ERROR: implementation did not complete bitstream generation"
  exit 1
}

open_run impl_1
report_utilization -file C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/post_fix_utilization.rpt
report_timing_summary -file C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/post_fix_timing_summary.rpt

write_hw_platform -fixed -include_bit -force -file C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/design_1_wrapper_post_fix.xsa

puts "BITSTREAM_PATH=C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.runs/impl_1/design_1_wrapper.bit"
puts "HWH_PATH=C:/Users/pjw98/Documents/TUM/SS26/CNN-PL_SS26/lab_1_edge/lab_1_edge.gen/sources_1/bd/design_1/hw_handoff/design_1.hwh"
puts "BUILD_BITSTREAM_DONE_OK"

close_project
