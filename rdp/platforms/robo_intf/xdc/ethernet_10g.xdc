# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# 10G reference-clock pins.

# Do not add a clock or an I/O standard: the transceiver IP constrains this pin.
set_property PACKAGE_PIN AA7 [get_ports eth_10g_refclk_clk_p]
set_property PACKAGE_PIN AA6 [get_ports eth_10g_refclk_clk_n]
