# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# PCIe reference clock, reset, wake, and clock-request pins.
set_property PACKAGE_PIN AC9 [get_ports {pcie_refclk_clk_p[0]}]
set_property PACKAGE_PIN AD9 [get_ports {pcie_refclk_clk_n[0]}]
create_clock -name pcie_refclk -period 10.000 [get_ports {pcie_refclk_clk_p[0]}]

# This bank is 1.2 V. Do not add pin constraints for the serial lanes: the IP places them.
set_property -dict {PACKAGE_PIN A15 IOSTANDARD LVCMOS12} [get_ports pcie_perstn]

# Reset, wake, and clock request are not timed paths.
set_false_path -from [get_ports pcie_perstn]
set_property -dict {PACKAGE_PIN A14 IOSTANDARD LVCMOS12} [get_ports pcie_waken]
set_false_path -to [get_ports pcie_waken]
set_property -dict {PACKAGE_PIN AK15 IOSTANDARD LVCMOS18} [get_ports pcie_clkreq_n]
set_false_path -to [get_ports pcie_clkreq_n]
