# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Compress the bitstream.
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
# USERCODE: bit 31 clear, image id 17 in bits 30:24, release id 0x010000 in bits 23:0.
set_property BITSTREAM.CONFIG.USERID 0x11010000 [current_design]
