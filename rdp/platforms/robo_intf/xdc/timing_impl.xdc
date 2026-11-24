# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Timing constraints for this design's own paths. Read after the IP constraints, implementation only.

# RGMII receive input delays. Without -add_delay the first line replaces the Ethernet IP's delays.
# The values assume the PHY's receive internal delay is 1600 ps; at the PHY default of 2000 ps
# this design misses hold, so software must set 1600 ps.
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_0_rxc]] -max 3.200 [get_ports {rgmii_0_rd[*] rgmii_0_rx_ctl}]
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_0_rxc]] -min 1.600 [get_ports {rgmii_0_rd[*] rgmii_0_rx_ctl}]
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_0_rxc]] -max 3.200 [get_ports {rgmii_0_rd[*] rgmii_0_rx_ctl}] -clock_fall -add_delay
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_0_rxc]] -min 1.600 [get_ports {rgmii_0_rd[*] rgmii_0_rx_ctl}] -clock_fall -add_delay
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_1_rxc]] -max 3.200 [get_ports {rgmii_1_rd[*] rgmii_1_rx_ctl}]
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_1_rxc]] -min 1.600 [get_ports {rgmii_1_rd[*] rgmii_1_rx_ctl}]
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_1_rxc]] -max 3.200 [get_ports {rgmii_1_rd[*] rgmii_1_rx_ctl}] -clock_fall -add_delay
set_input_delay -clock [get_clocks -of_objects [get_ports rgmii_1_rxc]] -min 1.600 [get_ports {rgmii_1_rd[*] rgmii_1_rx_ctl}] -clock_fall -add_delay

