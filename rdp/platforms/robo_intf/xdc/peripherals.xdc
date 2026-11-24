# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# RS485 and CAN pins.
set_property -dict {PACKAGE_PIN B20 IOSTANDARD LVCMOS33} [get_ports rs485_txd]
set_property -dict {PACKAGE_PIN B19 IOSTANDARD LVCMOS33} [get_ports rs485_rxd]
set_property -dict {PACKAGE_PIN A22 IOSTANDARD LVCMOS33} [get_ports rs485_de]
set_property -dict {PACKAGE_PIN A21 IOSTANDARD LVCMOS33} [get_ports rs485_re_n]

# Keep the RS485 outputs slow. They drive a short trace into a transceiver.
set_property -dict {SLEW SLOW DRIVE 4} [get_ports {rs485_txd rs485_de rs485_re_n}]

# The RS485 link is timed inside the transceiver, not on these pins.
set_false_path -to [get_ports {rs485_txd rs485_de rs485_re_n}]
set_false_path -from [get_ports rs485_rxd]
set_property -dict {PACKAGE_PIN A24 IOSTANDARD LVCMOS33} [get_ports CAN_INTERFACE_0_tx]
set_property -dict {PACKAGE_PIN A23 IOSTANDARD LVCMOS33} [get_ports CAN_INTERFACE_0_rx]
set_property -dict {PACKAGE_PIN C22 IOSTANDARD LVCMOS33} [get_ports CAN_INTERFACE_1_tx]
set_property -dict {PACKAGE_PIN B25 IOSTANDARD LVCMOS33} [get_ports CAN_INTERFACE_1_rx]
set_property -dict {PACKAGE_PIN C20 IOSTANDARD LVCMOS33} [get_ports {can0_stby[0]}]
set_property -dict {PACKAGE_PIN B21 IOSTANDARD LVCMOS33} [get_ports {can0_silent[0]}]
set_property -dict {PACKAGE_PIN D21 IOSTANDARD LVCMOS33} [get_ports {can1_stby[0]}]
set_property -dict {PACKAGE_PIN B24 IOSTANDARD LVCMOS33} [get_ports {can1_silent[0]}]

# The standby and silent pins are static controls.
set_false_path -to [get_ports {can0_stby[0] can0_silent[0] can1_stby[0] can1_silent[0]}]
