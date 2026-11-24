# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# IMU SPI, data-ready, and sync pins.
set_property -dict {PACKAGE_PIN G21 IOSTANDARD LVCMOS33} [get_ports imu_spi_sclk]
set_property -dict {PACKAGE_PIN G22 IOSTANDARD LVCMOS33} [get_ports imu_spi_mosi]
set_property -dict {PACKAGE_PIN E21 IOSTANDARD LVCMOS33} [get_ports imu_spi_miso]
set_property -dict {PACKAGE_PIN F21 IOSTANDARD LVCMOS33} [get_ports {imu_spi_cs_n[0]}]

# The SPI pins are not timed against the design clocks.
set_false_path -to   [get_ports {imu_spi_sclk imu_spi_mosi imu_spi_cs_n[*]}]
set_false_path -from [get_ports imu_spi_miso]
set_property -dict {PACKAGE_PIN E12 IOSTANDARD LVCMOS12} [get_ports imu_dr]
set_property -dict {PACKAGE_PIN D15 IOSTANDARD LVCMOS12} [get_ports {imu_sync[0]}]
