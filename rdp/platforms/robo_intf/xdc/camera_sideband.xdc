# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Camera I2C and GPIO pins.
set_property -dict {PACKAGE_PIN A13 IOSTANDARD LVCMOS12} [get_ports gmsl_i2c_scl_io]
set_property -dict {PACKAGE_PIN A12 IOSTANDARD LVCMOS12} [get_ports gmsl_i2c_sda_io]

# These pins are asynchronous to the design clocks.
set_false_path -to   [get_ports {gmsl_i2c_scl_io gmsl_i2c_sda_io}]
set_false_path -from [get_ports {gmsl_i2c_scl_io gmsl_i2c_sda_io}]
set_property -dict {PACKAGE_PIN D5 IOSTANDARD LVCMOS12} [get_ports fpga_i2c_scl_io]
set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS12} [get_ports fpga_i2c_sda_io]
set_false_path -to   [get_ports {fpga_i2c_scl_io fpga_i2c_sda_io}]
set_false_path -from [get_ports {fpga_i2c_scl_io fpga_i2c_sda_io}]
set_property -dict {PACKAGE_PIN H6 IOSTANDARD LVCMOS12} [get_ports {gmsl_gpio_tri_io[0]}]
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS12} [get_ports {gmsl_gpio_tri_io[1]}]
set_property -dict {PACKAGE_PIN K6 IOSTANDARD LVCMOS12} [get_ports {gmsl_gpio_tri_io[2]}]
set_property -dict {PACKAGE_PIN B9 IOSTANDARD LVCMOS12} [get_ports {gmsl_gpio_tri_io[3]}]
set_property -dict {PACKAGE_PIN J6 IOSTANDARD LVCMOS12} [get_ports {gmsl_gpio_tri_io[4]}]
set_false_path -to   [get_ports {gmsl_gpio_tri_io[*]}]
set_false_path -from [get_ports {gmsl_gpio_tri_io[*]}]
