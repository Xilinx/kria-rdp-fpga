# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Board clock routing to its buffers.

# The board clock reaches its buffers over general routing: the dedicated buffers in its bank are taken by the RGMII receive clocks.
# Do not copy this to a receive clock.
set_property CLOCK_DEDICATED_ROUTE FALSE \
    [get_nets -of [get_pins -hier -filter {NAME =~ *emcclk_bufg*BUFG_U/I}]]
