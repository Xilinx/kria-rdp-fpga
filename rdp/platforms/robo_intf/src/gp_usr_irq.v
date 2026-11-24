// Copyright © Advanced Micro Devices, Inc., or its affiliates. All rights reserved.
// Portions of this file consist of AI-generated content.
// SPDX-License-Identifier: MIT
//
// gp_usr_irq - interrupt aggregator for the QDMA user-interrupt port.
//
// The QDMA (AXI Bridge mode) takes one interrupt request at a time: usr_irq_valid with
// usr_irq_vec = the MSI-X vector, held until usr_irq_ack or usr_irq_fail. This block
// edge-detects each of the N inputs into a pending set and requests them one at a time,
// lowest index first. Input bit i is MSI-X vector i.
//
// With SYNC_IRQ = 1 each input passes a two-flop synchronizer first. The sources run on a
// slower clock (100 MHz) than clk (250 MHz), so the shortest source pulse spans more than two
// clk cycles and two flops are enough. A source faster than clk would need a handshake instead.
//
// One MSI-X message is sent per rising edge of an input.

`timescale 1ns / 1ps

module gp_usr_irq #(
    parameter integer N     = 8,   // number of interrupt inputs (= MSI-X vectors used)
    parameter integer VEC_W = 11,  // qdma usr_irq_in_vec width
    parameter integer FNC_W = 8,   // qdma usr_irq_in_fnc width
    // 1 = synchronize irq into clk (sources on another clock). 0 = sources already on clk.
    parameter integer SYNC_IRQ = 0
) (
    input  wire             clk,
    input  wire             resetn,

    // Interrupt sources, bit i = MSI-X vector i. Declared as a data bus, not an interrupt
    // interface, so the concat's per-bit SENSITIVITY metadata is not compared with this port.
    (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 IRQ_IN DATA" *)
    (* X_INTERFACE_PARAMETER = "LAYERED_METADATA undef" *)
    input  wire [N-1:0]     irq,           // level or pulse interrupt sources

    output reg              usr_irq_valid,
    output reg  [VEC_W-1:0] usr_irq_vec,
    output wire [FNC_W-1:0] usr_irq_func,   // PF0 only -> always 0
    input  wire             usr_irq_ack,
    input  wire             usr_irq_fail
);

    assign usr_irq_func = {FNC_W{1'b0}};

    localparam [0:0] S_IDLE = 1'b0,
                     S_REQ  = 1'b1;

    reg              state;
    reg  [N-1:0]     irq_d;      // previous sample (for rising-edge detect)
    reg  [N-1:0]     pending;    // sticky set of edges awaiting service
    reg  [VEC_W-1:0] cur;        // vector currently being requested

    // Two-flop synchronizer on every source before the edge detector, so an unsynchronized
    // sample cannot be seen differently by the two users of rise. Two named registers, so
    // ASYNC_REG lands on the flops themselves.
    wire [N-1:0] irq_s;

    generate
    if (SYNC_IRQ != 0) begin : g_sync
        (* ASYNC_REG = "TRUE" *) reg [N-1:0] irq_sync0;
        (* ASYNC_REG = "TRUE" *) reg [N-1:0] irq_sync1;

        always @(posedge clk) begin
            if (!resetn) begin
                irq_sync0 <= {N{1'b0}};
                irq_sync1 <= {N{1'b0}};
            end else begin
                irq_sync0 <= irq;
                irq_sync1 <= irq_sync0;
            end
        end
        assign irq_s = irq_sync1;
    end else begin : g_nosync
        // Sources already on clk.
        assign irq_s = irq;
    end
    endgenerate

    wire [N-1:0] rise = irq_s & ~irq_d;

    // Lowest-index pending bit (priority encoder).
    integer k;
    reg          found;
    reg [VEC_W-1:0] first;
    always @(*) begin
        found = 1'b0;
        first = {VEC_W{1'b0}};
        for (k = N-1; k >= 0; k = k - 1) begin
            if (pending[k]) begin
                found = 1'b1;
                first = k[VEC_W-1:0];
            end
        end
    end

    // Next pending set: accumulate new edges; clear the bit we just got acked.
    reg [N-1:0] pending_nxt;
    always @(*) begin
        pending_nxt = pending | rise;
        if (state == S_REQ && (usr_irq_ack || usr_irq_fail)) begin
            pending_nxt[cur] = 1'b0;
        end
    end

    always @(posedge clk) begin
        if (!resetn) begin
            state         <= S_IDLE;
            irq_d         <= {N{1'b0}};
            pending       <= {N{1'b0}};
            cur           <= {VEC_W{1'b0}};
            usr_irq_valid <= 1'b0;
            usr_irq_vec   <= {VEC_W{1'b0}};
        end else begin
            irq_d   <= irq_s;
            pending <= pending_nxt;

            case (state)
                S_IDLE: begin
                    usr_irq_valid <= 1'b0;
                    if (found) begin
                        cur           <= first;
                        usr_irq_vec   <= first;
                        usr_irq_valid <= 1'b1;
                        state         <= S_REQ;
                    end
                end

                S_REQ: begin
                    // Hold valid/vec until QDMA acks (or fails), then release.
                    if (usr_irq_ack || usr_irq_fail) begin
                        usr_irq_valid <= 1'b0;
                        state         <= S_IDLE;
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule
