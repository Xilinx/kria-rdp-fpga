# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# eSPI alert pin.
set_property -dict {PACKAGE_PIN A10 IOSTANDARD LVCMOS12} [get_ports espi_alert_b]

# The alert output is held deasserted, so it is not a timed path.
set_false_path -to [get_ports espi_alert_b]
