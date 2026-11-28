// AETHER-GPU - Minimal Integer Datapath v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
//
// Combinational decode/read/execute path with synchronous register writeback.
// A debug initialization write port is included for bring-up and verification.

module aether_integer_datapath (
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

    logic        decoded_write_enable;
    logic [4:0]  rd;
    logic [4:0]  rs1;
    logic [4:0]  rs2;
    logic [3:0]  alu_opcode;
    logic        alu_result_valid;
    logic        alu_illegal_op;
    logic        register_write_enable;
    logic [4:0]  register_write_addr;
    logic [31:0] register_write_data;

    aether_instruction_decoder u_decoder (
        .instruction            (instruction),
        .instruction_valid      (instruction_valid),
        .illegal_instruction    (illegal_instruction),
        .register_write_enable (decoded_write_enable),
        .destination_register  (rd),
        .source_register_a     (rs1),
        .source_register_b     (rs2),
        .alu_opcode             (alu_opcode)
    );

    aether_register_file u_register_file (
        .clk            (clk),
        .rst_n          (rst_n),
        .write_enable   (register_write_enable),
        .write_addr     (register_write_addr),
        .write_data     (register_write_data),
        .read_addr_a    (rs1),
        .read_addr_b    (rs2),
        .read_data_a    (operand_a),
        .read_data_b    (operand_b)
    );

    aether_alu_lane u_alu (
        .valid        (instruction_valid),
        .opcode       (alu_opcode),
        .operand_a    (operand_a),
        .operand_b    (operand_b),
        .result       (execution_result),
        .result_valid (alu_result_valid),
        .illegal_op   (alu_illegal_op)
    );

    assign execution_valid = instruction_valid && alu_result_valid;
    assign illegal_instruction = illegal_instruction_internal;
    logic illegal_instruction_internal;
    assign illegal_instruction_internal = decoder_illegal | alu_illegal_op;
    logic decoder_illegal;
    // Keep decoder status separate from the combined public status.
    // This alias is driven by the decoder instance below through a local net.

    always_comb begin
        if (debug_write_enable) begin
            register_write_enable = 1'b1;
            register_write_addr   = debug_write_addr;
            register_write_data   = debug_write_data;
        end else begin
            register_write_enable = execution_valid && decoded_write_enable;
            register_write_addr   = rd;
            register_write_data   = execution_result;
        end
    end

endmodule
