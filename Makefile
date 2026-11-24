# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT
#
# Builds the robo_intf platform. See rdp/platforms/robo_intf/Makefile.

.PHONY: xsa ip clean help dtbo
xsa ip clean help:
	$(MAKE) -C rdp/platforms/robo_intf $@

# DTBO and DTBO_OUT are relative to this directory; the platform Makefile runs in rdp/platforms/robo_intf.
dtbo:
	$(MAKE) -C rdp/platforms/robo_intf dtbo DTBO=$(abspath $(DTBO)) $(if $(DTBO_OUT),DTBO_OUT=$(abspath $(DTBO_OUT)))
