# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Functional-safety SPI pins.
set_property -dict {PACKAGE_PIN A19 IOSTANDARD LVCMOS12} [get_ports fusa_spi_sclk]
set_property -dict {PACKAGE_PIN A18 IOSTANDARD LVCMOS12} [get_ports fusa_spi_mosi]
set_property -dict {PACKAGE_PIN A17 IOSTANDARD LVCMOS12} [get_ports {fusa_spi_cs_n[0]}]
set_property -dict {PACKAGE_PIN B15 IOSTANDARD LVCMOS12} [get_ports fusa_spi_miso]

# The SPI pins are not timed against the design clocks.
set_false_path -to   [get_ports {fusa_spi_sclk fusa_spi_mosi fusa_spi_cs_n[*]}]
set_false_path -from [get_ports fusa_spi_miso]