# RGMII receive capture registers: no input delay line.
set_property IOBDELAY NONE [get_cells -hier -filter {REF_NAME =~ IDDRE1* && NAME =~ *rgmii_interface/*}]

# RGMII transmit: setup is not timed, hold is. Re-check the transmit skew with report_datasheet
# after changing the RGMII pins or delays.
set_false_path -setup -to [get_ports {rgmii_0_td[*] rgmii_0_tx_ctl}]
set_false_path -setup -to [get_ports {rgmii_1_td[*] rgmii_1_tx_ctl}]

# Clocks of the four MMCMs fed by the board clock are mutually asynchronous: each ordered pair of
# clocks from two of them is bounded at the faster period. Do not use set_clock_groups here; it
# would override the IPs' own crossing constraints. These lines name the clock wizard cells and
# carry their periods: after renaming a clock wizard or changing an output frequency, update them.
set aud_clk0 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/aud_clk_wiz/inst/mmcme4_adv_inst/CLKOUT0]]
set dphy_clk0 [get_clocks -of_objects [get_pins -hier -filter {NAME =~ gp_carrier_robo_intf_i/csi2_rx/*clock_module_rx_i/inst/mmcme4_adv_inst/CLKOUT0}]]
set eth_clk0 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/eth_clk_wiz/inst/mmcme4_adv_inst/CLKOUT0]]
set eth_clk1 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/eth_clk_wiz/inst/mmcme4_adv_inst/CLKOUT1]]
set perif_clk0 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/perif_clk_wiz/inst/mmcme4_adv_inst/CLKOUT0]]
set perif_clk1 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/perif_clk_wiz/inst/mmcme4_adv_inst/CLKOUT1]]
set perif_clk2 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/perif_clk_wiz/inst/mmcme4_adv_inst/CLKOUT2]]
set perif_clk3 [get_clocks -of_objects [get_pins gp_carrier_robo_intf_i/perif_clk_wiz/inst/mmcme4_adv_inst/CLKOUT3]]
set_max_delay -datapath_only -from $aud_clk0 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $aud_clk0 -to $eth_clk0 8.0
set_max_delay -datapath_only -from $aud_clk0 -to $eth_clk1 8.0
set_max_delay -datapath_only -from $aud_clk0 -to $perif_clk0 10.0
set_max_delay -datapath_only -from $aud_clk0 -to $perif_clk1 25.001
set_max_delay -datapath_only -from $aud_clk0 -to $perif_clk2 12.501
set_max_delay -datapath_only -from $aud_clk0 -to $perif_clk3 5.0
set_max_delay -datapath_only -from $dphy_clk0 -to $aud_clk0 3.2
set_max_delay -datapath_only -from $dphy_clk0 -to $eth_clk0 3.2
set_max_delay -datapath_only -from $dphy_clk0 -to $eth_clk1 3.2
set_max_delay -datapath_only -from $dphy_clk0 -to $perif_clk0 3.2
set_max_delay -datapath_only -from $dphy_clk0 -to $perif_clk1 3.2
set_max_delay -datapath_only -from $dphy_clk0 -to $perif_clk2 3.2
set_max_delay -datapath_only -from $dphy_clk0 -to $perif_clk3 3.2
set_max_delay -datapath_only -from $eth_clk0 -to $aud_clk0 8.0
set_max_delay -datapath_only -from $eth_clk1 -to $aud_clk0 8.0
set_max_delay -datapath_only -from $eth_clk0 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $eth_clk1 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $eth_clk0 -to $perif_clk0 8.0
set_max_delay -datapath_only -from $eth_clk0 -to $perif_clk1 8.0
set_max_delay -datapath_only -from $eth_clk0 -to $perif_clk2 8.0
set_max_delay -datapath_only -from $eth_clk0 -to $perif_clk3 5.0
set_max_delay -datapath_only -from $eth_clk1 -to $perif_clk0 8.0
set_max_delay -datapath_only -from $eth_clk1 -to $perif_clk1 8.0
set_max_delay -datapath_only -from $eth_clk1 -to $perif_clk2 8.0
set_max_delay -datapath_only -from $eth_clk1 -to $perif_clk3 5.0
set_max_delay -datapath_only -from $perif_clk0 -to $aud_clk0 10.0
set_max_delay -datapath_only -from $perif_clk1 -to $aud_clk0 25.001
set_max_delay -datapath_only -from $perif_clk2 -to $aud_clk0 12.501
set_max_delay -datapath_only -from $perif_clk3 -to $aud_clk0 5.0
set_max_delay -datapath_only -from $perif_clk0 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $perif_clk1 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $perif_clk2 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $perif_clk3 -to $dphy_clk0 3.2
set_max_delay -datapath_only -from $perif_clk0 -to $eth_clk0 8.0
set_max_delay -datapath_only -from $perif_clk0 -to $eth_clk1 8.0
set_max_delay -datapath_only -from $perif_clk1 -to $eth_clk0 8.0
set_max_delay -datapath_only -from $perif_clk1 -to $eth_clk1 8.0
set_max_delay -datapath_only -from $perif_clk2 -to $eth_clk0 8.0
set_max_delay -datapath_only -from $perif_clk2 -to $eth_clk1 8.0
set_max_delay -datapath_only -from $perif_clk3 -to $eth_clk0 5.0
set_max_delay -datapath_only -from $perif_clk3 -to $eth_clk1 5.0

# Interrupt synchronizer in gp_usr_irq: the inputs into the first stage are a false path, and the
# hop between the two stages is bounded so each pair stays close.
set_property ASYNC_REG TRUE [get_cells -hier -filter {NAME =~ *gp_usr_irq*irq_sync0* || NAME =~ *gp_usr_irq*irq_sync1*}]
set_max_delay 0.700 -from [get_cells -hier -filter {NAME =~ *gp_usr_irq*irq_sync0*}] -to [get_cells -hier -filter {NAME =~ *gp_usr_irq*irq_sync1*}]
set_false_path -to [get_pins -of_objects [get_cells -hier -filter {NAME =~ *gp_usr_irq*irq_sync0* && IS_SEQUENTIAL}] -filter {REF_PIN_NAME == D}]
