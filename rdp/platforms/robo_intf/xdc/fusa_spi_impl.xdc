# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Functional-safety SPI register placement.

# Keep these registers out of the I/O block. The IP's packing request does not place on this bank.
set_property IOB FALSE [get_cells -hierarchical -filter {NAME =~ *fusa_spi/U0/*IO0_I_REG*}]
set_property IOB FALSE [get_cells -hierarchical -filter {NAME =~ *fusa_spi/U0/*IO1_I_REG*}]
set_property IOB FALSE [get_cells -hierarchical -filter {NAME =~ *fusa_spi/U0/*SCK_O_NE_4_FDRE_INST*}]
