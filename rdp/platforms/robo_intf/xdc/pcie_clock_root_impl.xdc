# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# PCIe clock roots.

# Keep both roots at X2Y1. Another root fails timing on the PHY clock.
set_property USER_CLOCK_ROOT X2Y1 [get_nets {gp_carrier_robo_intf_i/qdma_0/inst/pcie4ce_ip_i/inst/gp_carrier_robo_intf_qdma_0_0_pcie4ce_ip_gt_top_i/diablo_gt.diablo_gt_phy_wrapper/phy_clk_i/CLK_CORECLK}]
set_property USER_CLOCK_ROOT X2Y1 [get_nets {gp_carrier_robo_intf_i/qdma_0/inst/pcie4ce_ip_i/inst/gp_carrier_robo_intf_qdma_0_0_pcie4ce_ip_gt_top_i/diablo_gt.diablo_gt_phy_wrapper/phy_clk_i/pclk2}]
