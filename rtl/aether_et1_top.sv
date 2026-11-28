// AETHER-GPU - AETHER-ET1 experimental chip top v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
//
// Chip-level logical wrapper for the current integer datapath demonstrator.
// This is NOT a pad ring, physical I/O cell wrapper, or complete GPU top.

module aether_et1_top (
    input  logic        clk,
    input  logic        rst_n,
    input  logic [31:0] instruction,
    input  logic        debug_write_enable,
    input  logic [4:0]  debug_write_addr,
    input  logic [31:0] debug_write_data,
    output logic        instruction_valid,
    output logic        illegal_instruction,
    output logic        execution_valid,
    output logic [31:0] execution_result,
    output logic [31:0] operand_a,
    output logic [31:0] operand_b
);

    aether_integer_datapath u_integer_datapath (
        .clk                  (clk),
        .rst_n                (rst_n),
        .instruction          (instruction),
        .debug_write_enable   (debug_write_enable),
        .debug_write_addr     (debug_write_addr),
        .debug_write_data     (debug_write_data),
        .instruction_valid    (instruction_valid),
        .illegal_instruction  (illegal_instruction),
        .execution_valid      (execution_valid),
        .execution_result    (execution_result),
        .operand_a            (operand_a),
        .operand_b            (operand_b)
    );

endmodule
