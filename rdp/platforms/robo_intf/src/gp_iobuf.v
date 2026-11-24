// Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
// Portions of this file consist of AI-generated content.
// SPDX-License-Identifier: MIT
//
// gp_iobuf - one IOBUF per bit, so part of an axi_gpio channel can drive tri-state pins.
//
// board_mgmt_gpio channel 2 mixes one input-only bit with four bidirectional bits. The
// bidirectional bits get their IOBUFs here, behind the inout port com_hpc_gpio_tri_io that
// xdc/com_hpc_gpio.xdc constrains by name.
//
// Polarity follows axi_gpio: t = 1 is high-Z (input), and GPIO2_TRI resets to all ones, so
// every pin comes up as an input.

`timescale 1ns / 1ps

module gp_iobuf #(
    parameter integer WIDTH = 4
) (
    input  wire [WIDTH-1:0] o,    // from gpio_io_o
    input  wire [WIDTH-1:0] t,    // from gpio_io_t, 1 = input
    output wire [WIDTH-1:0] i,    // to gpio_io_i
    inout  wire [WIDTH-1:0] io    // the pins
);

    genvar b;
    generate for (b = 0; b < WIDTH; b = b + 1) begin : g_buf
        IOBUF u_iobuf (.I(o[b]), .T(t[b]), .O(i[b]), .IO(io[b]));
    end endgenerate

endmodule
