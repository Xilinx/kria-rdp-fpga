# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT

set proj_name gp_carrier_robo_intf
set proj_dir project/carrier
set out_dir xsa_carrier_robo_intf
set part xcsu200p-sbvf900-2-e
set ip_repo_path {./ip}
set src_repo_path {./src}
set ::src_dir $src_repo_path
set jobs 8

# parse arguments
for { set i 0 } { $i < $argc } { incr i } {
  # jobs
  if { [lindex $argv $i] == "-jobs" } {
    incr i
    set jobs [lindex $argv $i]
  }
}

create_project -name $proj_name -force -dir $proj_dir -part $part

# The patch and the renames leave the stock IP's checksums in component.xml; recompute them
# before the catalog first reads the repository, or the instance is created from the old data.
ipx::open_ipxact_file $ip_repo_path/axi_uartlite_rs485_v2_0/component.xml
ipx::update_checksums [ipx::current_core]
ipx::save_core [ipx::current_core]
ipx::unload_core [ipx::current_core]
set_property ip_repo_paths $ip_repo_path [current_project]
update_ip_catalog

# Module sources first: the block design references them by name.
foreach f {eth_axi_ctrl.v gp_usr_irq.v gp_iobuf.v gp_rx_admit.v dtbo_rom.v} {
    add_files -norecurse -fileset sources_1 $src_repo_path/$f
}
# Initial contents of the DTBO ROM; config_bd.tcl points the dtbo_rom cell's INIT_FILE at it.
add_files -norecurse -fileset sources_1 $src_repo_path/dtbo_rom_init.mem
update_compile_order -fileset sources_1

# The same three groups in the same order as the reference build.
set xdc_always {default.xdc pcie.xdc}
set xdc_robo {ethernet_rgmii_dual.xdc emcclk.xdc com_hpc_gpio.xdc peripherals.xdc pmod_gpio.xdc imu_spi.xdc ethernet_10g.xdc qsfp_i2c.xdc dphy_rx.xdc camera_sideband.xdc a2b_i2c.xdc a2b_i2s_rx.xdc fusa_spi.xdc espi_alert.xdc lpddr5.xdc ot_shutdown.xdc}
# Implementation only: these name objects inside IP that is a black box at synthesis.
# Read then, the objects match nothing and the constraint is dropped with no error.
set xdc_impl {ethernet_10g_impl.xdc emcclk_impl.xdc imu_spi_impl.xdc fusa_spi_impl.xdc pcie_clock_root_impl.xdc}
foreach f [concat $xdc_always $xdc_robo] {
    add_files -fileset constrs_1 -norecurse xdc/$f
}
foreach f $xdc_impl {
    add_files -fileset constrs_1 -norecurse xdc/$f
    set_property USED_IN_SYNTHESIS false [get_files xdc/$f]
}
# Read after the IP constraints, so its RGMII input delays replace the Ethernet IP's.
add_files -fileset constrs_1 -norecurse xdc/timing_impl.xdc
set_property USED_IN_SYNTHESIS false [get_files xdc/timing_impl.xdc]
set_property PROCESSING_ORDER LATE [get_files xdc/timing_impl.xdc]

# Create block diagram design and set as current design
create_bd_design $proj_name
current_bd_design $proj_name

# Set current bd instance as root of current design
set parentCell [get_bd_cells /]
set parentObj [get_bd_cells $parentCell]
current_bd_instance $parentObj

# config_bd.tcl returns non-zero, without a Tcl error, when an IP it needs is not in the catalog.
set rc [source scripts/config_bd.tcl]
if { ($rc ne "" && $rc != 0) || [llength [get_bd_cells -quiet]] == 0 } {
    puts "ERROR: scripts/config_bd.tcl did not build the block design (returned '$rc')"
    exit 1
}
save_bd_design

set bd_file [get_files ${proj_name}.bd]
make_wrapper -files $bd_file -top -import
set_property top ${proj_name}_wrapper [current_fileset]
update_compile_order -fileset sources_1
generate_target all $bd_file

set_property AUTO_INCREMENTAL_CHECKPOINT 0 [get_runs synth_1]

launch_runs synth_1 -jobs $jobs
wait_on_run synth_1

launch_runs impl_1 -to_step write_bitstream -jobs $jobs
wait_on_run impl_1

source scripts/post_impl.tcl

exit
