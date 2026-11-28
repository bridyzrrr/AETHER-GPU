// AETHER-GPU - Minimal Integer Datapath v0.1 testbench
`timescale 1ns/1ps
module tb_aether_integer_datapath;
    logic clk, rst_n;
    logic [31:0] instruction;
    logic debug_write_enable;
    logic [4:0] debug_write_addr;
    logic [31:0] debug_write_data;
    logic instruction_valid, illegal_instruction, execution_valid;
    logic [31:0] execution_result, operand_a, operand_b;

    localparam logic [5:0] MAJOR_ALU_REGISTER = 6'h01;
    localparam logic [3:0] OP_ADD = 4'h0;
    localparam logic [3:0] OP_SUB = 4'h1;
    localparam logic [3:0] OP_XOR = 4'h4;
    localparam logic [3:0] OP_SLT = 4'h8;

    aether_integer_datapath dut (.*);
    always #5 clk = ~clk;

    function automatic logic [31:0] make_r(
        input logic [4:0] rd, input logic [4:0] rs1,
        input logic [4:0] rs2, input logic [3:0] fn
    );
        make_r = {MAJOR_ALU_REGISTER, rd, rs1, rs2, fn, 7'b0};
    endfunction

    task automatic debug_write(input logic [4:0] addr, input logic [31:0] data);
        begin
            @(negedge clk);
            debug_write_enable = 1; debug_write_addr = addr; debug_write_data = data;
            @(posedge clk); #1;
            @(negedge clk); debug_write_enable = 0;
        end
    endtask

    task automatic issue_and_check(
        input logic [31:0] insn, input logic expected_valid,
        input logic expected_illegal, input logic [31:0] expected_result,
        input logic [31:0] expected_a, input logic [31:0] expected_b
    );
        begin
            @(negedge clk); instruction = insn;
            #1;
            if (instruction_valid !== expected_valid ||
                illegal_instruction !== expected_illegal ||
                execution_valid !== expected_valid ||
                execution_result !== expected_result ||
                operand_a !== expected_a || operand_b !== expected_b) begin
                $display("FAIL insn=%h valid=%b illegal=%b result=%h A=%h B=%h",
                         insn, instruction_valid, illegal_instruction,
                         execution_result, operand_a, operand_b);
                $fatal(1);
            end
            @(posedge clk); #1;
        end
    endtask

    initial begin
        clk = 0; rst_n = 0; instruction = 0;
        debug_write_enable = 0; debug_write_addr = 0; debug_write_data = 0;
        @(posedge clk); #1;
        @(negedge clk); rst_n = 1;

        // Initialize source registers through the explicit bring-up port.
        debug_write(5'd1, 32'd19);
        debug_write(5'd2, 32'd23);

        // R3 = R1 + R2 = 42.
        issue_and_check(make_r(3, 1, 2, OP_ADD), 1, 0, 32'd42, 32'd19, 32'd23);

        // R4 = R3 XOR R1.
        issue_and_check(make_r(4, 3, 1, OP_XOR), 1, 0,
                        (32'd42 ^ 32'd19), 32'd42, 32'd19);

        // R5 = R2 - R1 = 4.
        issue_and_check(make_r(5, 2, 1, OP_SUB), 1, 0, 32'd4, 32'd23, 32'd19);

        // Signed comparison: 19 < 23.
        issue_and_check(make_r(6, 1, 2, OP_SLT), 1, 0, 32'd1, 32'd19, 32'd23);

        // Verify x0 reads zero and suppresses architectural writes.
        issue_and_check(make_r(0, 1, 2, OP_ADD), 1, 0, 32'd42, 32'd19, 32'd23);
        issue_and_check(make_r(7, 0, 0, OP_ADD), 1, 0, 32'd0, 32'd0, 32'd0);

        // Unsupported instruction must not execute or write back.
        issue_and_check({6'h02, 5'd8, 5'd1, 5'd2, OP_ADD, 7'b0},
                        0, 1, 32'd0, 32'd19, 32'd23);

        $display("PASS: AETHER Minimal Integer Datapath v0.1");
        $finish;
    end
endmodule
