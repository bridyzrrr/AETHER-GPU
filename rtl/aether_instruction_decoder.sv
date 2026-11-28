// AETHER-GPU - Initial Instruction Decoder v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
//
// Draft fixed-width R-type ALU decoder. This encoding is experimental and is not
// a finalized ISA or binary compatibility promise.

module aether_instruction_decoder (
    input  logic [31:0] instruction,
    output logic        instruction_valid,
    output logic        illegal_instruction,
    output logic        register_write_enable,
    output logic [4:0]  destination_register,
    output logic [4:0]  source_register_a,
    output logic [4:0]  source_register_b,
    output logic [3:0]  alu_opcode
);

    localparam logic [5:0] MAJOR_ALU_REGISTER = 6'h01;

    always_comb begin
        instruction_valid    = 1'b0;
        illegal_instruction = 1'b0;
        register_write_enable = 1'b0;
        destination_register = instruction[25:21];
        source_register_a    = instruction[20:16];
        source_register_b    = instruction[15:11];
        alu_opcode           = instruction[10:7];

        if (instruction[31:26] != MAJOR_ALU_REGISTER) begin
            illegal_instruction = 1'b1;
        end else if (instruction[6:0] != 7'b0) begin
            illegal_instruction = 1'b1;
        end else if (instruction[10:7] > 4'h9) begin
            illegal_instruction = 1'b1;
        end else begin
            instruction_valid     = 1'b1;
            register_write_enable = (destination_register != 5'd0);
        end
    end

endmodule
