# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# After implementation: reports, the .xsa, the PDI, and the DTBO ROM files.
# Sourced by scripts/main.tcl; uses its proj_name, proj_dir, out_dir.

file mkdir $out_dir
open_run impl_1

set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1 -nworst 1]]
set whs [get_property SLACK [get_timing_paths -delay_type min -max_paths 1 -nworst 1]]
puts "INFO: TIMING  WNS = $wns ns   WHS = $whs ns"
report_utilization    -file $proj_dir/${proj_name}_utilization.rpt
report_timing_summary -file $proj_dir/${proj_name}_timing.rpt
report_datasheet -show_all_corners -file $proj_dir/${proj_name}_datasheet.rpt

# -fixed: the project has no platform.* properties, so the default (extensible) XSA fails.
write_hw_platform -force -fixed -include_bit -file $proj_dir/${proj_name}.xsa
validate_hw_platform -verbose $proj_dir/${proj_name}.xsa
file copy -force $proj_dir/${proj_name}.xsa $out_dir/.

# DTBO ROM: the MMI plus the files UpdateMEM and bootgen need to replace its contents.
set impl $proj_dir/${proj_name}.runs/impl_1
write_mem_info -force $out_dir/${proj_name}_wrapper.mmi
foreach f [list ${proj_name}_wrapper.rcdo ${proj_name}_wrapper.bif static_files/plm.elf] {
    file copy -force $impl/$f $out_dir/.
}
foreach ext {pdi ltx} {
    if { [file exists $impl/${proj_name}_wrapper.$ext] } {
        file copy -force $impl/${proj_name}_wrapper.$ext $out_dir/.
        puts "INFO: archived ${proj_name}_wrapper.$ext -> $out_dir/"
    }
}

foreach rpt [list ${proj_name}_utilization.rpt ${proj_name}_timing.rpt ${proj_name}_datasheet.rpt] {
    if { [file exists $proj_dir/$rpt] } { file copy -force $proj_dir/$rpt $out_dir/. }
}
puts "INFO: build complete -> $out_dir/${proj_name}.xsa  (WNS=$wns WHS=$whs)"
