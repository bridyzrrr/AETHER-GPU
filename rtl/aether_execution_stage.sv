// AETHER-GPU - AETHER Registered Execution Stage v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
//
// One-operation-per-cycle registered wrapper around aether_alu_lane.
// Reset is active-low and synchronous.

module aether_execution_stage (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        in_valid,
    input  logic [3:0]  in_opcode,
    input  logic [31:0] in_operand_a,
    input  logic [31:0] in_operand_b,
    output logic        out_valid,
    output logic [31:0] out_result,
    output logic        out_illegal_op
);

    logic [31:0] alu_result;
    logic        alu_result_valid;
    logic        alu_illegal_op;

    aether_alu_lane u_alu (
        .valid        (in_valid),
        .opcode       (in_opcode),
        .operand_a    (in_operand_a),
        .operand_b    (in_operand_b),
        .result       (alu_result),
        .result_valid (alu_result_valid),
        .illegal_op   (alu_illegal_op)
    );

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            out_valid      <= 1'b0;
            out_result     <= 32'h0000_0000;
            out_illegal_op <= 1'b0;
        end else begin
            out_valid      <= alu_result_valid;
            out_result     <= alu_result;
            out_illegal_op <= alu_illegal_op;
        end
    end

endmodule
