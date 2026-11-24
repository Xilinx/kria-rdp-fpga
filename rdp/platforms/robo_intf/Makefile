# Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
# Portions of this file consist of AI-generated content.
# SPDX-License-Identifier: MIT

RM = rm -rf
CP = cp -rf
VIVADO = $(XILINX_VIVADO)/bin/vivado
JOBS ?= 8

IP = ip/axi_uartlite_rs485_v2_0

VIV_DESIGN = gp_carrier_robo_intf

VIV_PRJ_DIR = project
VIV_SCRIPTS_DIR = scripts
VIV_OUT_DIR = xsa_carrier_robo_intf

VIV_XSA = $(VIV_PRJ_DIR)/carrier/$(VIV_DESIGN).xsa
VIV_SRC = $(VIV_SCRIPTS_DIR)/main.tcl

VIV_TIMING_ERROR = "CRITICAL WARNING: \[Timing 38-282\] The design failed to meet the timing requirements"

.PHONY: help
help:
	@echo 'Usage:'
	@echo ''
	@echo '  make xsa [JOBS=N]'
	@echo '    Build the design; outputs in $(VIV_OUT_DIR)/'
	@echo ''
	@echo '  make ip'
	@echo '    Copy and patch the RS485 UART IP'
	@echo ''
	@echo '  make dtbo DTBO=<overlay.dtbo>'
	@echo '    Put an overlay into the DTBO ROM of the built image'
	@echo ''
	@echo '  make clean'
	@echo ''

.PHONY: all
all: xsa

# The patched copy is renamed axi_uartlite_rs485 so it does not shadow the stock axi_uartlite in the IP catalog.
ip: $(IP)
$(IP): $(XILINX_VIVADO)/data/ip/xilinx/axi_uartlite_v2_0
	$(CP) $(XILINX_VIVADO)/data/ip/xilinx/axi_uartlite_v2_0/ $(IP)
	patch -d $(IP) -p1 -i ../axi_uartlite_v2_0_rs485.patch
	sed -i -e '0,/<spirit:name>axi_uartlite<\/spirit:name>/s//<spirit:name>axi_uartlite_rs485<\/spirit:name>/' \
	       -e 's/axi_uartlite_v2_0_40/axi_uartlite_rs485_v2_0_40/g' \
	       -e 's|<xilinx:displayName>AXI Uartlite</xilinx:displayName>|<xilinx:displayName>AXI UART Lite RS485</xilinx:displayName>|' \
	       -e 's|<spirit:description>Generic UART (Universal Asynchronous Receiver/Transmitter) for AXI Interface</spirit:description>|<spirit:description>UART for AXI with an RS485 transmit enable (txen)</spirit:description>|' \
	       -e 's|<spirit:modelName>axi_uartlite</spirit:modelName>|<spirit:modelName>axi_uartlite_rs485</spirit:modelName>|' \
	       $(IP)/component.xml
	sed -i -e 's/axi_uartlite_v2_0_40/axi_uartlite_rs485_v2_0_40/g' \
	       -e 's/^entity axi_uartlite is$$/entity axi_uartlite_rs485 is/' \
	       -e 's/^end entity axi_uartlite;$$/end entity axi_uartlite_rs485;/' \
	       -e 's/^architecture RTL of axi_uartlite is$$/architecture RTL of axi_uartlite_rs485 is/' \
	       $(IP)/hdl/axi_uartlite_v2_0_rfs.vhd
	sed -i -e 's/-name "AXI UARTLite"/-name "AXI UART Lite RS485"/' $(IP)/xgui/axi_uartlite_v2_0.tcl
	@grep -q '<spirit:name>axi_uartlite_rs485</spirit:name>' $(IP)/component.xml || { echo "ERROR: VLNV rename failed"; exit 1; }
	@grep -q '<xilinx:displayName>AXI UART Lite RS485</xilinx:displayName>' $(IP)/component.xml || { echo "ERROR: display name rename failed"; exit 1; }
	@grep -q '^entity axi_uartlite_rs485 is$$' $(IP)/hdl/axi_uartlite_v2_0_rfs.vhd || { echo "ERROR: top entity rename failed"; exit 1; }

xsa: $(IP) $(VIV_XSA)
# Unlike the template, the build also fails when Vivado did not run: no vivado.log or no .xsa.
$(VIV_XSA): $(VIV_SRC)
	@rm -f vivado.log $(VIV_XSA)
	$(VIVADO) -mode batch -notrace -source $(VIV_SRC) -tclargs -jobs $(JOBS)
	@test -f vivado.log && ! grep $(VIV_TIMING_ERROR) vivado.log
	@test -f $(VIV_XSA)

# Overlay into the DTBO ROM of the image make xsa built, without a rebuild.
DTBO_OUT ?= xsa_carrier_robo_intf/gp_carrier_robo_intf_dtbo
.PHONY: dtbo
dtbo:
	@test -n "$(DTBO)" || { echo "ERROR: usage: make dtbo DTBO=<overlay.dtbo> [DTBO_OUT=<out-prefix>]"; exit 1; }
	@test -n "$(XILINX_VIVADO)" || { echo "ERROR: XILINX_VIVADO is not set"; exit 1; }
	@command -v python3 >/dev/null || { echo "ERROR: python3 not found on PATH"; exit 1; }
	bash scripts/dtbo/dtbo_update_pdi.sh $(DTBO) xsa_carrier_robo_intf $(DTBO_OUT)

.PHONY: clean
clean:
	$(RM) $(VIV_PRJ_DIR) $(VIV_OUT_DIR) vivado* .Xil *dynamic* *.log *.xpe $(IP)
