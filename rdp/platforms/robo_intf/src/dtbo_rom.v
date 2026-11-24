// Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
// Portions of this file consist of AI-generated content.
// SPDX-License-Identifier: MIT
//
// dtbo_rom - 32 KB device-tree overlay store behind BAR1 offset 0.
//
// An xpm_memory_spram:
//   - single-port RAM, not ROM, so the controller's write port stays connected and BAR1 can
//     also be loaded by the host;
//   - READ_LATENCY_A 1, which must equal the axi_bram_ctrl's C_READ_LATENCY (1);
//   - USE_MEM_INIT_MMI 1 and block RAM, so write_mem_info describes it and the contents can be
//     replaced after implementation with UpdateMEM.
// INIT_FILE is the synthesis-time contents (8192 x 32-bit, '@'-addressed .mem). The build passes
// an absolute path, because the cell's out-of-context synthesis runs in its own directory.
// The controller drives byte addresses; the memory is word addressed, so addra_byte[1:0] are dropped.

module dtbo_rom #(
    parameter INIT_FILE = "dtbo_rom_init.mem"
) (
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT CLK" *)
   (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME BRAM_PORT, MASTER_TYPE BRAM_CTRL, MEM_SIZE 32768, MEM_WIDTH 32, MEM_ECC NONE, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *)
                                                                          input  wire        clka,
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT EN"   *) input  wire        ena,
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT ADDR" *) input  wire [14:0] addra_byte,
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT DOUT" *) output wire [31:0] douta,
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT DIN"  *) input  wire [31:0] dina,
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT WE"   *) input  wire [3:0]  wea,
   (* X_INTERFACE_INFO = "xilinx.com:interface:bram:1.0 BRAM_PORT RST"  *) input  wire        rsta
);

   wire [12:0] addra = addra_byte[14:2];

   xpm_memory_spram #(
      .ADDR_WIDTH_A(13),
      .AUTO_SLEEP_TIME(0),
      .BYTE_WRITE_WIDTH_A(8),
      .CASCADE_HEIGHT(0),
      .ECC_BIT_RANGE("7:0"),
      .ECC_MODE("no_ecc"),
      .ECC_TYPE("none"),
      .IGNORE_INIT_SYNTH(0),
      .MEMORY_INIT_FILE(INIT_FILE),
      .MEMORY_INIT_PARAM(""),
      .MEMORY_OPTIMIZATION("false"),
      .MEMORY_PRIMITIVE("block"),
      .MEMORY_SIZE(262144),
      .MESSAGE_CONTROL(0),
      .RAM_DECOMP("auto"),
      .READ_DATA_WIDTH_A(32),
      .READ_LATENCY_A(1),
      .READ_RESET_VALUE_A("0"),
      .RST_MODE_A("SYNC"),
      .SIM_ASSERT_CHK(0),
      .USE_MEM_INIT(1),
      .USE_MEM_INIT_MMI(1),
      .WAKEUP_TIME("disable_sleep"),
      .WRITE_DATA_WIDTH_A(32),
      .WRITE_MODE_A("read_first"),
      .WRITE_PROTECT(1)
   )
   u_dtbo_rom (
      .sleep(1'b0),
      .clka(clka),
      .rsta(rsta),
      .ena(ena),
      .regcea(1'b1),
      .wea(wea),
      .addra(addra),
      .dina(dina),
      .injectsbiterra(1'b0),
      .injectdbiterra(1'b0),
      .douta(douta),
      .sbiterra(),
      .dbiterra()
   );

endmodule
