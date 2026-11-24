# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# 10G transmit and receive user clocks.

# Transmit and receive come from different sources. Do not time paths between them.
set_clock_groups -asynchronous \
    -group [get_clocks {*tx_clk_out_0*}] \
    -group [get_clocks {rx_clk_out_0*}]
