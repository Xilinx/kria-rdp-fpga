# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# MIPI receive pins.
set_property PACKAGE_PIN B12 [get_ports dphy_rxa_clk_p]
set_property PACKAGE_PIN B11 [get_ports dphy_rxa_clk_n]
set_property PACKAGE_PIN F10 [get_ports {dphy_rxa_data_p[0]}]
set_property PACKAGE_PIN E10 [get_ports {dphy_rxa_data_n[0]}]
set_property PACKAGE_PIN F9  [get_ports {dphy_rxa_data_p[1]}]
set_property PACKAGE_PIN F8  [get_ports {dphy_rxa_data_n[1]}]
set_property PACKAGE_PIN E6  [get_ports {dphy_rxa_data_p[2]}]
set_property PACKAGE_PIN D6  [get_ports {dphy_rxa_data_n[2]}]
set_property PACKAGE_PIN C14 [get_ports {dphy_rxa_data_p[3]}]
set_property PACKAGE_PIN B14 [get_ports {dphy_rxa_data_n[3]}]
set_property IOSTANDARD MIPI_DPHY   [get_ports {dphy_rxa_clk_p dphy_rxa_clk_n}]
set_property IOSTANDARD MIPI_DPHY   [get_ports {dphy_rxa_data_p[*] dphy_rxa_data_n[*]}]

# The lanes need the on-device 100 ohm termination.
set_property DIFF_TERM_ADV TERM_100 [get_ports {dphy_rxa_clk_p dphy_rxa_clk_n}]
set_property DIFF_TERM_ADV TERM_100 [get_ports {dphy_rxa_data_p[*] dphy_rxa_data_n[*]}]
