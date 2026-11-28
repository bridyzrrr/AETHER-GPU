// AETHER-GPU - AETHER ALU Lane v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
//
// Combinational 32-bit integer ALU.
// This is an initial research component, not a complete shader core.

module aether_alu_lane (
    input  logic        valid,
    input  logic [3:0]  opcode,
    input  logic [31:0] operand_a,
    input  logic [31:0] operand_b,
    output logic [31:0] result,
    output logic        result_valid,
    output logic        illegal_op
);

    // Initial AETHER integer operation encoding.
    localparam logic [3:0] OP_ADD  = 4'h0;
    localparam logic [3:0] OP_SUB  = 4'h1;
    localparam logic [3:0] OP_AND  = 4'h2;
    localparam logic [3:0] OP_OR   = 4'h3;
    localparam logic [3:0] OP_XOR  = 4'h4;
    localparam logic [3:0] OP_SLL  = 4'h5;
    localparam logic [3:0] OP_SRL  = 4'h6;
    localparam logic [3:0] OP_SRA  = 4'h7;
    localparam logic [3:0] OP_SLT  = 4'h8;
    localparam logic [3:0] OP_SLTU = 4'h9;

    always_comb begin
        result    = 32'h0000_0000;
        illegal_op = 1'b0;

        if (valid) begin
            unique case (opcode)
                OP_ADD:  result = operand_a + operand_b;
                OP_SUB:  result = operand_a - operand_b;
                OP_AND:  result = operand_a & operand_b;
                OP_OR:   result = operand_a | operand_b;
                OP_XOR:  result = operand_a ^ operand_b;
                OP_SLL:  result = operand_a << operand_b[4:0];
                OP_SRL:  result = operand_a >> operand_b[4:0];
                OP_SRA:  result = $signed(operand_a) >>> operand_b[4:0];
                OP_SLT:  result = ($signed(operand_a) < $signed(operand_b)) ? 32'd1 : 32'd0;
                OP_SLTU: result = (operand_a < operand_b) ? 32'd1 : 32'd0;
                default: begin
                    result     = 32'h0000_0000;
                    illegal_op = 1'b1;
                end
            endcase
        end
    end

    assign result_valid = valid && !illegal_op;

endmodule
