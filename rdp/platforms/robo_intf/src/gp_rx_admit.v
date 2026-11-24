// Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
// Portions of this file consist of AI-generated content.
// SPDX-License-Identifier: MIT
//
// gp_rx_admit - whole-frame admission gate in front of the 10G receive FIFO.
//
// The XXV receive stream has no backpressure (PG210: the client must accept data at any time).
// If the FIFO filled, beats would be lost mid-frame and a corrupted frame would be passed on.
//
// The gate decides once per frame, on its first beat, from the FIFO's write-side fill count:
//   room for MAXBEATS + MARGIN words  -> the whole frame is written;
//   otherwise                          -> the whole frame is discarded (tvalid low through its tlast).
// A frame is never longer than the MAC's ctl_rx_max_packet_len (reset 9600 B = 1200 beats),
// so an admitted frame always fits. fifo_wr_count lags reads, so it can only over-estimate the
// fill. The decision uses last cycle's room flag, which MARGIN covers.
//
// HAS_COUNT = 1 adds drop_status (pclk): [30:0] frames discarded since reset, crossing to pclk
// gray-coded; [31] sticky, set if an admitted beat met tready = 0 (should never happen; it means
// MAXBEATS, DEPTH, or CNTW is wrong). With HAS_COUNT = 0, drop_status reads 0. Drops can then be
// derived as STAT_RX_TOTAL_PACKETS - delivered - the MCDMA S2MM packet-drop count.

`timescale 1ns / 1ps

module gp_rx_admit #(
    parameter integer DEPTH    = 8192,
    parameter integer CNTW     = 14,
    parameter integer MAXBEATS = 1201,
    parameter integer MARGIN   = 16,
    parameter integer HAS_COUNT = 1
) (
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axis:m_axis, ASSOCIATED_RESET aresetn" *)
    input  wire                aclk,
    input  wire                aresetn,
    input  wire [63:0]         s_axis_tdata,
    input  wire [7:0]          s_axis_tkeep,
    input  wire                s_axis_tvalid,
    input  wire                s_axis_tlast,
    input  wire [0:0]          s_axis_tuser,
    output wire [63:0]         m_axis_tdata,
    output wire [7:0]          m_axis_tkeep,
    output wire                m_axis_tvalid,
    output wire                m_axis_tlast,
    output wire [0:0]          m_axis_tuser,
    input  wire                m_axis_tready,
    input  wire [CNTW-1:0]     fifo_wr_count,
    input  wire                pclk,
    output wire [31:0]         drop_status
);
    localparam integer NEED = MAXBEATS + MARGIN;

    reg        room_r   = 1'b0;
    reg        in_frame = 1'b0;
    reg        dropping = 1'b0;

    wire sof      = s_axis_tvalid && !in_frame;
    wire drop_now = sof ? !room_r : dropping;

    assign m_axis_tdata  = s_axis_tdata;
    assign m_axis_tkeep  = s_axis_tkeep;
    assign m_axis_tlast  = s_axis_tlast;
    assign m_axis_tuser  = s_axis_tuser;
    assign m_axis_tvalid = s_axis_tvalid && !drop_now;

    always @(posedge aclk) begin
        if (!aresetn) begin
            room_r <= 1'b0; in_frame <= 1'b0; dropping <= 1'b0;
        end else begin
            room_r <= (fifo_wr_count + NEED) <= DEPTH;
            if (s_axis_tvalid) begin
                if (s_axis_tlast) begin in_frame <= 1'b0; dropping <= 1'b0; end
                else begin in_frame <= 1'b1; if (sof) dropping <= !room_r; end
            end
        end
    end

    generate if (HAS_COUNT) begin : g_count
        reg [30:0] dcnt  = 31'd0;
        reg [30:0] dgray = 31'd0;
        reg        lost  = 1'b0;
        wire [30:0] dcnt_nx = dcnt + ((sof && !room_r) ? 31'd1 : 31'd0);
        always @(posedge aclk) begin
            if (!aresetn) begin
                dcnt <= 31'd0; dgray <= 31'd0; lost <= 1'b0;
            end else begin
                dcnt  <= dcnt_nx;
                dgray <= dcnt_nx ^ (dcnt_nx >> 1);
                if (m_axis_tvalid && !m_axis_tready) lost <= 1'b1;
            end
        end

        (* ASYNC_REG = "TRUE" *) reg [30:0] g1 = 31'd0, g2 = 31'd0;
        (* ASYNC_REG = "TRUE" *) reg        l1 = 1'b0,  l2 = 1'b0;
        reg [31:0] ds = 32'd0;
        reg [30:0] bin;
        integer i;
        always @(*) begin
            bin[30] = g2[30];
            for (i = 29; i >= 0; i = i - 1) bin[i] = bin[i+1] ^ g2[i];
        end
        always @(posedge pclk) begin
            g1 <= dgray; g2 <= g1;
            l1 <= lost;  l2 <= l1;
            ds <= {l2, bin};
        end
        assign drop_status = ds;
    end else begin : g_nocount
        assign drop_status = 32'd0;
    end endgenerate
endmodule
