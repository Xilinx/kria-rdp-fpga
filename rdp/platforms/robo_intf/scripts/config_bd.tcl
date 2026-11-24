# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT

# Block design for the robo_intf carrier configuration of the FPGA reference design.
#
# Generated from the block design of the reference build with write_bd_tcl, then edited:
# the project header is removed (the flow creates the project), and the DTBO ROM init file
# is resolved from $::src_dir, the same as the other source files.
#
# Requires: the module sources (dtbo_rom, eth_axi_ctrl, gp_iobuf, gp_rx_admit, gp_usr_irq)
# are added to the project before this file is sourced. scripts/main.tcl does that.
#
# This file creates the design gp_carrier_robo_intf. Sourced from scripts/main.tcl only.

# CHANGE DESIGN NAME HERE
variable design_name
set design_name gp_carrier_robo_intf

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {
   set list_check_ips "\ 
xilinx.com:ip:qdma:*\
xilinx.com:ip:util_ds_buf:*\
xilinx.com:ip:proc_sys_reset:*\
xilinx.com:inline_hdl:ilconstant:*\
xilinx.com:ip:axi_bram_ctrl:*\
xilinx.com:ip:clk_wiz:*\
xilinx.com:ip:axi_uartlite_rs485:*\
xilinx.com:ip:axi_iic:*\
xilinx.com:ip:i2s_receiver:*\
xilinx.com:ip:audio_formatter:*\
xilinx.com:ip:canfd:*\
xilinx.com:ip:axi_ethernet:*\
xilinx.com:ip:axi_mcdma:*\
xilinx.com:ip:axi_gpio:*\
xilinx.com:ip:axi_quad_spi:*\
xilinx.com:inline_hdl:ilslice:*\
xilinx.com:ip:system_management_wiz:*\
xilinx.com:ip:pmcbridge:*\
xilinx.com:ip:xxv_ethernet:*\
xilinx.com:ip:axis_data_fifo:*\
xilinx.com:ip:mipi_csi2_rx_subsystem:*\
xilinx.com:ip:v_frmbuf_wr:*\
xilinx.com:ip:axis_subset_converter:*\
xilinx.com:ip:axis_broadcaster:*\
xilinx.com:ip:axi_clock_converter:*\
xilinx.com:ip:lpddrmc:*\
xilinx.com:inline_hdl:ilconcat:*\
xilinx.com:ip:smartconnect:*\
"

   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

##################################################################
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\ 
dtbo_rom\
eth_axi_ctrl\
eth_axi_ctrl\
gp_iobuf\
gp_rx_admit\
gp_usr_irq\
"

   set list_mods_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2020 -severity "INFO" "Checking if the following modules exist in the project's sources: $list_check_mods ."

   foreach mod_vlnv $list_check_mods {
      if { [can_resolve_reference $mod_vlnv] == 0 } {
         lappend list_mods_missing $mod_vlnv
      }
   }

   if { $list_mods_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2021 -severity "ERROR" "The following module(s) are not found in the project: $list_mods_missing" }
      common::send_gid_msg -ssname BD::TCL -id 2022 -severity "INFO" "Please add source files for the missing module(s) above."
      set bCheckIPsPassed 0
   }
}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################



# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set pcie_refclk [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 pcie_refclk ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {100000000} \
   ] $pcie_refclk

  set pcie_mgt [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:pcie_7x_mgt_rtl:1.0 pcie_mgt ]

  set a2b_i2c [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 a2b_i2c ]

  set CAN_INTERFACE_0 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:can_rtl:1.0 CAN_INTERFACE_0 ]

  set CAN_INTERFACE_1 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:can_rtl:1.0 CAN_INTERFACE_1 ]

  set rgmii_0 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:rgmii_rtl:1.0 rgmii_0 ]

  set mdio_0 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:mdio_rtl:1.0 mdio_0 ]

  set rgmii_1 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:rgmii_rtl:1.0 rgmii_1 ]

  set pmod_gpio [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 pmod_gpio ]

  set eth_10g_refclk [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 eth_10g_refclk ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {156250000} \
   ] $eth_10g_refclk

  set eth_10g_gt [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gt_rtl:1.0 eth_10g_gt ]

  set qsfp_i2c [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 qsfp_i2c ]

  set gmsl_i2c [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 gmsl_i2c ]

  set fpga_i2c [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 fpga_i2c ]

  set gmsl_gpio [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 gmsl_gpio ]

  set dphy_rxa [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:mipi_phy_rtl:1.0 dphy_rxa ]

  set sys_clk_0 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 sys_clk_0 ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {266670000} \
   ] $sys_clk_0

  set lpddr5_sdram [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:lpddr5_rtl:1.0 lpddr5_sdram ]


  # Create ports
  set pcie_perstn [ create_bd_port -dir I -type rst pcie_perstn ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_LOW} \
 ] $pcie_perstn
  set pcie_clkreq_n [ create_bd_port -dir O -from 0 -to 0 pcie_clkreq_n ]
  set pcie_waken [ create_bd_port -dir O -from 0 -to 0 pcie_waken ]
  set emcclk [ create_bd_port -dir I -type clk -freq_hz 150000000 emcclk ]
  set rs485_txd [ create_bd_port -dir O rs485_txd ]
  set rs485_rxd [ create_bd_port -dir I rs485_rxd ]
  set rs485_de [ create_bd_port -dir O rs485_de ]
  set rs485_re_n [ create_bd_port -dir O rs485_re_n ]
  set a2b_bclk [ create_bd_port -dir O a2b_bclk ]
  set a2b_sync [ create_bd_port -dir O a2b_sync ]
  set a2b_dtx0 [ create_bd_port -dir I a2b_dtx0 ]
  set a2b_dtx1 [ create_bd_port -dir I a2b_dtx1 ]
  set imu_spi_sclk [ create_bd_port -dir O imu_spi_sclk ]
  set imu_spi_mosi [ create_bd_port -dir O imu_spi_mosi ]
  set imu_spi_miso [ create_bd_port -dir I imu_spi_miso ]
  set imu_spi_cs_n [ create_bd_port -dir O -from 0 -to 0 imu_spi_cs_n ]
  set fusa_spi_sclk [ create_bd_port -dir O fusa_spi_sclk ]
  set fusa_spi_mosi [ create_bd_port -dir O fusa_spi_mosi ]
  set fusa_spi_miso [ create_bd_port -dir I fusa_spi_miso ]
  set fusa_spi_cs_n [ create_bd_port -dir O -from 0 -to 0 fusa_spi_cs_n ]
  set imu_sync [ create_bd_port -dir O -from 0 -to 0 imu_sync ]
  set can0_stby [ create_bd_port -dir O -from 0 -to 0 can0_stby ]
  set can0_silent [ create_bd_port -dir O -from 0 -to 0 can0_silent ]
  set can1_stby [ create_bd_port -dir O -from 0 -to 0 can1_stby ]
  set can1_silent [ create_bd_port -dir O -from 0 -to 0 can1_silent ]
  set imu_dr [ create_bd_port -dir I imu_dr ]
  set com_hpc_gpio_tri_io [ create_bd_port -dir IO -from 3 -to 0 com_hpc_gpio_tri_io ]
  set espi_alert_b [ create_bd_port -dir O -from 0 -to 0 espi_alert_b ]
  set phy_resetn [ create_bd_port -dir O -from 0 -to 0 -type rst phy_resetn ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_LOW} \
 ] $phy_resetn
  set qsfp_i2c_alert [ create_bd_port -dir I qsfp_i2c_alert ]

  # Create instance: qdma_0, and set properties
  set qdma_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:qdma qdma_0 ]
  set_property -dict [list \
    CONFIG.MSI_X_OPTIONS {MSI-X_External} \
    CONFIG.PF0_MSIX_CAP_TABLE_SIZE_qdma {01F} \
    CONFIG.axi_data_width {256_bit} \
    CONFIG.axibar_notranslate {true} \
    CONFIG.axilite_master_en {false} \
    CONFIG.bridge_burst {TRUE} \
    CONFIG.csr_axilite_slave {false} \
    CONFIG.dma_intf_sel_qdma {AXI_MM} \
    CONFIG.en_axi_master_if {true} \
    CONFIG.en_axi_st_qdma {false} \
    CONFIG.en_bridge {true} \
    CONFIG.en_gt_selection {true} \
    CONFIG.functional_mode {AXI_Bridge} \
    CONFIG.mode_selection {Advanced} \
    CONFIG.pf0_bar0_64bit_qdma {false} \
    CONFIG.pf0_bar0_scale_qdma {Kilobytes} \
    CONFIG.pf0_bar0_size_qdma {256} \
    CONFIG.pf0_bar0_type_qdma {MSI-X_Table} \
    CONFIG.pf0_bar1_enabled_qdma {true} \
    CONFIG.pf0_bar1_scale_qdma {Megabytes} \
    CONFIG.pf0_bar1_size_qdma {128} \
    CONFIG.pf0_bar1_type_qdma {AXI_Bridge_Master} \
    CONFIG.pf0_bar2_64bit_qdma {true} \
    CONFIG.pf0_bar2_enabled_qdma {true} \
    CONFIG.pf0_bar2_prefetchable_qdma {true} \
    CONFIG.pf0_bar2_scale_qdma {Gigabytes} \
    CONFIG.pf0_bar2_size_qdma {4} \
    CONFIG.pf0_bar2_type_qdma {AXI_Bridge_Master} \
    CONFIG.pf0_class_code_base_qdma {08} \
    CONFIG.pf0_class_code_interface_qdma {00} \
    CONFIG.pf0_class_code_sub_qdma {80} \
    CONFIG.pf0_device_id {5720} \
    CONFIG.pf0_pciebar2axibar_1 {0x0000000040000000} \
    CONFIG.pf0_pciebar2axibar_2 {0x0000000100000000} \
    CONFIG.pf0_revision_id {11} \
    CONFIG.pf0_subsystem_id {000E} \
    CONFIG.pf0_subsystem_vendor_id {10EE} \
    CONFIG.pl_link_cap_max_link_speed {16.0_GT/s} \
    CONFIG.pl_link_cap_max_link_width {X4} \
    CONFIG.select_quad {GTH_Quad_221} \
    CONFIG.vendor_id {10EE} \
  ] $qdma_0


  # Create instance: util_ds_buf, and set properties
  set util_ds_buf [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf util_ds_buf ]
  set_property CONFIG.C_BUF_TYPE {IBUFDSGTE} $util_ds_buf


  # Create instance: proc_sys_reset_0, and set properties
  set proc_sys_reset_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_0 ]

  # Create instance: clkreq_tielow, and set properties
  set clkreq_tielow [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant clkreq_tielow ]
  set_property -dict [list \
    CONFIG.CONST_VAL {0} \
    CONFIG.CONST_WIDTH {1} \
  ] $clkreq_tielow


  # Create instance: wake_tiehigh, and set properties
  set wake_tiehigh [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant wake_tiehigh ]
  set_property -dict [list \
    CONFIG.CONST_VAL {1} \
    CONFIG.CONST_WIDTH {1} \
  ] $wake_tiehigh


  # Create instance: dtbo_rom_ctrl, and set properties
  set dtbo_rom_ctrl [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl dtbo_rom_ctrl ]
  set_property -dict [list \
    CONFIG.READ_LATENCY {1} \
    CONFIG.SINGLE_PORT_BRAM {1} \
  ] $dtbo_rom_ctrl


  # Create instance: dtbo_rom_0, and set properties
  set block_name dtbo_rom
  set block_cell_name dtbo_rom_0
  if { [catch {set dtbo_rom_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $dtbo_rom_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property CONFIG.INIT_FILE [file normalize [file join $::src_dir dtbo_rom_init.mem]] $dtbo_rom_0


  # Create instance: emcclk_bufg_perif_clk_wiz, and set properties
  set emcclk_bufg_perif_clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf emcclk_bufg_perif_clk_wiz ]
  set_property CONFIG.C_BUF_TYPE {BUFG} $emcclk_bufg_perif_clk_wiz


  # Create instance: perif_clk_wiz, and set properties
  set perif_clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz perif_clk_wiz ]
  set_property -dict [list \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {100.000} \
    CONFIG.CLKOUT2_REQUESTED_OUT_FREQ {40.000} \
    CONFIG.CLKOUT2_USED {true} \
    CONFIG.CLKOUT3_REQUESTED_OUT_FREQ {80.000} \
    CONFIG.CLKOUT3_USED {true} \
    CONFIG.CLKOUT4_REQUESTED_OUT_FREQ {200.000} \
    CONFIG.CLKOUT4_USED {true} \
    CONFIG.NUM_OUT_CLKS {4} \
    CONFIG.PRIM_IN_FREQ {150.000} \
    CONFIG.PRIM_SOURCE {Global_buffer} \
    CONFIG.RESET_TYPE {ACTIVE_LOW} \
    CONFIG.USE_LOCKED {false} \
  ] $perif_clk_wiz


  # Create instance: proc_sys_reset_pclk, and set properties
  set proc_sys_reset_pclk [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_pclk ]

  # Create instance: rs485, and set properties
  set rs485 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_uartlite_rs485 rs485 ]
  set_property -dict [list \
    CONFIG.C_BAUDRATE {230400} \
    CONFIG.C_TXEN_DELAY {1} \
  ] $rs485


  # Create instance: a2b_i2c, and set properties
  set a2b_i2c [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic a2b_i2c ]

  # Create instance: i2s0_rx, and set properties
  set i2s0_rx [ create_bd_cell -type ip -vlnv xilinx.com:ip:i2s_receiver i2s0_rx ]
  set_property -dict [list \
    CONFIG.C_32BIT_LR {1} \
    CONFIG.C_DWIDTH {24} \
    CONFIG.C_IS_MASTER {1} \
    CONFIG.C_NUM_CHANNELS {4} \
  ] $i2s0_rx


  # Create instance: emcclk_bufg_aud_clk_wiz, and set properties
  set emcclk_bufg_aud_clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf emcclk_bufg_aud_clk_wiz ]
  set_property CONFIG.C_BUF_TYPE {BUFG} $emcclk_bufg_aud_clk_wiz


  # Create instance: aud_clk_wiz, and set properties
  set aud_clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz aud_clk_wiz ]
  set_property -dict [list \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {24.576923} \
    CONFIG.NUM_OUT_CLKS {1} \
    CONFIG.PRIM_IN_FREQ {150.000} \
    CONFIG.PRIM_SOURCE {Global_buffer} \
    CONFIG.RESET_TYPE {ACTIVE_LOW} \
    CONFIG.USE_LOCKED {false} \
  ] $aud_clk_wiz


  # Create instance: aud_rst, and set properties
  set aud_rst [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset aud_rst ]

  # Create instance: i2s0_fmt, and set properties
  set i2s0_fmt [ create_bd_cell -type ip -vlnv xilinx.com:ip:audio_formatter i2s0_fmt ]
  set_property -dict [list \
    CONFIG.C_INCLUDE_MM2S {0} \
    CONFIG.C_INCLUDE_S2MM {1} \
    CONFIG.C_MAX_NUM_CHANNELS_S2MM {4} \
    CONFIG.C_S2MM_ADDR_WIDTH {64} \
    CONFIG.C_S2MM_ASYNC_CLOCK {1} \
  ] $i2s0_fmt


  # Create instance: canfd_0, and set properties
  set canfd_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:canfd canfd_0 ]
  set_property CONFIG.C_EN_APB {0} $canfd_0


  # Create instance: canfd_1, and set properties
  set canfd_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:canfd canfd_1 ]
  set_property CONFIG.C_EN_APB {0} $canfd_1


  # Create instance: axi_ethernet_0, and set properties
  set axi_ethernet_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_ethernet axi_ethernet_0 ]
  set_property -dict [list \
    CONFIG.EN_IODELAY {false} \
    CONFIG.PHY_TYPE {RGMII} \
  ] $axi_ethernet_0


  # Create instance: axi_mcdma_0, and set properties
  set axi_mcdma_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_mcdma axi_mcdma_0 ]
  set_property -dict [list \
    CONFIG.c_addr_width {64} \
    CONFIG.c_include_mm2s {1} \
    CONFIG.c_include_mm2s_dre {1} \
    CONFIG.c_include_s2mm {1} \
    CONFIG.c_include_s2mm_dre {1} \
    CONFIG.c_mm2s_burst_size {64} \
    CONFIG.c_num_mm2s_channels {1} \
    CONFIG.c_num_s2mm_channels {1} \
    CONFIG.c_s2mm_burst_size {64} \
    CONFIG.c_sg_length_width {16} \
  ] $axi_mcdma_0


  # Create instance: eth_clk_wiz, and set properties
  set eth_clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz eth_clk_wiz ]
  set_property -dict [list \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {125.000} \
    CONFIG.CLKOUT2_REQUESTED_OUT_FREQ {125.000} \
    CONFIG.CLKOUT2_USED {true} \
    CONFIG.NUM_OUT_CLKS {2} \
    CONFIG.PRIM_IN_FREQ {150.000} \
    CONFIG.PRIM_SOURCE {Global_buffer} \
    CONFIG.RESET_TYPE {ACTIVE_LOW} \
    CONFIG.USE_LOCKED {false} \
  ] $eth_clk_wiz


  # Create instance: emcclk_bufg_eth_clk_wiz, and set properties
  set emcclk_bufg_eth_clk_wiz [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf emcclk_bufg_eth_clk_wiz ]
  set_property CONFIG.C_BUF_TYPE {BUFG} $emcclk_bufg_eth_clk_wiz


  # Create instance: eth_axi_ctrl_0, and set properties
  set block_name eth_axi_ctrl
  set block_cell_name eth_axi_ctrl_0
  if { [catch {set eth_axi_ctrl_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $eth_axi_ctrl_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: axi_ethernet_1, and set properties
  set axi_ethernet_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_ethernet axi_ethernet_1 ]
  set_property -dict [list \
    CONFIG.EN_IODELAY {false} \
    CONFIG.PHY_TYPE {RGMII} \
  ] $axi_ethernet_1


  # Create instance: axi_mcdma_1, and set properties
  set axi_mcdma_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_mcdma axi_mcdma_1 ]
  set_property -dict [list \
    CONFIG.c_addr_width {64} \
    CONFIG.c_include_mm2s {1} \
    CONFIG.c_include_mm2s_dre {1} \
    CONFIG.c_include_s2mm {1} \
    CONFIG.c_include_s2mm_dre {1} \
    CONFIG.c_mm2s_burst_size {64} \
    CONFIG.c_num_mm2s_channels {1} \
    CONFIG.c_num_s2mm_channels {1} \
    CONFIG.c_s2mm_burst_size {64} \
    CONFIG.c_sg_length_width {16} \
  ] $axi_mcdma_1


  # Create instance: eth_axi_ctrl_1, and set properties
  set block_name eth_axi_ctrl
  set block_cell_name eth_axi_ctrl_1
  if { [catch {set eth_axi_ctrl_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $eth_axi_ctrl_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: eth_mdio_tiehi, and set properties
  set eth_mdio_tiehi [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant eth_mdio_tiehi ]
  set_property -dict [list \
    CONFIG.CONST_VAL {1} \
    CONFIG.CONST_WIDTH {1} \
  ] $eth_mdio_tiehi


  # Create instance: pmod_gpio, and set properties
  set pmod_gpio [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio pmod_gpio ]
  set_property -dict [list \
    CONFIG.C_GPIO_WIDTH {4} \
    CONFIG.C_INTERRUPT_PRESENT {1} \
    CONFIG.C_IS_DUAL {0} \
  ] $pmod_gpio


  # Create instance: imu_spi, and set properties
  set imu_spi [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_quad_spi imu_spi ]
  set_property -dict [list \
    CONFIG.C_NUM_SS_BITS {1} \
    CONFIG.C_NUM_TRANSFER_BITS {8} \
    CONFIG.C_SCK_RATIO {16} \
    CONFIG.C_SPI_MODE {0} \
    CONFIG.C_USE_STARTUP {0} \
  ] $imu_spi


  # Create instance: fusa_spi, and set properties
  set fusa_spi [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_quad_spi fusa_spi ]
  set_property -dict [list \
    CONFIG.C_NUM_SS_BITS {1} \
    CONFIG.C_NUM_TRANSFER_BITS {8} \
    CONFIG.C_SCK_RATIO {8} \
    CONFIG.C_SPI_MODE {0} \
    CONFIG.C_USE_STARTUP {0} \
  ] $fusa_spi


  # Create instance: board_mgmt_gpio, and set properties
  set board_mgmt_gpio [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio board_mgmt_gpio ]
  set_property -dict [list \
    CONFIG.C_ALL_INPUTS_2 {0} \
    CONFIG.C_ALL_OUTPUTS {1} \
    CONFIG.C_DOUT_DEFAULT {0x00000000} \
    CONFIG.C_DOUT_DEFAULT_2 {0x00000000} \
    CONFIG.C_GPIO2_WIDTH {10} \
    CONFIG.C_GPIO_WIDTH {8} \
    CONFIG.C_IS_DUAL {1} \
    CONFIG.C_TRI_DEFAULT_2 {0xFFFFFFFF} \
  ] $board_mgmt_gpio


  # Create instance: imu_sync_slice, and set properties
  set imu_sync_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice imu_sync_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {0} \
    CONFIG.DIN_TO {0} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $imu_sync_slice


  # Create instance: can0_stby_slice, and set properties
  set can0_stby_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice can0_stby_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {2} \
    CONFIG.DIN_TO {2} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $can0_stby_slice


  # Create instance: can0_silent_slice, and set properties
  set can0_silent_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice can0_silent_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {3} \
    CONFIG.DIN_TO {3} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $can0_silent_slice


  # Create instance: can1_stby_slice, and set properties
  set can1_stby_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice can1_stby_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {4} \
    CONFIG.DIN_TO {4} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $can1_stby_slice


  # Create instance: can1_silent_slice, and set properties
  set can1_silent_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice can1_silent_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {5} \
    CONFIG.DIN_TO {5} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $can1_silent_slice


  # Create instance: com_hpc_iobuf, and set properties
  set block_name gp_iobuf
  set block_cell_name com_hpc_iobuf
  if { [catch {set com_hpc_iobuf [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $com_hpc_iobuf eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: board_mgmt_gpio2_o, and set properties
  set board_mgmt_gpio2_o [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice board_mgmt_gpio2_o ]
  set_property -dict [list \
    CONFIG.DIN_FROM {4} \
    CONFIG.DIN_TO {1} \
    CONFIG.DIN_WIDTH {10} \
    CONFIG.DOUT_WIDTH {4} \
  ] $board_mgmt_gpio2_o


  # Create instance: board_mgmt_gpio2_t, and set properties
  set board_mgmt_gpio2_t [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice board_mgmt_gpio2_t ]
  set_property -dict [list \
    CONFIG.DIN_FROM {4} \
    CONFIG.DIN_TO {1} \
    CONFIG.DIN_WIDTH {10} \
    CONFIG.DOUT_WIDTH {4} \
  ] $board_mgmt_gpio2_t


  # Create instance: sysmon, and set properties
  set sysmon [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_management_wiz sysmon ]
  set_property -dict [list \
    CONFIG.AVERAGE_ENABLE_TEMPERATURE {false} \
    CONFIG.AVERAGE_ENABLE_VBRAM {false} \
    CONFIG.AVERAGE_ENABLE_VCCAUX {false} \
    CONFIG.AVERAGE_ENABLE_VCCINT {false} \
    CONFIG.CHANNEL_ENABLE_CALIBRATION {true} \
    CONFIG.CHANNEL_ENABLE_TEMPERATURE {true} \
    CONFIG.CHANNEL_ENABLE_VBRAM {true} \
    CONFIG.CHANNEL_ENABLE_VCCAUX {true} \
    CONFIG.CHANNEL_ENABLE_VCCINT {true} \
    CONFIG.CHANNEL_ENABLE_VP_VN {false} \
    CONFIG.CHANNEL_ENABLE_VREFN {false} \
    CONFIG.CHANNEL_ENABLE_VREFP {false} \
    CONFIG.CHANNEL_ENABLE_VUSER0 {false} \
    CONFIG.CHANNEL_ENABLE_VUSER1 {false} \
    CONFIG.CHANNEL_ENABLE_VUSER2 {false} \
    CONFIG.CHANNEL_ENABLE_VUSER3 {false} \
    CONFIG.DCLK_FREQUENCY {100.0} \
    CONFIG.ENABLE_CALIBRATION_AVERAGING {false} \
    CONFIG.ENABLE_VBRAM_ALARM {true} \
    CONFIG.INTERFACE_SELECTION {Enable_AXI} \
    CONFIG.OT_ALARM {true} \
    CONFIG.REFERENCE {Internal} \
    CONFIG.SERIAL_INTERFACE {None} \
    CONFIG.TEMPERATURE_ALARM_OT_RESET {85.0} \
    CONFIG.TEMPERATURE_ALARM_OT_TRIGGER {100.0} \
    CONFIG.TEMPERATURE_ALARM_RESET {75.0} \
    CONFIG.TEMPERATURE_ALARM_TRIGGER {85.0} \
    CONFIG.UNDER_OT_ALARM {false} \
    CONFIG.UNDER_TEMP_ALARM {false} \
    CONFIG.USER_TEMP_ALARM {true} \
    CONFIG.VBRAM_ALARM_LOWER {0.825} \
    CONFIG.VBRAM_ALARM_UPPER {0.876} \
    CONFIG.VCCAUX_ALARM {true} \
    CONFIG.VCCAUX_ALARM_LOWER {1.746} \
    CONFIG.VCCAUX_ALARM_UPPER {1.854} \
    CONFIG.VCCINT_ALARM {true} \
    CONFIG.VCCINT_ALARM_LOWER {0.825} \
    CONFIG.VCCINT_ALARM_UPPER {0.876} \
  ] $sysmon


  # Create instance: pmc_bridge_0, and set properties
  set pmc_bridge_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:pmcbridge pmc_bridge_0 ]

  # Create instance: xxv_ethernet_0, and set properties
  set xxv_ethernet_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xxv_ethernet xxv_ethernet_0 ]
  set_property -dict [list \
    CONFIG.ADD_GT_CNTRL_STS_PORTS {1} \
    CONFIG.BASE_R_KR {BASE-R} \
    CONFIG.CORE {Ethernet MAC+PCS/PMA 64-bit} \
    CONFIG.DATA_PATH_INTERFACE {AXI Stream} \
    CONFIG.DIFFCLK_BOARD_INTERFACE {Custom} \
    CONFIG.ENABLE_GT_BOARD_INTERFACE {1} \
    CONFIG.GT_DRP_CLK {100.00} \
    CONFIG.GT_GROUP_SELECT {Quad_X0Y1} \
    CONFIG.GT_LOCATION {1} \
    CONFIG.GT_REF_CLK_FREQ {156.25} \
    CONFIG.GT_TYPE {GTH} \
    CONFIG.INCLUDE_AXI4_INTERFACE {1} \
    CONFIG.INCLUDE_SHARED_LOGIC {1} \
    CONFIG.INCLUDE_STATISTICS_COUNTERS {1} \
    CONFIG.INCLUDE_USER_FIFO {1} \
    CONFIG.LANE1_GT_LOC {X0Y4} \
    CONFIG.LINE_RATE {10} \
    CONFIG.NUM_OF_CORES {1} \
  ] $xxv_ethernet_0


  # Create instance: axi_mcdma_10g, and set properties
  set axi_mcdma_10g [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_mcdma axi_mcdma_10g ]
  set_property -dict [list \
    CONFIG.c_addr_width {64} \
    CONFIG.c_include_mm2s {1} \
    CONFIG.c_include_mm2s_dre {1} \
    CONFIG.c_include_s2mm {1} \
    CONFIG.c_include_s2mm_dre {1} \
    CONFIG.c_include_sg {1} \
    CONFIG.c_m_axi_mm2s_data_width {64} \
    CONFIG.c_m_axi_s2mm_data_width {64} \
    CONFIG.c_m_axis_mm2s_tdata_width {64} \
    CONFIG.c_mm2s_burst_size {256} \
    CONFIG.c_num_mm2s_channels {1} \
    CONFIG.c_num_s2mm_channels {1} \
    CONFIG.c_s2mm_burst_size {256} \
    CONFIG.c_sg_length_width {16} \
  ] $axi_mcdma_10g


  # Create instance: eth10g_tx_fifo, and set properties
  set eth10g_tx_fifo [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo eth10g_tx_fifo ]
  set_property -dict [list \
    CONFIG.FIFO_DEPTH {8192} \
    CONFIG.FIFO_MODE {2} \
    CONFIG.HAS_RD_DATA_COUNT {0} \
    CONFIG.HAS_WR_DATA_COUNT {0} \
    CONFIG.IS_ACLK_ASYNC {1} \
    CONFIG.TDATA_NUM_BYTES {8} \
    CONFIG.TUSER_WIDTH {1} \
  ] $eth10g_tx_fifo


  # Create instance: eth10g_rx_fifo, and set properties
  set eth10g_rx_fifo [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo eth10g_rx_fifo ]
  set_property -dict [list \
    CONFIG.FIFO_DEPTH {8192} \
    CONFIG.FIFO_MODE {1} \
    CONFIG.HAS_RD_DATA_COUNT {0} \
    CONFIG.HAS_WR_DATA_COUNT {1} \
    CONFIG.IS_ACLK_ASYNC {1} \
    CONFIG.TDATA_NUM_BYTES {8} \
    CONFIG.TUSER_WIDTH {1} \
  ] $eth10g_rx_fifo


  # Create instance: eth10g_dclk_psr, and set properties
  set eth10g_dclk_psr [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset eth10g_dclk_psr ]

  # Create instance: eth10g_clksel, and set properties
  set eth10g_clksel [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant eth10g_clksel ]
  set_property -dict [list \
    CONFIG.CONST_VAL {5} \
    CONFIG.CONST_WIDTH {3} \
  ] $eth10g_clksel


  # Create instance: eth10g_tie0, and set properties
  set eth10g_tie0 [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant eth10g_tie0 ]
  set_property -dict [list \
    CONFIG.CONST_VAL {0} \
    CONFIG.CONST_WIDTH {1} \
  ] $eth10g_tie0


  # Create instance: eth10g_core_psr, and set properties
  set eth10g_core_psr [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset eth10g_core_psr ]

  # Create instance: eth10g_rx_admit, and set properties
  set block_name gp_rx_admit
  set block_cell_name eth10g_rx_admit
  if { [catch {set eth10g_rx_admit [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $eth10g_rx_admit eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [list \
    CONFIG.CNTW {32} \
    CONFIG.DEPTH {8192} \
    CONFIG.HAS_COUNT {0} \
    CONFIG.MARGIN {16} \
    CONFIG.MAXBEATS {1201} \
  ] $eth10g_rx_admit


  # Create instance: eth_10g_gpio, and set properties
  set eth_10g_gpio [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio eth_10g_gpio ]
  set_property -dict [list \
    CONFIG.C_ALL_INPUTS {0} \
    CONFIG.C_GPIO_WIDTH {1} \
    CONFIG.C_IS_DUAL {0} \
  ] $eth_10g_gpio


  # Create instance: eth10g_rxpol_const, and set properties
  set eth10g_rxpol_const [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant eth10g_rxpol_const ]
  set_property -dict [list \
    CONFIG.CONST_VAL {0} \
    CONFIG.CONST_WIDTH {1} \
  ] $eth10g_rxpol_const


  # Create instance: eth10g_txpol_const, and set properties
  set eth10g_txpol_const [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant eth10g_txpol_const ]
  set_property -dict [list \
    CONFIG.CONST_VAL {1} \
    CONFIG.CONST_WIDTH {1} \
  ] $eth10g_txpol_const


  # Create instance: eth10g_txdiffctrl, and set properties
  set eth10g_txdiffctrl [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant eth10g_txdiffctrl ]
  set_property -dict [list \
    CONFIG.CONST_VAL {24} \
    CONFIG.CONST_WIDTH {5} \
  ] $eth10g_txdiffctrl


  # Create instance: qsfp_i2c, and set properties
  set qsfp_i2c [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic qsfp_i2c ]

  # Create instance: espi_alert_tiehi, and set properties
  set espi_alert_tiehi [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant espi_alert_tiehi ]
  set_property -dict [list \
    CONFIG.CONST_VAL {1} \
    CONFIG.CONST_WIDTH {1} \
  ] $espi_alert_tiehi


  # Create instance: gmsl_i2c, and set properties
  set gmsl_i2c [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic gmsl_i2c ]

  # Create instance: fpga_i2c, and set properties
  set fpga_i2c [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic fpga_i2c ]

  # Create instance: gmsl_gpio, and set properties
  set gmsl_gpio [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio gmsl_gpio ]
  set_property -dict [list \
    CONFIG.C_GPIO_WIDTH {5} \
    CONFIG.C_INTERRUPT_PRESENT {1} \
    CONFIG.C_IS_DUAL {0} \
  ] $gmsl_gpio


  # Create instance: csi2_rx, and set properties
  set csi2_rx [ create_bd_cell -type ip -vlnv xilinx.com:ip:mipi_csi2_rx_subsystem csi2_rx ]
  set_property -dict [list \
    CONFIG.CMN_NUM_LANES {4} \
    CONFIG.CMN_NUM_PIXELS {4} \
    CONFIG.CMN_PXL_FORMAT {YUV422_8bit} \
    CONFIG.C_DPHY_LANES {4} \
    CONFIG.C_HS_LINE_RATE {2500} \
    CONFIG.C_IO_TYPE {1} \
    CONFIG.DPY_LINE_RATE {2500} \
    CONFIG.SupportLevel {1} \
  ] $csi2_rx


  # Create instance: v_frmbuf_wr, and set properties
  set v_frmbuf_wr [ create_bd_cell -type ip -vlnv xilinx.com:ip:v_frmbuf_wr v_frmbuf_wr ]
  set_property -dict [list \
    CONFIG.AXIMM_ADDR_WIDTH {64} \
    CONFIG.AXIMM_DATA_WIDTH {128} \
    CONFIG.HAS_YUYV8 {1} \
    CONFIG.MAX_DATA_WIDTH {8} \
    CONFIG.NUM_VIDEO_COMPONENTS {3} \
    CONFIG.SAMPLES_PER_CLOCK {4} \
  ] $v_frmbuf_wr


  # Create instance: v_frmbuf_wr2, and set properties
  set v_frmbuf_wr2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:v_frmbuf_wr v_frmbuf_wr2 ]
  set_property -dict [list \
    CONFIG.AXIMM_ADDR_WIDTH {64} \
    CONFIG.AXIMM_DATA_WIDTH {128} \
    CONFIG.HAS_YUYV8 {1} \
    CONFIG.MAX_DATA_WIDTH {8} \
    CONFIG.NUM_VIDEO_COMPONENTS {3} \
    CONFIG.SAMPLES_PER_CLOCK {4} \
  ] $v_frmbuf_wr2


  # Create instance: vfb0_reset_slice, and set properties
  set vfb0_reset_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice vfb0_reset_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {6} \
    CONFIG.DIN_TO {6} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $vfb0_reset_slice


  # Create instance: proc_sys_reset_vfb0, and set properties
  set proc_sys_reset_vfb0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_vfb0 ]
  set_property CONFIG.C_AUX_RESET_HIGH {1} $proc_sys_reset_vfb0


  # Create instance: vfb1_reset_slice, and set properties
  set vfb1_reset_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice vfb1_reset_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {7} \
    CONFIG.DIN_TO {7} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $vfb1_reset_slice


  # Create instance: proc_sys_reset_vfb1, and set properties
  set proc_sys_reset_vfb1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_vfb1 ]
  set_property CONFIG.C_AUX_RESET_HIGH {1} $proc_sys_reset_vfb1


  # Create instance: csi2_video_resize, and set properties
  set csi2_video_resize [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_subset_converter csi2_video_resize ]
  set_property -dict [list \
    CONFIG.M_HAS_TKEEP {0} \
    CONFIG.M_HAS_TLAST {1} \
    CONFIG.M_HAS_TREADY {1} \
    CONFIG.M_HAS_TSTRB {0} \
    CONFIG.M_TDATA_NUM_BYTES {12} \
    CONFIG.M_TDEST_WIDTH {10} \
    CONFIG.M_TID_WIDTH {0} \
    CONFIG.M_TUSER_WIDTH {1} \
    CONFIG.S_HAS_TKEEP {0} \
    CONFIG.S_HAS_TLAST {1} \
    CONFIG.S_HAS_TREADY {1} \
    CONFIG.S_HAS_TSTRB {0} \
    CONFIG.S_TDATA_NUM_BYTES {8} \
    CONFIG.S_TDEST_WIDTH {10} \
    CONFIG.S_TID_WIDTH {0} \
    CONFIG.S_TUSER_WIDTH {1} \
    CONFIG.TDATA_REMAP {32'b00000000000000000000000000000000,tdata[63:0]} \
    CONFIG.TLAST_REMAP {tlast[0]} \
    CONFIG.TUSER_REMAP {tuser[0:0]} \
  ] $csi2_video_resize

  set_property -dict [list \
    CONFIG.M_HAS_TKEEP.VALUE_MODE {auto} \
    CONFIG.M_HAS_TREADY.VALUE_MODE {auto} \
    CONFIG.M_HAS_TSTRB.VALUE_MODE {auto} \
    CONFIG.M_TDEST_WIDTH.VALUE_MODE {auto} \
    CONFIG.M_TID_WIDTH.VALUE_MODE {auto} \
    CONFIG.S_HAS_TKEEP.VALUE_MODE {auto} \
    CONFIG.S_HAS_TREADY.VALUE_MODE {auto} \
    CONFIG.S_HAS_TSTRB.VALUE_MODE {auto} \
    CONFIG.S_TDEST_WIDTH.VALUE_MODE {auto} \
    CONFIG.S_TID_WIDTH.VALUE_MODE {auto} \
  ] $csi2_video_resize


  # Create instance: csi2_video_bcast, and set properties
  set csi2_video_bcast [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_broadcaster csi2_video_bcast ]
  set_property -dict [list \
    CONFIG.HAS_TKEEP {0} \
    CONFIG.HAS_TLAST {1} \
    CONFIG.HAS_TREADY {1} \
    CONFIG.HAS_TSTRB {0} \
    CONFIG.M_TDATA_NUM_BYTES {12} \
    CONFIG.M_TUSER_WIDTH {1} \
    CONFIG.NUM_MI {2} \
    CONFIG.S_TDATA_NUM_BYTES {12} \
    CONFIG.S_TUSER_WIDTH {1} \
    CONFIG.TDEST_WIDTH {10} \
    CONFIG.TID_WIDTH {0} \
  ] $csi2_video_bcast

  set_property -dict [list \
    CONFIG.HAS_TKEEP.VALUE_MODE {auto} \
    CONFIG.HAS_TLAST.VALUE_MODE {auto} \
    CONFIG.HAS_TREADY.VALUE_MODE {auto} \
    CONFIG.HAS_TSTRB.VALUE_MODE {auto} \
    CONFIG.M_TUSER_WIDTH.VALUE_MODE {auto} \
    CONFIG.S_TUSER_WIDTH.VALUE_MODE {auto} \
    CONFIG.TDEST_WIDTH.VALUE_MODE {auto} \
    CONFIG.TID_WIDTH.VALUE_MODE {auto} \
  ] $csi2_video_bcast


  # Create instance: csi2_reset_slice, and set properties
  set csi2_reset_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice csi2_reset_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {9} \
    CONFIG.DIN_TO {9} \
    CONFIG.DIN_WIDTH {10} \
    CONFIG.DOUT_WIDTH {1} \
  ] $csi2_reset_slice


  # Create instance: proc_sys_reset_csi2, and set properties
  set proc_sys_reset_csi2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_csi2 ]
  set_property CONFIG.C_AUX_RESET_HIGH {1} $proc_sys_reset_csi2


  # Create instance: csi2_ext_rst_tie, and set properties
  set csi2_ext_rst_tie [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant csi2_ext_rst_tie ]
  set_property -dict [list \
    CONFIG.CONST_VAL {1} \
    CONFIG.CONST_WIDTH {1} \
  ] $csi2_ext_rst_tie


  # Create instance: v_frmbuf_wr_cc, and set properties
  set v_frmbuf_wr_cc [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_clock_converter v_frmbuf_wr_cc ]
  set_property CONFIG.ACLK_ASYNC {1} $v_frmbuf_wr_cc


  # Create instance: v_frmbuf_wr2_cc, and set properties
  set v_frmbuf_wr2_cc [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_clock_converter v_frmbuf_wr2_cc ]
  set_property CONFIG.ACLK_ASYNC {1} $v_frmbuf_wr2_cc


  # Create instance: lpddrmc_0, and set properties
  set lpddrmc_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:lpddrmc lpddrmc_0 ]
  set_property -dict [list \
    CONFIG.CONTROLLERTYPE {LPDDR5_SDRAM} \
    CONFIG.DATA_WIDTH {32} \
    CONFIG.INPUTCLK0_PERIOD {3752} \
    CONFIG.LPDDRMC_CONFIG_NUM {config6} \
    CONFIG.LPDDRMC_S1_AXI_EN {false} \
    CONFIG.ROW_WIDTH {16} \
    CONFIG.SPEED_GRADE {LPDDR5X-8533} \
    CONFIG.TCK {1876} \
    CONFIG.USER_XSDB_INTF_EN {FALSE} \
  ] $lpddrmc_0


  # Create instance: phy_resetn_slice, and set properties
  set phy_resetn_slice [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilslice phy_resetn_slice ]
  set_property -dict [list \
    CONFIG.DIN_FROM {1} \
    CONFIG.DIN_TO {1} \
    CONFIG.DIN_WIDTH {8} \
    CONFIG.DOUT_WIDTH {1} \
  ] $phy_resetn_slice


  # Create instance: board_mgmt_gpio2_in, and set properties
  set board_mgmt_gpio2_in [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconcat board_mgmt_gpio2_in ]
  set_property -dict [list \
    CONFIG.IN0_WIDTH {1} \
    CONFIG.IN1_WIDTH {4} \
    CONFIG.IN2_WIDTH {1} \
    CONFIG.IN3_WIDTH {1} \
    CONFIG.IN4_WIDTH {1} \
    CONFIG.IN5_WIDTH {1} \
    CONFIG.IN6_WIDTH {1} \
    CONFIG.NUM_PORTS {7} \
  ] $board_mgmt_gpio2_in


  # Create instance: smc_lite, and set properties
  set smc_lite [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect smc_lite ]
  set_property -dict [list \
    CONFIG.NUM_MI {27} \
    CONFIG.NUM_SI {1} \
  ] $smc_lite


  # Create instance: smc_bar, and set properties
  set smc_bar [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect smc_bar ]
  set_property -dict [list \
    CONFIG.NUM_CLKS {2} \
    CONFIG.NUM_MI {2} \
    CONFIG.NUM_SI {1} \
  ] $smc_bar


  # Create instance: smc_mm, and set properties
  set smc_mm [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect smc_mm ]
  set_property -dict [list \
    CONFIG.NUM_MI {1} \
    CONFIG.NUM_SI {12} \
  ] $smc_mm


  # Create instance: irq_concat, and set properties
  set irq_concat [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconcat irq_concat ]
  set_property CONFIG.NUM_PORTS {32} $irq_concat


  # Create instance: irq_gap_tielow, and set properties
  set irq_gap_tielow [ create_bd_cell -type inline_hdl -vlnv xilinx.com:inline_hdl:ilconstant irq_gap_tielow ]
  set_property -dict [list \
    CONFIG.CONST_VAL {0} \
    CONFIG.CONST_WIDTH {1} \
  ] $irq_gap_tielow


  # Create instance: gp_usr_irq_0, and set properties
  set block_name gp_usr_irq
  set block_cell_name gp_usr_irq_0
  if { [catch {set gp_usr_irq_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $gp_usr_irq_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
    set_property -dict [list \
    CONFIG.N {32} \
    CONFIG.SYNC_IRQ {1} \
  ] $gp_usr_irq_0


  # Create interface connections
  connect_bd_intf_net -intf_net a2b_i2c_IIC [get_bd_intf_ports a2b_i2c] [get_bd_intf_pins a2b_i2c/IIC]
  connect_bd_intf_net -intf_net axi_ethernet_0_m_axis_rxd [get_bd_intf_pins axi_ethernet_0/m_axis_rxd] [get_bd_intf_pins axi_mcdma_0/S_AXIS_S2MM]
  connect_bd_intf_net -intf_net axi_ethernet_0_m_axis_rxs [get_bd_intf_pins axi_ethernet_0/m_axis_rxs] [get_bd_intf_pins eth_axi_ctrl_0/s_axis_rxs]
  connect_bd_intf_net -intf_net axi_ethernet_0_mdio [get_bd_intf_ports mdio_0] [get_bd_intf_pins axi_ethernet_0/mdio]
  connect_bd_intf_net -intf_net axi_ethernet_0_rgmii [get_bd_intf_ports rgmii_0] [get_bd_intf_pins axi_ethernet_0/rgmii]
  connect_bd_intf_net -intf_net axi_ethernet_1_m_axis_rxd [get_bd_intf_pins axi_ethernet_1/m_axis_rxd] [get_bd_intf_pins axi_mcdma_1/S_AXIS_S2MM]
  connect_bd_intf_net -intf_net axi_ethernet_1_m_axis_rxs [get_bd_intf_pins axi_ethernet_1/m_axis_rxs] [get_bd_intf_pins eth_axi_ctrl_1/s_axis_rxs]
  connect_bd_intf_net -intf_net axi_ethernet_1_rgmii [get_bd_intf_ports rgmii_1] [get_bd_intf_pins axi_ethernet_1/rgmii]
  connect_bd_intf_net -intf_net axi_mcdma_0_M_AXIS_MM2S [get_bd_intf_pins axi_mcdma_0/M_AXIS_MM2S] [get_bd_intf_pins axi_ethernet_0/s_axis_txd]
  connect_bd_intf_net -intf_net axi_mcdma_0_M_AXI_MM2S [get_bd_intf_pins smc_mm/S02_AXI] [get_bd_intf_pins axi_mcdma_0/M_AXI_MM2S]
  connect_bd_intf_net -intf_net axi_mcdma_0_M_AXI_S2MM [get_bd_intf_pins smc_mm/S03_AXI] [get_bd_intf_pins axi_mcdma_0/M_AXI_S2MM]
  connect_bd_intf_net -intf_net axi_mcdma_0_M_AXI_SG [get_bd_intf_pins smc_mm/S01_AXI] [get_bd_intf_pins axi_mcdma_0/M_AXI_SG]
  connect_bd_intf_net -intf_net axi_mcdma_10g_M_AXIS_MM2S [get_bd_intf_pins axi_mcdma_10g/M_AXIS_MM2S] [get_bd_intf_pins eth10g_tx_fifo/S_AXIS]
  connect_bd_intf_net -intf_net axi_mcdma_10g_M_AXI_MM2S [get_bd_intf_pins smc_mm/S08_AXI] [get_bd_intf_pins axi_mcdma_10g/M_AXI_MM2S]
  connect_bd_intf_net -intf_net axi_mcdma_10g_M_AXI_S2MM [get_bd_intf_pins smc_mm/S09_AXI] [get_bd_intf_pins axi_mcdma_10g/M_AXI_S2MM]
  connect_bd_intf_net -intf_net axi_mcdma_10g_M_AXI_SG [get_bd_intf_pins smc_mm/S07_AXI] [get_bd_intf_pins axi_mcdma_10g/M_AXI_SG]
  connect_bd_intf_net -intf_net axi_mcdma_1_M_AXIS_MM2S [get_bd_intf_pins axi_mcdma_1/M_AXIS_MM2S] [get_bd_intf_pins axi_ethernet_1/s_axis_txd]
  connect_bd_intf_net -intf_net axi_mcdma_1_M_AXI_MM2S [get_bd_intf_pins smc_mm/S05_AXI] [get_bd_intf_pins axi_mcdma_1/M_AXI_MM2S]
  connect_bd_intf_net -intf_net axi_mcdma_1_M_AXI_S2MM [get_bd_intf_pins smc_mm/S06_AXI] [get_bd_intf_pins axi_mcdma_1/M_AXI_S2MM]
  connect_bd_intf_net -intf_net axi_mcdma_1_M_AXI_SG [get_bd_intf_pins smc_mm/S04_AXI] [get_bd_intf_pins axi_mcdma_1/M_AXI_SG]
  connect_bd_intf_net -intf_net canfd_0_CAN_INTERFACE [get_bd_intf_ports CAN_INTERFACE_0] [get_bd_intf_pins canfd_0/CAN_INTERFACE]
  connect_bd_intf_net -intf_net canfd_1_CAN_INTERFACE [get_bd_intf_ports CAN_INTERFACE_1] [get_bd_intf_pins canfd_1/CAN_INTERFACE]
  connect_bd_intf_net -intf_net csi2_rx_video_out [get_bd_intf_pins csi2_rx/video_out] [get_bd_intf_pins csi2_video_resize/S_AXIS]
  connect_bd_intf_net -intf_net csi2_video_bcast_M00_AXIS [get_bd_intf_pins csi2_video_bcast/M00_AXIS] [get_bd_intf_pins v_frmbuf_wr/s_axis_video]
  connect_bd_intf_net -intf_net csi2_video_bcast_M01_AXIS [get_bd_intf_pins csi2_video_bcast/M01_AXIS] [get_bd_intf_pins v_frmbuf_wr2/s_axis_video]
  connect_bd_intf_net -intf_net csi2_video_resize_M_AXIS [get_bd_intf_pins csi2_video_resize/M_AXIS] [get_bd_intf_pins csi2_video_bcast/S_AXIS]
  connect_bd_intf_net -intf_net dphy_rxa_1 [get_bd_intf_ports dphy_rxa] [get_bd_intf_pins csi2_rx/mipi_phy_if]
  connect_bd_intf_net -intf_net dtbo_rom_ctrl_BRAM_PORTA [get_bd_intf_pins dtbo_rom_ctrl/BRAM_PORTA] [get_bd_intf_pins dtbo_rom_0/BRAM_PORT]
  connect_bd_intf_net -intf_net eth10g_rx_admit_m_axis [get_bd_intf_pins eth10g_rx_admit/m_axis] [get_bd_intf_pins eth10g_rx_fifo/S_AXIS]
  connect_bd_intf_net -intf_net eth10g_rx_fifo_M_AXIS [get_bd_intf_pins eth10g_rx_fifo/M_AXIS] [get_bd_intf_pins axi_mcdma_10g/S_AXIS_S2MM]
  connect_bd_intf_net -intf_net eth10g_tx_fifo_M_AXIS [get_bd_intf_pins eth10g_tx_fifo/M_AXIS] [get_bd_intf_pins xxv_ethernet_0/axis_tx_0]
  connect_bd_intf_net -intf_net eth_10g_refclk_1 [get_bd_intf_ports eth_10g_refclk] [get_bd_intf_pins xxv_ethernet_0/gt_ref_clk]
  connect_bd_intf_net -intf_net eth_axi_ctrl_0_m_axis_txc [get_bd_intf_pins eth_axi_ctrl_0/m_axis_txc] [get_bd_intf_pins axi_ethernet_0/s_axis_txc]
  connect_bd_intf_net -intf_net eth_axi_ctrl_1_m_axis_txc [get_bd_intf_pins eth_axi_ctrl_1/m_axis_txc] [get_bd_intf_pins axi_ethernet_1/s_axis_txc]
  connect_bd_intf_net -intf_net fpga_i2c_IIC [get_bd_intf_ports fpga_i2c] [get_bd_intf_pins fpga_i2c/IIC]
  connect_bd_intf_net -intf_net gmsl_gpio_GPIO [get_bd_intf_ports gmsl_gpio] [get_bd_intf_pins gmsl_gpio/GPIO]
  connect_bd_intf_net -intf_net gmsl_i2c_IIC [get_bd_intf_ports gmsl_i2c] [get_bd_intf_pins gmsl_i2c/IIC]
  connect_bd_intf_net -intf_net i2s0_fmt_m_axi_s2mm [get_bd_intf_pins smc_mm/S00_AXI] [get_bd_intf_pins i2s0_fmt/m_axi_s2mm]
  connect_bd_intf_net -intf_net i2s0_rx_m_axis_aud [get_bd_intf_pins i2s0_rx/m_axis_aud] [get_bd_intf_pins i2s0_fmt/s_axis_s2mm]
  connect_bd_intf_net -intf_net lpddrmc_0_LPDDR5 [get_bd_intf_ports lpddr5_sdram] [get_bd_intf_pins lpddrmc_0/LPDDR5]
  connect_bd_intf_net -intf_net pcie_refclk_1 [get_bd_intf_ports pcie_refclk] [get_bd_intf_pins util_ds_buf/CLK_IN_D]
  connect_bd_intf_net -intf_net pmod_gpio_GPIO [get_bd_intf_ports pmod_gpio] [get_bd_intf_pins pmod_gpio/GPIO]
  connect_bd_intf_net -intf_net qdma_0_M_AXI_BRIDGE [get_bd_intf_pins qdma_0/M_AXI_BRIDGE] [get_bd_intf_pins smc_bar/S00_AXI]
  connect_bd_intf_net -intf_net qdma_0_pcie_mgt [get_bd_intf_ports pcie_mgt] [get_bd_intf_pins qdma_0/pcie_mgt]
  connect_bd_intf_net -intf_net qsfp_i2c_IIC [get_bd_intf_ports qsfp_i2c] [get_bd_intf_pins qsfp_i2c/IIC]
  connect_bd_intf_net -intf_net smc_bar_M00_AXI [get_bd_intf_pins smc_bar/M00_AXI] [get_bd_intf_pins smc_lite/S00_AXI]
  connect_bd_intf_net -intf_net smc_bar_M01_AXI [get_bd_intf_pins smc_bar/M01_AXI] [get_bd_intf_pins lpddrmc_0/S0_AXI]
  connect_bd_intf_net -intf_net smc_lite_M00_AXI [get_bd_intf_pins smc_lite/M00_AXI] [get_bd_intf_pins dtbo_rom_ctrl/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M01_AXI [get_bd_intf_pins smc_lite/M01_AXI] [get_bd_intf_pins rs485/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M02_AXI [get_bd_intf_pins smc_lite/M02_AXI] [get_bd_intf_pins a2b_i2c/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M03_AXI [get_bd_intf_pins smc_lite/M03_AXI] [get_bd_intf_pins i2s0_fmt/s_axi_lite]
  connect_bd_intf_net -intf_net smc_lite_M04_AXI [get_bd_intf_pins smc_lite/M04_AXI] [get_bd_intf_pins i2s0_rx/s_axi_ctrl]
  connect_bd_intf_net -intf_net smc_lite_M05_AXI [get_bd_intf_pins smc_lite/M05_AXI] [get_bd_intf_pins canfd_0/CAN_S_AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M06_AXI [get_bd_intf_pins smc_lite/M06_AXI] [get_bd_intf_pins canfd_1/CAN_S_AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M07_AXI [get_bd_intf_pins smc_lite/M07_AXI] [get_bd_intf_pins axi_ethernet_0/s_axi]
  connect_bd_intf_net -intf_net smc_lite_M08_AXI [get_bd_intf_pins smc_lite/M08_AXI] [get_bd_intf_pins axi_mcdma_0/S_AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M09_AXI [get_bd_intf_pins smc_lite/M09_AXI] [get_bd_intf_pins axi_ethernet_1/s_axi]
  connect_bd_intf_net -intf_net smc_lite_M10_AXI [get_bd_intf_pins smc_lite/M10_AXI] [get_bd_intf_pins axi_mcdma_1/S_AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M11_AXI [get_bd_intf_pins smc_lite/M11_AXI] [get_bd_intf_pins pmod_gpio/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M12_AXI [get_bd_intf_pins smc_lite/M12_AXI] [get_bd_intf_pins imu_spi/AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M13_AXI [get_bd_intf_pins smc_lite/M13_AXI] [get_bd_intf_pins fusa_spi/AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M14_AXI [get_bd_intf_pins smc_lite/M14_AXI] [get_bd_intf_pins board_mgmt_gpio/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M15_AXI [get_bd_intf_pins smc_lite/M15_AXI] [get_bd_intf_pins sysmon/S_AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M16_AXI [get_bd_intf_pins smc_lite/M16_AXI] [get_bd_intf_pins pmc_bridge_0/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M17_AXI [get_bd_intf_pins smc_lite/M17_AXI] [get_bd_intf_pins eth_10g_gpio/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M18_AXI [get_bd_intf_pins smc_lite/M18_AXI] [get_bd_intf_pins xxv_ethernet_0/s_axi_0]
  connect_bd_intf_net -intf_net smc_lite_M19_AXI [get_bd_intf_pins smc_lite/M19_AXI] [get_bd_intf_pins axi_mcdma_10g/S_AXI_LITE]
  connect_bd_intf_net -intf_net smc_lite_M20_AXI [get_bd_intf_pins smc_lite/M20_AXI] [get_bd_intf_pins qsfp_i2c/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M21_AXI [get_bd_intf_pins smc_lite/M21_AXI] [get_bd_intf_pins gmsl_i2c/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M22_AXI [get_bd_intf_pins smc_lite/M22_AXI] [get_bd_intf_pins fpga_i2c/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M23_AXI [get_bd_intf_pins smc_lite/M23_AXI] [get_bd_intf_pins gmsl_gpio/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M24_AXI [get_bd_intf_pins smc_lite/M24_AXI] [get_bd_intf_pins csi2_rx/csirxss_s_axi]
  connect_bd_intf_net -intf_net smc_lite_M25_AXI [get_bd_intf_pins smc_lite/M25_AXI] [get_bd_intf_pins v_frmbuf_wr_cc/S_AXI]
  connect_bd_intf_net -intf_net smc_lite_M26_AXI [get_bd_intf_pins smc_lite/M26_AXI] [get_bd_intf_pins v_frmbuf_wr2_cc/S_AXI]
  connect_bd_intf_net -intf_net smc_mm_M00_AXI [get_bd_intf_pins smc_mm/M00_AXI] [get_bd_intf_pins qdma_0/S_AXI_BRIDGE]
  connect_bd_intf_net -intf_net sys_clk_0_1 [get_bd_intf_ports sys_clk_0] [get_bd_intf_pins lpddrmc_0/SYS_CLK]
  connect_bd_intf_net -intf_net v_frmbuf_wr2_cc_M_AXI [get_bd_intf_pins v_frmbuf_wr2_cc/M_AXI] [get_bd_intf_pins v_frmbuf_wr2/s_axi_CTRL]
  connect_bd_intf_net -intf_net v_frmbuf_wr2_m_axi_mm_video [get_bd_intf_pins smc_mm/S11_AXI] [get_bd_intf_pins v_frmbuf_wr2/m_axi_mm_video]
  connect_bd_intf_net -intf_net v_frmbuf_wr_cc_M_AXI [get_bd_intf_pins v_frmbuf_wr_cc/M_AXI] [get_bd_intf_pins v_frmbuf_wr/s_axi_CTRL]
  connect_bd_intf_net -intf_net v_frmbuf_wr_m_axi_mm_video [get_bd_intf_pins smc_mm/S10_AXI] [get_bd_intf_pins v_frmbuf_wr/m_axi_mm_video]
  connect_bd_intf_net -intf_net xxv_ethernet_0_axis_rx_0 [get_bd_intf_pins xxv_ethernet_0/axis_rx_0] [get_bd_intf_pins eth10g_rx_admit/s_axis]
  connect_bd_intf_net -intf_net xxv_ethernet_0_gt_serial_port [get_bd_intf_ports eth_10g_gt] [get_bd_intf_pins xxv_ethernet_0/gt_serial_port]

  # Create port connections
  connect_bd_net -net Net  [get_bd_ports com_hpc_gpio_tri_io] \
  [get_bd_pins com_hpc_iobuf/io]
  connect_bd_net -net a2b_dtx0_1  [get_bd_ports a2b_dtx0] \
  [get_bd_pins i2s0_rx/sdata_0_in]
  connect_bd_net -net a2b_dtx1_1  [get_bd_ports a2b_dtx1] \
  [get_bd_pins i2s0_rx/sdata_1_in]
  connect_bd_net -net a2b_i2c_iic2intc_irpt  [get_bd_pins a2b_i2c/iic2intc_irpt] \
  [get_bd_pins irq_concat/In3]
  connect_bd_net -net aud_clk_wiz_clk_out1  [get_bd_pins aud_clk_wiz/clk_out1] \
  [get_bd_pins aud_rst/slowest_sync_clk] \
  [get_bd_pins i2s0_rx/aud_mclk]
  connect_bd_net -net aud_rst_peripheral_reset  [get_bd_pins aud_rst/peripheral_reset] \
  [get_bd_pins i2s0_rx/aud_mrst]
  connect_bd_net -net axi_ethernet_0_interrupt  [get_bd_pins axi_ethernet_0/interrupt] \
  [get_bd_pins irq_concat/In8]
  connect_bd_net -net axi_ethernet_0_mac_irq  [get_bd_pins axi_ethernet_0/mac_irq] \
  [get_bd_pins irq_concat/In9]
  connect_bd_net -net axi_ethernet_1_interrupt  [get_bd_pins axi_ethernet_1/interrupt] \
  [get_bd_pins irq_concat/In12]
  connect_bd_net -net axi_ethernet_1_mac_irq  [get_bd_pins axi_ethernet_1/mac_irq] \
  [get_bd_pins irq_concat/In13]
  connect_bd_net -net axi_mcdma_0_mm2s_ch1_introut  [get_bd_pins axi_mcdma_0/mm2s_ch1_introut] \
  [get_bd_pins irq_concat/In10]
  connect_bd_net -net axi_mcdma_0_s2mm_ch1_introut  [get_bd_pins axi_mcdma_0/s2mm_ch1_introut] \
  [get_bd_pins irq_concat/In11]
  connect_bd_net -net axi_mcdma_10g_mm2s_ch1_introut  [get_bd_pins axi_mcdma_10g/mm2s_ch1_introut] \
  [get_bd_pins irq_concat/In16]
  connect_bd_net -net axi_mcdma_10g_s2mm_ch1_introut  [get_bd_pins axi_mcdma_10g/s2mm_ch1_introut] \
  [get_bd_pins irq_concat/In17]
  connect_bd_net -net axi_mcdma_1_mm2s_ch1_introut  [get_bd_pins axi_mcdma_1/mm2s_ch1_introut] \
  [get_bd_pins irq_concat/In14]
  connect_bd_net -net axi_mcdma_1_s2mm_ch1_introut  [get_bd_pins axi_mcdma_1/s2mm_ch1_introut] \
  [get_bd_pins irq_concat/In15]
  connect_bd_net -net board_mgmt_gpio2_in_dout  [get_bd_pins board_mgmt_gpio2_in/dout] \
  [get_bd_pins board_mgmt_gpio/gpio2_io_i]
  connect_bd_net -net board_mgmt_gpio2_o_Dout  [get_bd_pins board_mgmt_gpio2_o/Dout] \
  [get_bd_pins com_hpc_iobuf/o]
  connect_bd_net -net board_mgmt_gpio2_t_Dout  [get_bd_pins board_mgmt_gpio2_t/Dout] \
  [get_bd_pins com_hpc_iobuf/t]
  connect_bd_net -net board_mgmt_gpio_gpio2_io_o  [get_bd_pins board_mgmt_gpio/gpio2_io_o] \
  [get_bd_pins board_mgmt_gpio2_o/Din] \
  [get_bd_pins csi2_reset_slice/Din]
  connect_bd_net -net board_mgmt_gpio_gpio2_io_t  [get_bd_pins board_mgmt_gpio/gpio2_io_t] \
  [get_bd_pins board_mgmt_gpio2_t/Din]
  connect_bd_net -net board_mgmt_gpio_gpio_io_o  [get_bd_pins board_mgmt_gpio/gpio_io_o] \
  [get_bd_pins imu_sync_slice/Din] \
  [get_bd_pins can0_stby_slice/Din] \
  [get_bd_pins can0_silent_slice/Din] \
  [get_bd_pins can1_stby_slice/Din] \
  [get_bd_pins can1_silent_slice/Din] \
  [get_bd_pins vfb0_reset_slice/Din] \
  [get_bd_pins vfb1_reset_slice/Din] \
  [get_bd_pins phy_resetn_slice/Din]
  connect_bd_net -net can0_silent_slice_Dout  [get_bd_pins can0_silent_slice/Dout] \
  [get_bd_ports can0_silent]
  connect_bd_net -net can0_stby_slice_Dout  [get_bd_pins can0_stby_slice/Dout] \
  [get_bd_ports can0_stby]
  connect_bd_net -net can1_silent_slice_Dout  [get_bd_pins can1_silent_slice/Dout] \
  [get_bd_ports can1_silent]
  connect_bd_net -net can1_stby_slice_Dout  [get_bd_pins can1_stby_slice/Dout] \
  [get_bd_ports can1_stby]
  connect_bd_net -net canfd_0_ip2bus_intrevent  [get_bd_pins canfd_0/ip2bus_intrevent] \
  [get_bd_pins irq_concat/In0]
  connect_bd_net -net canfd_1_ip2bus_intrevent  [get_bd_pins canfd_1/ip2bus_intrevent] \
  [get_bd_pins irq_concat/In1]
  connect_bd_net -net clkreq_tielow_dout  [get_bd_pins clkreq_tielow/dout] \
  [get_bd_ports pcie_clkreq_n]
  connect_bd_net -net com_hpc_iobuf_i  [get_bd_pins com_hpc_iobuf/i] \
  [get_bd_pins board_mgmt_gpio2_in/In1]
  connect_bd_net -net csi2_ext_rst_tie_dout  [get_bd_pins csi2_ext_rst_tie/dout] \
  [get_bd_pins proc_sys_reset_csi2/ext_reset_in]
  connect_bd_net -net csi2_reset_slice_Dout  [get_bd_pins csi2_reset_slice/Dout] \
  [get_bd_pins proc_sys_reset_csi2/aux_reset_in] \
  [get_bd_pins board_mgmt_gpio2_in/In6]
  connect_bd_net -net csi2_rx_csirxss_csi_irq  [get_bd_pins csi2_rx/csirxss_csi_irq] \
  [get_bd_pins irq_concat/In24]
  connect_bd_net -net emcclk_1  [get_bd_ports emcclk] \
  [get_bd_pins emcclk_bufg_perif_clk_wiz/BUFG_I] \
  [get_bd_pins emcclk_bufg_aud_clk_wiz/BUFG_I] \
  [get_bd_pins emcclk_bufg_eth_clk_wiz/BUFG_I]
  connect_bd_net -net emcclk_bufg_aud_clk_wiz_BUFG_O  [get_bd_pins emcclk_bufg_aud_clk_wiz/BUFG_O] \
  [get_bd_pins aud_clk_wiz/clk_in1]
  connect_bd_net -net emcclk_bufg_eth_clk_wiz_BUFG_O  [get_bd_pins emcclk_bufg_eth_clk_wiz/BUFG_O] \
  [get_bd_pins eth_clk_wiz/clk_in1]
  connect_bd_net -net emcclk_bufg_perif_clk_wiz_BUFG_O  [get_bd_pins emcclk_bufg_perif_clk_wiz/BUFG_O] \
  [get_bd_pins perif_clk_wiz/clk_in1]
  connect_bd_net -net espi_alert_tiehi_dout  [get_bd_pins espi_alert_tiehi/dout] \
  [get_bd_ports espi_alert_b]
  connect_bd_net -net eth10g_clksel_dout  [get_bd_pins eth10g_clksel/dout] \
  [get_bd_pins xxv_ethernet_0/txoutclksel_in_0] \
  [get_bd_pins xxv_ethernet_0/rxoutclksel_in_0]
  connect_bd_net -net eth10g_core_psr_peripheral_aresetn  [get_bd_pins eth10g_core_psr/peripheral_aresetn] \
  [get_bd_pins eth10g_rx_fifo/s_axis_aresetn] \
  [get_bd_pins eth10g_rx_admit/aresetn]
  connect_bd_net -net eth10g_core_psr_peripheral_reset  [get_bd_pins eth10g_core_psr/peripheral_reset] \
  [get_bd_pins xxv_ethernet_0/tx_reset_0] \
  [get_bd_pins xxv_ethernet_0/rx_reset_0]
  connect_bd_net -net eth10g_dclk_psr_peripheral_reset  [get_bd_pins eth10g_dclk_psr/peripheral_reset] \
  [get_bd_pins xxv_ethernet_0/sys_reset] \
  [get_bd_pins xxv_ethernet_0/gtwiz_reset_tx_datapath_0] \
  [get_bd_pins xxv_ethernet_0/gtwiz_reset_rx_datapath_0]
  connect_bd_net -net eth10g_rx_fifo_axis_wr_data_count  [get_bd_pins eth10g_rx_fifo/axis_wr_data_count] \
  [get_bd_pins eth10g_rx_admit/fifo_wr_count]
  connect_bd_net -net eth10g_rxpol_const_dout  [get_bd_pins eth10g_rxpol_const/dout] \
  [get_bd_pins xxv_ethernet_0/gt_rxpolarity_0]
  connect_bd_net -net eth10g_tie0_dout  [get_bd_pins eth10g_tie0/dout] \
  [get_bd_pins xxv_ethernet_0/pm_tick_0] \
  [get_bd_pins xxv_ethernet_0/ctl_tx_send_idle_0] \
  [get_bd_pins xxv_ethernet_0/ctl_tx_send_lfi_0] \
  [get_bd_pins xxv_ethernet_0/ctl_tx_send_rfi_0]
  connect_bd_net -net eth10g_txdiffctrl_dout  [get_bd_pins eth10g_txdiffctrl/dout] \
  [get_bd_pins xxv_ethernet_0/gt_txdiffctrl_0]
  connect_bd_net -net eth10g_txpol_const_dout  [get_bd_pins eth10g_txpol_const/dout] \
  [get_bd_pins xxv_ethernet_0/gt_txpolarity_0]
  connect_bd_net -net eth_10g_gpio_gpio_io_o  [get_bd_pins eth_10g_gpio/gpio_io_o] \
  [get_bd_pins xxv_ethernet_0/qpllreset_in_0]
  connect_bd_net -net eth_clk_wiz_clk_out1  [get_bd_pins eth_clk_wiz/clk_out1] \
  [get_bd_pins axi_ethernet_0/gtx_clk]
  connect_bd_net -net eth_clk_wiz_clk_out2  [get_bd_pins eth_clk_wiz/clk_out2] \
  [get_bd_pins axi_ethernet_1/gtx_clk]
  connect_bd_net -net eth_mdio_tiehi_dout  [get_bd_pins eth_mdio_tiehi/dout] \
  [get_bd_pins axi_ethernet_1/mdio_mdio_i]
  connect_bd_net -net fpga_i2c_iic2intc_irpt  [get_bd_pins fpga_i2c/iic2intc_irpt] \
  [get_bd_pins irq_concat/In7]
  connect_bd_net -net fusa_spi_io0_o  [get_bd_pins fusa_spi/io0_o] \
  [get_bd_ports fusa_spi_mosi]
  connect_bd_net -net fusa_spi_ip2intc_irpt  [get_bd_pins fusa_spi/ip2intc_irpt] \
  [get_bd_pins irq_concat/In29]
  connect_bd_net -net fusa_spi_miso_1  [get_bd_ports fusa_spi_miso] \
  [get_bd_pins fusa_spi/io1_i]
  connect_bd_net -net fusa_spi_sck_o  [get_bd_pins fusa_spi/sck_o] \
  [get_bd_ports fusa_spi_sclk]
  connect_bd_net -net fusa_spi_ss_o  [get_bd_pins fusa_spi/ss_o] \
  [get_bd_ports fusa_spi_cs_n]
  connect_bd_net -net gmsl_gpio_ip2intc_irpt  [get_bd_pins gmsl_gpio/ip2intc_irpt] \
  [get_bd_pins irq_concat/In27]
  connect_bd_net -net gmsl_i2c_iic2intc_irpt  [get_bd_pins gmsl_i2c/iic2intc_irpt] \
  [get_bd_pins irq_concat/In26]
  connect_bd_net -net gp_usr_irq_0_usr_irq_func  [get_bd_pins gp_usr_irq_0/usr_irq_func] \
  [get_bd_pins qdma_0/usr_irq_in_fnc]
  connect_bd_net -net gp_usr_irq_0_usr_irq_valid  [get_bd_pins gp_usr_irq_0/usr_irq_valid] \
  [get_bd_pins qdma_0/usr_irq_in_vld]
  connect_bd_net -net gp_usr_irq_0_usr_irq_vec  [get_bd_pins gp_usr_irq_0/usr_irq_vec] \
  [get_bd_pins qdma_0/usr_irq_in_vec]
  connect_bd_net -net i2s0_fmt_irq_s2mm  [get_bd_pins i2s0_fmt/irq_s2mm] \
  [get_bd_pins irq_concat/In4]
  connect_bd_net -net i2s0_rx_irq  [get_bd_pins i2s0_rx/irq] \
  [get_bd_pins irq_concat/In5]
  connect_bd_net -net i2s0_rx_lrclk_out  [get_bd_pins i2s0_rx/lrclk_out] \
  [get_bd_ports a2b_sync]
  connect_bd_net -net i2s0_rx_sclk_out  [get_bd_pins i2s0_rx/sclk_out] \
  [get_bd_ports a2b_bclk]
  connect_bd_net -net imu_dr_1  [get_bd_ports imu_dr] \
  [get_bd_pins board_mgmt_gpio2_in/In0]
  connect_bd_net -net imu_spi_io0_o  [get_bd_pins imu_spi/io0_o] \
  [get_bd_ports imu_spi_mosi]
  connect_bd_net -net imu_spi_ip2intc_irpt  [get_bd_pins imu_spi/ip2intc_irpt] \
  [get_bd_pins irq_concat/In6]
  connect_bd_net -net imu_spi_miso_1  [get_bd_ports imu_spi_miso] \
  [get_bd_pins imu_spi/io1_i]
  connect_bd_net -net imu_spi_sck_o  [get_bd_pins imu_spi/sck_o] \
  [get_bd_ports imu_spi_sclk]
  connect_bd_net -net imu_spi_ss_o  [get_bd_pins imu_spi/ss_o] \
  [get_bd_ports imu_spi_cs_n]
  connect_bd_net -net imu_sync_slice_Dout  [get_bd_pins imu_sync_slice/Dout] \
  [get_bd_ports imu_sync]
  connect_bd_net -net irq_concat_dout  [get_bd_pins irq_concat/dout] \
  [get_bd_pins gp_usr_irq_0/irq]
  connect_bd_net -net irq_gap_tielow_dout  [get_bd_pins irq_gap_tielow/dout] \
  [get_bd_pins irq_concat/In18] \
  [get_bd_pins irq_concat/In19] \
  [get_bd_pins irq_concat/In20] \
  [get_bd_pins irq_concat/In21] \
  [get_bd_pins irq_concat/In22] \
  [get_bd_pins irq_concat/In23]
  connect_bd_net -net lpddrmc_0_cal_done  [get_bd_pins lpddrmc_0/cal_done] \
  [get_bd_pins board_mgmt_gpio2_in/In3]
  connect_bd_net -net lpddrmc_0_cal_error  [get_bd_pins lpddrmc_0/cal_error] \
  [get_bd_pins board_mgmt_gpio2_in/In4]
  connect_bd_net -net lpddrmc_0_pll_lock  [get_bd_pins lpddrmc_0/pll_lock] \
  [get_bd_pins board_mgmt_gpio2_in/In5]
  connect_bd_net -net pcie_perstn_1  [get_bd_ports pcie_perstn] \
  [get_bd_pins qdma_0/sys_rst_n] \
  [get_bd_pins qdma_0/soft_reset_n]
  connect_bd_net -net perif_clk_wiz_clk_out1  [get_bd_pins perif_clk_wiz/clk_out1] \
  [get_bd_pins proc_sys_reset_pclk/slowest_sync_clk] \
  [get_bd_pins dtbo_rom_ctrl/s_axi_aclk] \
  [get_bd_pins rs485/s_axi_aclk] \
  [get_bd_pins a2b_i2c/s_axi_aclk] \
  [get_bd_pins i2s0_rx/s_axi_ctrl_aclk] \
  [get_bd_pins i2s0_fmt/s_axi_lite_aclk] \
  [get_bd_pins canfd_0/s_axi_aclk] \
  [get_bd_pins canfd_1/s_axi_aclk] \
  [get_bd_pins axi_ethernet_0/s_axi_lite_clk] \
  [get_bd_pins axi_mcdma_0/s_axi_lite_aclk] \
  [get_bd_pins axi_ethernet_1/s_axi_lite_clk] \
  [get_bd_pins axi_mcdma_1/s_axi_lite_aclk] \
  [get_bd_pins pmod_gpio/s_axi_aclk] \
  [get_bd_pins imu_spi/s_axi_aclk] \
  [get_bd_pins imu_spi/ext_spi_clk] \
  [get_bd_pins fusa_spi/s_axi_aclk] \
  [get_bd_pins fusa_spi/ext_spi_clk] \
  [get_bd_pins board_mgmt_gpio/s_axi_aclk] \
  [get_bd_pins sysmon/s_axi_aclk] \
  [get_bd_pins pmc_bridge_0/S_AXI_clk] \
  [get_bd_pins xxv_ethernet_0/s_axi_aclk_0] \
  [get_bd_pins xxv_ethernet_0/dclk] \
  [get_bd_pins eth10g_dclk_psr/slowest_sync_clk] \
  [get_bd_pins axi_mcdma_10g/s_axi_lite_aclk] \
  [get_bd_pins eth10g_rx_admit/pclk] \
  [get_bd_pins eth_10g_gpio/s_axi_aclk] \
  [get_bd_pins xxv_ethernet_0/gt_drpclk_0] \
  [get_bd_pins qsfp_i2c/s_axi_aclk] \
  [get_bd_pins gmsl_i2c/s_axi_aclk] \
  [get_bd_pins fpga_i2c/s_axi_aclk] \
  [get_bd_pins gmsl_gpio/s_axi_aclk] \
  [get_bd_pins csi2_rx/lite_aclk] \
  [get_bd_pins v_frmbuf_wr_cc/s_axi_aclk] \
  [get_bd_pins v_frmbuf_wr2_cc/s_axi_aclk] \
  [get_bd_pins smc_lite/aclk] \
  [get_bd_pins smc_bar/aclk1]
  connect_bd_net -net perif_clk_wiz_clk_out2  [get_bd_pins perif_clk_wiz/clk_out2] \
  [get_bd_pins canfd_0/can_clk] \
  [get_bd_pins canfd_1/can_clk]
  connect_bd_net -net perif_clk_wiz_clk_out3  [get_bd_pins perif_clk_wiz/clk_out3] \
  [get_bd_pins canfd_0/can_clk_x2] \
  [get_bd_pins canfd_1/can_clk_x2]
  connect_bd_net -net perif_clk_wiz_clk_out4  [get_bd_pins perif_clk_wiz/clk_out4] \
  [get_bd_pins csi2_rx/dphy_clk_200M]
  connect_bd_net -net phy_resetn_slice_Dout  [get_bd_pins phy_resetn_slice/Dout] \
  [get_bd_ports phy_resetn]
  connect_bd_net -net proc_sys_reset_0_peripheral_aresetn  [get_bd_pins proc_sys_reset_0/peripheral_aresetn] \
  [get_bd_pins perif_clk_wiz/resetn] \
  [get_bd_pins aud_clk_wiz/resetn] \
  [get_bd_pins aud_rst/ext_reset_in] \
  [get_bd_pins i2s0_rx/m_axis_aud_aresetn] \
  [get_bd_pins i2s0_fmt/s_axis_s2mm_aresetn] \
  [get_bd_pins eth_clk_wiz/resetn] \
  [get_bd_pins axi_ethernet_0/axi_txc_arstn] \
  [get_bd_pins axi_ethernet_0/axi_txd_arstn] \
  [get_bd_pins axi_ethernet_0/axi_rxd_arstn] \
  [get_bd_pins axi_ethernet_0/axi_rxs_arstn] \
  [get_bd_pins eth_axi_ctrl_0/aresetn] \
  [get_bd_pins axi_ethernet_1/axi_txc_arstn] \
  [get_bd_pins axi_ethernet_1/axi_txd_arstn] \
  [get_bd_pins axi_ethernet_1/axi_rxd_arstn] \
  [get_bd_pins axi_ethernet_1/axi_rxs_arstn] \
  [get_bd_pins eth_axi_ctrl_1/aresetn] \
  [get_bd_pins eth10g_dclk_psr/ext_reset_in] \
  [get_bd_pins eth10g_core_psr/ext_reset_in] \
  [get_bd_pins eth10g_tx_fifo/s_axis_aresetn] \
  [get_bd_pins proc_sys_reset_vfb0/ext_reset_in] \
  [get_bd_pins proc_sys_reset_vfb1/ext_reset_in] \
  [get_bd_pins v_frmbuf_wr_cc/m_axi_aresetn] \
  [get_bd_pins v_frmbuf_wr2_cc/m_axi_aresetn] \
  [get_bd_pins smc_mm/aresetn] \
  [get_bd_pins gp_usr_irq_0/resetn]
  connect_bd_net -net proc_sys_reset_csi2_peripheral_aresetn  [get_bd_pins proc_sys_reset_csi2/peripheral_aresetn] \
  [get_bd_pins csi2_rx/video_aresetn] \
  [get_bd_pins csi2_video_resize/aresetn] \
  [get_bd_pins csi2_video_bcast/aresetn]
  connect_bd_net -net proc_sys_reset_pclk_peripheral_aresetn  [get_bd_pins proc_sys_reset_pclk/peripheral_aresetn] \
  [get_bd_pins dtbo_rom_ctrl/s_axi_aresetn] \
  [get_bd_pins rs485/s_axi_aresetn] \
  [get_bd_pins a2b_i2c/s_axi_aresetn] \
  [get_bd_pins i2s0_rx/s_axi_ctrl_aresetn] \
  [get_bd_pins i2s0_fmt/s_axi_lite_aresetn] \
  [get_bd_pins canfd_0/s_axi_aresetn] \
  [get_bd_pins canfd_1/s_axi_aresetn] \
  [get_bd_pins axi_ethernet_0/s_axi_lite_resetn] \
  [get_bd_pins axi_mcdma_0/axi_resetn] \
  [get_bd_pins axi_ethernet_1/s_axi_lite_resetn] \
  [get_bd_pins axi_mcdma_1/axi_resetn] \
  [get_bd_pins pmod_gpio/s_axi_aresetn] \
  [get_bd_pins imu_spi/s_axi_aresetn] \
  [get_bd_pins fusa_spi/s_axi_aresetn] \
  [get_bd_pins board_mgmt_gpio/s_axi_aresetn] \
  [get_bd_pins sysmon/s_axi_aresetn] \
  [get_bd_pins xxv_ethernet_0/s_axi_aresetn_0] \
  [get_bd_pins axi_mcdma_10g/axi_resetn] \
  [get_bd_pins eth_10g_gpio/s_axi_aresetn] \
  [get_bd_pins qsfp_i2c/s_axi_aresetn] \
  [get_bd_pins gmsl_i2c/s_axi_aresetn] \
  [get_bd_pins fpga_i2c/s_axi_aresetn] \
  [get_bd_pins gmsl_gpio/s_axi_aresetn] \
  [get_bd_pins csi2_rx/lite_aresetn] \
  [get_bd_pins v_frmbuf_wr_cc/s_axi_aresetn] \
  [get_bd_pins v_frmbuf_wr2_cc/s_axi_aresetn] \
  [get_bd_pins smc_lite/aresetn] \
  [get_bd_pins smc_bar/aresetn]
  connect_bd_net -net proc_sys_reset_vfb0_peripheral_aresetn  [get_bd_pins proc_sys_reset_vfb0/peripheral_aresetn] \
  [get_bd_pins v_frmbuf_wr/ap_rst_n]
  connect_bd_net -net proc_sys_reset_vfb1_peripheral_aresetn  [get_bd_pins proc_sys_reset_vfb1/peripheral_aresetn] \
  [get_bd_pins v_frmbuf_wr2/ap_rst_n]
  connect_bd_net -net qdma_0_axi_aclk  [get_bd_pins qdma_0/axi_aclk] \
  [get_bd_pins proc_sys_reset_0/slowest_sync_clk] \
  [get_bd_pins i2s0_rx/m_axis_aud_aclk] \
  [get_bd_pins i2s0_fmt/s_axis_s2mm_aclk] \
  [get_bd_pins axi_ethernet_0/axis_clk] \
  [get_bd_pins axi_mcdma_0/s_axi_aclk] \
  [get_bd_pins eth_axi_ctrl_0/aclk] \
  [get_bd_pins axi_ethernet_1/axis_clk] \
  [get_bd_pins axi_mcdma_1/s_axi_aclk] \
  [get_bd_pins eth_axi_ctrl_1/aclk] \
  [get_bd_pins axi_mcdma_10g/s_axi_aclk] \
  [get_bd_pins eth10g_tx_fifo/s_axis_aclk] \
  [get_bd_pins eth10g_rx_fifo/m_axis_aclk] \
  [get_bd_pins csi2_rx/video_aclk] \
  [get_bd_pins v_frmbuf_wr/ap_clk] \
  [get_bd_pins v_frmbuf_wr2/ap_clk] \
  [get_bd_pins proc_sys_reset_vfb0/slowest_sync_clk] \
  [get_bd_pins proc_sys_reset_vfb1/slowest_sync_clk] \
  [get_bd_pins csi2_video_resize/aclk] \
  [get_bd_pins csi2_video_bcast/aclk] \
  [get_bd_pins proc_sys_reset_csi2/slowest_sync_clk] \
  [get_bd_pins v_frmbuf_wr_cc/m_axi_aclk] \
  [get_bd_pins v_frmbuf_wr2_cc/m_axi_aclk] \
  [get_bd_pins lpddrmc_0/aclk0] \
  [get_bd_pins smc_bar/aclk] \
  [get_bd_pins smc_mm/aclk] \
  [get_bd_pins gp_usr_irq_0/clk]
  connect_bd_net -net qdma_0_axi_aresetn  [get_bd_pins qdma_0/axi_aresetn] \
  [get_bd_pins proc_sys_reset_0/ext_reset_in] \
  [get_bd_pins proc_sys_reset_pclk/ext_reset_in]
  connect_bd_net -net qdma_0_usr_irq_out_ack  [get_bd_pins qdma_0/usr_irq_out_ack] \
  [get_bd_pins gp_usr_irq_0/usr_irq_ack]
  connect_bd_net -net qdma_0_usr_irq_out_fail  [get_bd_pins qdma_0/usr_irq_out_fail] \
  [get_bd_pins gp_usr_irq_0/usr_irq_fail]
  connect_bd_net -net qsfp_i2c_alert_1  [get_bd_ports qsfp_i2c_alert] \
  [get_bd_pins board_mgmt_gpio2_in/In2]
  connect_bd_net -net qsfp_i2c_iic2intc_irpt  [get_bd_pins qsfp_i2c/iic2intc_irpt] \
  [get_bd_pins irq_concat/In30]
  connect_bd_net -net rs485_interrupt  [get_bd_pins rs485/interrupt] \
  [get_bd_pins irq_concat/In2]
  connect_bd_net -net rs485_rxd_1  [get_bd_ports rs485_rxd] \
  [get_bd_pins rs485/rx]
  connect_bd_net -net rs485_tx  [get_bd_pins rs485/tx] \
  [get_bd_ports rs485_txd]
  connect_bd_net -net rs485_txen  [get_bd_pins rs485/txen] \
  [get_bd_ports rs485_de] \
  [get_bd_ports rs485_re_n]
  connect_bd_net -net sysmon_ip2intc_irpt  [get_bd_pins sysmon/ip2intc_irpt] \
  [get_bd_pins irq_concat/In31]
  connect_bd_net -net util_ds_buf_IBUF_DS_ODIV2  [get_bd_pins util_ds_buf/IBUF_DS_ODIV2] \
  [get_bd_pins qdma_0/sys_clk]
  connect_bd_net -net util_ds_buf_IBUF_OUT  [get_bd_pins util_ds_buf/IBUF_OUT] \
  [get_bd_pins qdma_0/sys_clk_gt]
  connect_bd_net -net v_frmbuf_wr2_interrupt  [get_bd_pins v_frmbuf_wr2/interrupt] \
  [get_bd_pins irq_concat/In28]
  connect_bd_net -net v_frmbuf_wr_interrupt  [get_bd_pins v_frmbuf_wr/interrupt] \
  [get_bd_pins irq_concat/In25]
  connect_bd_net -net vfb0_reset_slice_Dout  [get_bd_pins vfb0_reset_slice/Dout] \
  [get_bd_pins proc_sys_reset_vfb0/aux_reset_in]
  connect_bd_net -net vfb1_reset_slice_Dout  [get_bd_pins vfb1_reset_slice/Dout] \
  [get_bd_pins proc_sys_reset_vfb1/aux_reset_in]
  connect_bd_net -net wake_tiehigh_dout  [get_bd_pins wake_tiehigh/dout] \
  [get_bd_ports pcie_waken]
  connect_bd_net -net xxv_ethernet_0_stat_rx_status_0  [get_bd_pins xxv_ethernet_0/stat_rx_status_0] \
  [get_bd_pins eth_10g_gpio/gpio_io_i]
  connect_bd_net -net xxv_ethernet_0_tx_clk_out_0  [get_bd_pins xxv_ethernet_0/tx_clk_out_0] \
  [get_bd_pins xxv_ethernet_0/rx_core_clk_0] \
  [get_bd_pins eth10g_core_psr/slowest_sync_clk] \
  [get_bd_pins eth10g_tx_fifo/m_axis_aclk] \
  [get_bd_pins eth10g_rx_fifo/s_axis_aclk] \
  [get_bd_pins eth10g_rx_admit/aclk]

  # Create address segments
  assign_bd_address -offset 0x441B0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs a2b_i2c/S_AXI/Reg] -force
  assign_bd_address -offset 0x44280000 -range 0x00040000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs axi_ethernet_0/s_axi/Reg0] -force
  assign_bd_address -offset 0x44300000 -range 0x00040000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs axi_ethernet_1/s_axi/Reg0] -force
  assign_bd_address -offset 0x442C0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs axi_mcdma_0/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44400000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs axi_mcdma_10g/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44340000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs axi_mcdma_1/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x441F8000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs board_mgmt_gpio/S_AXI/Reg] -force
  assign_bd_address -offset 0x44180000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs canfd_0/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44190000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs canfd_1/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x444C0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs csi2_rx/csirxss_s_axi/Reg] -force
  assign_bd_address -offset 0x40000000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs dtbo_rom_ctrl/S_AXI/Mem0] -force
  assign_bd_address -offset 0x44440000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs eth_10g_gpio/S_AXI/Reg] -force
  assign_bd_address -offset 0x441F0000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs fpga_i2c/S_AXI/Reg] -force
  assign_bd_address -offset 0x441E0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs fusa_spi/AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44208000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs gmsl_gpio/S_AXI/Reg] -force
  assign_bd_address -offset 0x44200000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs gmsl_i2c/S_AXI/Reg] -force
  assign_bd_address -offset 0x441C8000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs i2s0_fmt/s_axi_lite/reg0] -force
  assign_bd_address -offset 0x441C0000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs i2s0_rx/s_axi_ctrl/Reg] -force
  assign_bd_address -offset 0x441D0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs imu_spi/AXI_LITE/Reg] -force
  assign_bd_address -offset 0x000100000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs lpddrmc_0/LPDDRMC_S0_AXI/LPDDRMC_ADDRESS_BLOCK] -force
  assign_bd_address -offset 0x440A0000 -range 0x00020000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_GLOBAL/pmcl_global_0] -force
  assign_bd_address -offset 0x44090000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_OSPI/pmcl_ospi_0] -force
  assign_bd_address -offset 0x44220000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmod_gpio/S_AXI/Reg] -force
  assign_bd_address -offset 0x44210000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs qsfp_i2c/S_AXI/Reg] -force
  assign_bd_address -offset 0x441A0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs rs485/S_AXI/Reg] -force
  assign_bd_address -offset 0x40008000 -range 0x00008000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs sysmon/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x444E0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs v_frmbuf_wr2/s_axi_CTRL/Reg] -force
  assign_bd_address -offset 0x444D0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs v_frmbuf_wr/s_axi_CTRL/Reg] -force
  assign_bd_address -offset 0x443C0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs xxv_ethernet_0/s_axi_0/Reg] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces i2s0_fmt/m_axi_s2mm] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_0/Data_MM2S] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_0/Data_S2MM] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_0/Data_SG] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_1/Data_MM2S] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_1/Data_S2MM] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_1/Data_SG] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_10g/Data_MM2S] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_10g/Data_S2MM] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces axi_mcdma_10g/Data_SG] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces v_frmbuf_wr/Data_m_axi_mm_video] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force
  assign_bd_address -offset 0x00000000 -range 0x00010000000000000000 -target_address_space [get_bd_addr_spaces v_frmbuf_wr2/Data_m_axi_mm_video] [get_bd_addr_segs qdma_0/S_AXI_BRIDGE/BAR0] -force

  # Exclude Address Segments
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/CCU_APB/ccu_apb_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/CCU_RD_STREAM/ccu_rd_stream_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/CCU_WR_STREAM/ccu_wr_stream_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PLM_CONFIG/plm_config_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMC_AES/pmcl_aes_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_DMA/pmcl_dma_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_ECDSA_RSA/pmcl_ecdsa_rsa_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_EFUSE/pmcl_efuse_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_PUF/pmcl_puf_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_SHA3/pmcl_sha3_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_SLAVE_BOOT/pmcl_slave_boot_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_TAP/pmcl_tap_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/PMCL_TRNG/pmcl_trng_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/RV_IOMODULE/rv_iomodule_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/RV_RAM_DATA_ECC_CTRL/rv_ram_data_ecc_ctrl_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/RV_RAM_INSTR_ECC_CTRL/rv_ram_instr_ecc_ctrl_0]
  exclude_bd_addr_seg -target_address_space [get_bd_addr_spaces qdma_0/M_AXI_BRIDGE] [get_bd_addr_segs pmc_bridge_0/SLAVE_BOOT_STREAM/slave_boot_stream_0]


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


