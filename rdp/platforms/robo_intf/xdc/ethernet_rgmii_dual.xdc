# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Two RGMII ports, the shared management bus, and the PHY reset.

# The receive standard needs a bank reference, and this bank has no reference pin.
set_property INTERNAL_VREF 0.9 [get_iobanks 65]
set_property -dict {PACKAGE_PIN AF20 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_0_td[0]}]
set_property -dict {PACKAGE_PIN AG20 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_0_td[1]}]
set_property -dict {PACKAGE_PIN AH21 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_0_td[2]}]
set_property -dict {PACKAGE_PIN AJ21 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_0_td[3]}]
set_property -dict {PACKAGE_PIN AK21 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports rgmii_0_tx_ctl]
set_property -dict {PACKAGE_PIN AK20 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports rgmii_0_txc]

# Do not add a clock on the receive-clock pins: the MAC already creates it.
set_property -dict {PACKAGE_PIN AD16 IOSTANDARD SSTL18_I} [get_ports rgmii_0_rxc]

# Receive input delays are applied by scripts/impl_pre_constraints.tcl, not here.
set_property -dict {PACKAGE_PIN AE17 IOSTANDARD SSTL18_I} [get_ports {rgmii_0_rd[0]}]
set_property -dict {PACKAGE_PIN AE18 IOSTANDARD SSTL18_I} [get_ports {rgmii_0_rd[1]}]
set_property -dict {PACKAGE_PIN AG22 IOSTANDARD SSTL18_I} [get_ports {rgmii_0_rd[2]}]
set_property -dict {PACKAGE_PIN AF15 IOSTANDARD SSTL18_I} [get_ports {rgmii_0_rd[3]}]
set_property -dict {PACKAGE_PIN AD17 IOSTANDARD SSTL18_I} [get_ports rgmii_0_rx_ctl]
set_property -dict {PACKAGE_PIN AF17 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_1_td[0]}]
set_property -dict {PACKAGE_PIN AF18 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_1_td[1]}]
set_property -dict {PACKAGE_PIN AH17 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_1_td[2]}]
set_property -dict {PACKAGE_PIN AH18 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports {rgmii_1_td[3]}]
set_property -dict {PACKAGE_PIN AJ19 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports rgmii_1_tx_ctl]
set_property -dict {PACKAGE_PIN AK19 IOSTANDARD LVCMOS18 SLEW FAST} [get_ports rgmii_1_txc]
set_property -dict {PACKAGE_PIN AJ17 IOSTANDARD SSTL18_I} [get_ports rgmii_1_rxc]
set_property -dict {PACKAGE_PIN AH19 IOSTANDARD SSTL18_I} [get_ports {rgmii_1_rd[0]}]
set_property -dict {PACKAGE_PIN AJ20 IOSTANDARD SSTL18_I} [get_ports {rgmii_1_rd[1]}]
set_property -dict {PACKAGE_PIN AG18 IOSTANDARD SSTL18_I} [get_ports {rgmii_1_rd[2]}]
set_property -dict {PACKAGE_PIN AG19 IOSTANDARD SSTL18_I} [get_ports {rgmii_1_rd[3]}]
set_property -dict {PACKAGE_PIN AK18 IOSTANDARD SSTL18_I} [get_ports rgmii_1_rx_ctl]

# The pattern matches either management-data port name. Do not replace it with a conditional.
set_property -dict {PACKAGE_PIN AD13 IOSTANDARD LVCMOS18 PULLUP TRUE} [get_ports mdio_0_*io]
set_property -dict {PACKAGE_PIN AE15 IOSTANDARD LVCMOS18}             [get_ports mdio_0_mdc]

# One reset serves both PHYs and stays asserted until software releases it.
set_property -dict {PACKAGE_PIN AD12 IOSTANDARD LVCMOS18} [get_ports {phy_resetn[0]}]
