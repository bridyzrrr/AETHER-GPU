// AETHER-GPU - Initial Instruction Decoder v0.1 testbench
`timescale 1ns/1ps
module tb_aether_instruction_decoder;
    logic [31:0] instruction;
    logic instruction_valid, illegal_instruction, register_write_enable;
    logic [4:0] destination_register, source_register_a, source_register_b;
    logic [3:0] alu_opcode;

    localparam logic [5:0] MAJOR_ALU_REGISTER = 6'h01;

    aether_instruction_decoder dut (.*);

    task automatic check_decode(
        input logic [31:0] insn,
        input logic expected_valid,
        input logic expected_illegal,
        input logic expected_write,
        input logic [4:0] expected_rd,
        input logic [4:0] expected_rs1,
        input logic [4:0] expected_rs2,
        input logic [3:0] expected_alu
    );
        begin
            instruction = insn;
            #1;
            if (instruction_valid !== expected_valid ||
                illegal_instruction !== expected_illegal ||
                register_write_enable !== expected_write ||
                destination_register !== expected_rd ||
                source_register_a !== expected_rs1 ||
                source_register_b !== expected_rs2 ||
                alu_opcode !== expected_alu) begin
                $display("FAIL instruction=%h valid=%b illegal=%b write=%b",
                         insn, instruction_valid, illegal_instruction,
                         register_write_enable);
                $fatal(1);
            end
        end
    endtask

    initial begin
        // Legal R-type ALU encodings.
        check_decode({MAJOR_ALU_REGISTER, 5'd3, 5'd1, 5'd2, 4'h0, 7'b0},
                     1, 0, 1, 3, 1, 2, 4'h0);
        check_decode({MAJOR_ALU_REGISTER, 5'd8, 5'd9, 5'd10, 4'h1, 7'b0},
                     1, 0, 1, 8, 9, 10, 4'h1);
        check_decode({MAJOR_ALU_REGISTER, 5'd4, 5'd5, 5'd6, 4'h9, 7'b0},
                     1, 0, 1, 4, 5, 6, 4'h9);

        // Writes to architectural x0 are suppressed.
        check_decode({MAJOR_ALU_REGISTER, 5'd0, 5'd1, 5'd2, 4'h0, 7'b0},
                     1, 0, 0, 0, 1, 2, 4'h0);

        // Unsupported major opcode, reserved bits, and ALU function.
        check_decode({6'h02, 5'd3, 5'd1, 5'd2, 4'h0, 7'b0},
                     0, 1, 0, 3, 1, 2, 4'h0);
        check_decode({MAJOR_ALU_REGISTER, 5'd3, 5'd1, 5'd2, 4'hA, 7'b0},
                     0, 1, 0, 3, 1, 2, 4'hA);
        check_decode({MAJOR_ALU_REGISTER, 5'd3, 5'd1, 5'd2, 4'h0, 7'b1},
                     0, 1, 0, 3, 1, 2, 4'h0);

        $display("PASS: AETHER Instruction Decoder v0.1");
        $finish;
    end
endmodule
