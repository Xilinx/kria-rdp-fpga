# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# QSFP management pins.
set_property -dict {PACKAGE_PIN E8 IOSTANDARD LVCMOS12} [get_ports qsfp_i2c_scl_io]
set_property -dict {PACKAGE_PIN D8 IOSTANDARD LVCMOS12} [get_ports qsfp_i2c_sda_io]
set_property -dict {PACKAGE_PIN D9 IOSTANDARD LVCMOS12} [get_ports qsfp_i2c_alert]

# These pins are asynchronous to the design clocks.
set_false_path -to   [get_ports {qsfp_i2c_scl_io qsfp_i2c_sda_io}]
set_false_path -from [get_ports {qsfp_i2c_scl_io qsfp_i2c_sda_io qsfp_i2c_alert}]
