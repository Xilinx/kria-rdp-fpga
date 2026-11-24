# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Audio-bus I2C pins.
set_property -dict {PACKAGE_PIN G20 IOSTANDARD LVCMOS33 DRIVE 8 SLEW SLOW} [get_ports a2b_i2c_scl_io]
set_property -dict {PACKAGE_PIN F20 IOSTANDARD LVCMOS33 DRIVE 8 SLEW SLOW} [get_ports a2b_i2c_sda_io]

# These pins are asynchronous to the design clocks.
set_false_path -to   [get_ports {a2b_i2c_scl_io a2b_i2c_sda_io}]
set_false_path -from [get_ports {a2b_i2c_scl_io a2b_i2c_sda_io}]
