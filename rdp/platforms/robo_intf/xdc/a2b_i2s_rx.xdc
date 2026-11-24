# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Audio-bus receive pins.
set_property -dict {PACKAGE_PIN G19 IOSTANDARD LVCMOS33 DRIVE 8 SLEW SLOW} [get_ports a2b_bclk]
set_property -dict {PACKAGE_PIN G18 IOSTANDARD LVCMOS33 DRIVE 8 SLEW SLOW} [get_ports a2b_sync]
set_property -dict {PACKAGE_PIN F19 IOSTANDARD LVCMOS33} [get_ports a2b_dtx0]
set_property -dict {PACKAGE_PIN F18 IOSTANDARD LVCMOS33} [get_ports a2b_dtx1]

# The device drives the bit clock and frame sync. These pins are not timed here.
set_false_path -to   [get_ports {a2b_bclk a2b_sync}]
set_false_path -from [get_ports {a2b_dtx0 a2b_dtx1}]
