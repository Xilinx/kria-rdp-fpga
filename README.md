<!--
Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
Portions of this file consist of AI-generated content.
SPDX-License-Identifier: MIT
-->
# kria-rdp-fpga

The FPGA design for the carrier card of the AMD Kria AI Robotics Dev Platform, in its `robo_intf` configuration: a Spartan UltraScale+ `xcsu200p` (`SBVF-900`) that connects the carrier's interfaces to the host over PCIe Gen4 x4. It is the platform's default image, the one installed on the card at production. It is built from source with Vivado 2026.1 and the default implementation strategy.

## Requirements

- Vivado 2026.1 (SW Build 6511674).
- `XILINX_VIVADO` set to the Vivado install directory (`source <Vivado install>/settings64.sh` does this).
- Linux with `make`, `patch`, and `sed`. `make dtbo` also needs `python3`; it uses `updatemem` and `bootgen` from the Vivado install.
- About 40 GB of memory at the default 8 parallel jobs.

## Build

```
git clone https://github.com/Xilinx/kria-rdp-fpga.git
cd kria-rdp-fpga
make xsa
```

| command | produces |
|---|---|
| `make xsa [JOBS=N]` | the full build; it fails if the design does not meet timing. In `rdp/platforms/robo_intf/xsa_carrier_robo_intf/`: `gp_carrier_robo_intf.xsa` (hardware platform, with the PDI), `gp_carrier_robo_intf_wrapper.pdi` (programming image), and `gp_carrier_robo_intf_wrapper.mmi`, `.rcdo`, `.bif`, and `plm.elf` (used by `make dtbo`), plus the timing, utilization, and datasheet reports. The Vivado project is in `rdp/platforms/robo_intf/project/` |
| `make ip` | the RS485 UART IP: the Vivado UART IP with `ip/axi_uartlite_v2_0_rs485.patch` applied; `make xsa` runs it first |
| `make dtbo DTBO=<overlay.dtbo>` | after `make xsa`: `xsa_carrier_robo_intf/gp_carrier_robo_intf_dtbo.pdi`, the same image with the overlay in the device-tree ROM, and `gp_carrier_robo_intf_dtbo.dtbo.md5`, which records the overlay it holds |
| `make clean` | removes the project, the outputs, and the generated IP |

## Address maps

### BAR1 register map

Offset is from the BAR1 base, AXI address 0x4000_0000.

| Offset | AXI address | Size | Cell | Segment |
|---|---|---|---|---|
| `0x00000000` | `0x0040000000` | 32K | `dtbo_rom_ctrl` | `Mem0` |
| `0x00008000` | `0x0040008000` | 32K | `sysmon` | `Reg` |
| `0x04090000` | `0x0044090000` | 64K | `pmc_bridge_0` | `pmcl_ospi_0` |
| `0x040A0000` | `0x00440A0000` | 128K | `pmc_bridge_0` | `pmcl_global_0` |
| `0x04180000` | `0x0044180000` | 64K | `canfd_0` | `Reg` |
| `0x04190000` | `0x0044190000` | 64K | `canfd_1` | `Reg` |
| `0x041A0000` | `0x00441A0000` | 64K | `rs485` | `Reg` |
| `0x041B0000` | `0x00441B0000` | 64K | `a2b_i2c` | `Reg` |
| `0x041C0000` | `0x00441C0000` | 32K | `i2s0_rx` | `Reg` |
| `0x041C8000` | `0x00441C8000` | 32K | `i2s0_fmt` | `reg0` |
| `0x041D0000` | `0x00441D0000` | 64K | `imu_spi` | `Reg` |
| `0x041E0000` | `0x00441E0000` | 64K | `fusa_spi` | `Reg` |
| `0x041F0000` | `0x00441F0000` | 32K | `fpga_i2c` | `Reg` |
| `0x041F8000` | `0x00441F8000` | 32K | `board_mgmt_gpio` | `Reg` |
| `0x04200000` | `0x0044200000` | 32K | `gmsl_i2c` | `Reg` |
| `0x04208000` | `0x0044208000` | 32K | `gmsl_gpio` | `Reg` |
| `0x04210000` | `0x0044210000` | 64K | `qsfp_i2c` | `Reg` |
| `0x04220000` | `0x0044220000` | 64K | `pmod_gpio` | `Reg` |
| `0x04280000` | `0x0044280000` | 256K | `axi_ethernet_0` | `Reg0` |
| `0x042C0000` | `0x00442C0000` | 64K | `axi_mcdma_0` | `Reg` |
| `0x04300000` | `0x0044300000` | 256K | `axi_ethernet_1` | `Reg0` |
| `0x04340000` | `0x0044340000` | 64K | `axi_mcdma_1` | `Reg` |
| `0x043C0000` | `0x00443C0000` | 64K | `xxv_ethernet_0` | `Reg` |
| `0x04400000` | `0x0044400000` | 64K | `axi_mcdma_10g` | `Reg` |
| `0x04440000` | `0x0044440000` | 64K | `eth_10g_gpio` | `Reg` |
| `0x044C0000` | `0x00444C0000` | 64K | `csi2_rx` | `Reg` |
| `0x044D0000` | `0x00444D0000` | 64K | `v_frmbuf_wr` | `Reg` |
| `0x044E0000` | `0x00444E0000` | 64K | `v_frmbuf_wr2` | `Reg` |

