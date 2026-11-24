# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Board clock pin and period.

# This pin is also the configuration clock input. It is a user pin only when that function is disabled.
set_property -dict {PACKAGE_PIN AE19 IOSTANDARD LVCMOS18} [get_ports emcclk]

# 6.667 ns is 150 MHz. Keep it equal to the clock frequency in the block design.
create_clock -name emcclk -period 6.667 [get_ports emcclk]
