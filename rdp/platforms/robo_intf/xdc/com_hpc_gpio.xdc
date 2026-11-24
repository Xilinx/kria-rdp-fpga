# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# COM-HPC GPIO pins.
set_property -dict {PACKAGE_PIN F23 IOSTANDARD LVCMOS33} [get_ports {com_hpc_gpio_tri_io[0]}]
set_property -dict {PACKAGE_PIN F24 IOSTANDARD LVCMOS33} [get_ports {com_hpc_gpio_tri_io[1]}]
set_property -dict {PACKAGE_PIN D22 IOSTANDARD LVCMOS33} [get_ports {com_hpc_gpio_tri_io[2]}]
set_property -dict {PACKAGE_PIN D23 IOSTANDARD LVCMOS33} [get_ports {com_hpc_gpio_tri_io[3]}]

# These pins are asynchronous to the design clocks.
set_false_path -to   [get_ports {com_hpc_gpio_tri_io[*]}]
set_false_path -from [get_ports {com_hpc_gpio_tri_io[*]}]