### BAR2 memory window

Offset is from the BAR2 base, AXI address 0x1_0000_0000.

| Offset | AXI address | Size | Cell | Segment |
|---|---|---|---|---|
| `0x00000000` | `0x0100000000` | 4096M | `lpddrmc_0` | `LPDDRMC_ADDRESS_BLOCK` |

### MSI-X vectors

| Vector | Source |
|---|---|
| 0 | `/canfd_0/ip2bus_intrevent` |
| 1 | `/canfd_1/ip2bus_intrevent` |
| 2 | `/rs485/interrupt` |
| 3 | `/a2b_i2c/iic2intc_irpt` |
| 4 | `/i2s0_fmt/irq_s2mm` |
| 5 | `/i2s0_rx/irq` |
| 6 | `/imu_spi/ip2intc_irpt` |
| 7 | `/fpga_i2c/iic2intc_irpt` |
| 8 | `/axi_ethernet_0/interrupt` |
| 9 | `/axi_ethernet_0/mac_irq` |
| 10 | `/axi_mcdma_0/mm2s_ch1_introut` |
| 11 | `/axi_mcdma_0/s2mm_ch1_introut` |
| 12 | `/axi_ethernet_1/interrupt` |
| 13 | `/axi_ethernet_1/mac_irq` |
| 14 | `/axi_mcdma_1/mm2s_ch1_introut` |
| 15 | `/axi_mcdma_1/s2mm_ch1_introut` |
| 16 | `/axi_mcdma_10g/mm2s_ch1_introut` |
| 17 | `/axi_mcdma_10g/s2mm_ch1_introut` |
| 18 | reserved (tied low) |
| 19 | reserved (tied low) |
| 20 | reserved (tied low) |
| 21 | reserved (tied low) |
| 22 | reserved (tied low) |
| 23 | reserved (tied low) |
| 24 | `/csi2_rx/csirxss_csi_irq` |
| 25 | `/v_frmbuf_wr/interrupt` |
| 26 | `/gmsl_i2c/iic2intc_irpt` |
| 27 | `/gmsl_gpio/ip2intc_irpt` |
| 28 | `/v_frmbuf_wr2/interrupt` |
| 29 | `/fusa_spi/ip2intc_irpt` |
| 30 | `/qsfp_i2c/iic2intc_irpt` |
| 31 | `/sysmon/ip2intc_irpt` |

`pmod_gpio`, `board_mgmt_gpio`, and `eth_10g_gpio` have no MSI-X vector; read them by polling.

## FPGA and device tree overlay

The design holds a 32 KB ROM at BAR1 offset 0 for the device-tree overlay (DTBO) that describes the card to the host. The host's discovery driver reads it over PCIe. This repository ships a placeholder: an FDT header followed by zeros. `make dtbo DTBO=<overlay.dtbo>` puts an overlay into the ROM of an already built image, without a rebuild, and checks the result. The overlay must fit in 32 KB.

## Critical items

- **Ethernet PHY receive delay.** The design assumes the PHY's receive internal delay is 1600 ps. The Linux driver's default for rgmii-id is 2000 ps, which misses hold, so the device tree must set the receive delay (adi,rx-internal-delay-ps = <1600>).
- **RGMII transmit timing.** Transmit setup on the RGMII pins is not timed, so re-check the transmit skew (`report_datasheet`) after changing the pins or delays.
- **Release stamp.** The image carries `USERCODE` `0x11010000`: bit 31 is 0, bits 30:24 are the image id (17), and bits 23:0 are the release id. It is set in `xdc/default.xdc`.

## License

MIT. See `LICENSE`.
