// Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
// Portions of this file consist of AI-generated content.
// SPDX-License-Identifier: MIT
//
// eth_axi_ctrl - AXI Ethernet TX control-stream source and RX status sink.
//
// The AXI 1G/2.5G Ethernet Subsystem (PG138) holds s_axis_txd_tready low until it has
// received one AXI4-Stream control packet per frame on s_axis_txc. AXI MCDMA has no
// control or status stream, so this block supplies them:
//
//   m_axis_txc: a free-running, zero-content control packet of NUM_CTRL_WORDS beats.
//       With C_TXCSUM = None the control words are unused (PG138); only the handshake
//       matters. TVALID stays high and the MAC takes one packet per frame.
//
//   s_axis_rxs: RX status sink, TREADY always high. The status words are discarded;
//       if they were not drained the RX path would stall.
//
// Everything is on aclk and aresetn, the same domain as the MAC AXI4-Stream ports and MCDMA.

`timescale 1ns / 1ps

module eth_axi_ctrl #(
    parameter integer NUM_CTRL_WORDS = 6   // PG138: control frame = words 0..5
) (
    input  wire        aclk,
    input  wire        aresetn,

    // TX control stream master -> AXI-Ethernet s_axis_txc
    output wire [31:0] m_axis_txc_tdata,
    output wire [3:0]  m_axis_txc_tkeep,
    output wire        m_axis_txc_tlast,
    output wire        m_axis_txc_tvalid,
    input  wire        m_axis_txc_tready,

    // RX status stream sink <- AXI-Ethernet m_axis_rxs
    input  wire [31:0] s_axis_rxs_tdata,
    input  wire [3:0]  s_axis_rxs_tkeep,
    input  wire        s_axis_rxs_tlast,
    input  wire        s_axis_rxs_tvalid,
    output wire        s_axis_rxs_tready
);
    // ---- TX control packet generator -------------------------------------
    // TVALID held high; a beat advances on TREADY; TLAST on the last word.
    localparam integer CW = (NUM_CTRL_WORDS < 1) ? 1 : NUM_CTRL_WORDS;

    reg [7:0] cnt;
    always @(posedge aclk) begin
        if (!aresetn)
            cnt <= 8'd0;
        else if (m_axis_txc_tvalid && m_axis_txc_tready)
            cnt <= (cnt == CW-1) ? 8'd0 : (cnt + 8'd1);
    end

    assign m_axis_txc_tdata  = 32'h0000_0000;  // C_TXCSUM=None: control words unused
    assign m_axis_txc_tkeep  = 4'hF;
    assign m_axis_txc_tvalid = 1'b1;
    assign m_axis_txc_tlast  = (cnt == CW-1);

    // ---- RX status sink ---------------------------------------------------
    assign s_axis_rxs_tready = 1'b1;

    // Ties off the unused RX status inputs.
    wire _unused = &{1'b0, s_axis_rxs_tdata, s_axis_rxs_tkeep,
                     s_axis_rxs_tlast, s_axis_rxs_tvalid, 1'b0};

endmodule
