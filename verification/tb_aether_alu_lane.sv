// AETHER-GPU - AETHER ALU Lane v0.1 testbench
// Self-checking functional tests. Run with Verilator --timing.

`timescale 1ns/1ps

module tb_aether_alu_lane;

    logic        valid;
    logic [3:0]  opcode;
    logic [31:0] operand_a;
    logic [31:0] operand_b;
    logic [31:0] result;
    logic        result_valid;
    logic        illegal_op;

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

    aether_alu_lane dut (
        .valid       (valid),
        .opcode      (opcode),
        .operand_a   (operand_a),
        .operand_b   (operand_b),
        .result      (result),
        .result_valid(result_valid),
        .illegal_op  (illegal_op)
    );

    task automatic check_result(
        input logic [3:0]  op,
        input logic [31:0] a,
        input logic [31:0] b,
        input logic [31:0] expected
    );
        begin
            valid     = 1'b1;
            opcode    = op;
            operand_a = a;
            operand_b = b;
            #1;
            if (result !== expected || result_valid !== 1'b1 || illegal_op !== 1'b0) begin
                $display("FAIL op=%h a=%h b=%h result=%h expected=%h valid=%b illegal=%b",
                         op, a, b, result, expected, result_valid, illegal_op);
                $fatal(1);
            end
        end
    endtask

    initial begin
        valid     = 1'b0;
        opcode    = 4'h0;
        operand_a = 32'h0;
        operand_b = 32'h0;
        #1;

        // Basic operation coverage.
        check_result(OP_ADD,  32'd7,          32'd5,          32'd12);
        check_result(OP_SUB,  32'd7,          32'd5,          32'd2);
        check_result(OP_AND,  32'hF0F0_00FF,  32'h0FF0_F00F,  32'h00F0_000F);
        check_result(OP_OR,   32'hF000_0000,  32'h0000_000F,  32'hF000_000F);
        check_result(OP_XOR,  32'hFFFF_0000,  32'h00FF_00FF,  32'hFF00_00FF);
        check_result(OP_SLL,  32'h0000_0001,  32'd4,          32'h0000_0010);
        check_result(OP_SRL,  32'h8000_0000,  32'd4,          32'h0800_0000);
        check_result(OP_SRA,  32'h8000_0000,  32'd4,          32'hF800_0000);
        check_result(OP_SLT,  32'hFFFF_FFFF,  32'd1,          32'd1);
        check_result(OP_SLTU, 32'hFFFF_FFFF,  32'd1,          32'd0);

        // Arithmetic boundary behavior: 32-bit wraparound.
        check_result(OP_ADD, 32'hFFFF_FFFF, 32'd1, 32'h0000_0000);
        check_result(OP_SUB, 32'h0000_0000, 32'd1, 32'hFFFF_FFFF);

        // Shift boundaries and the five-bit shift-amount rule.
        check_result(OP_SLL, 32'h0000_0001, 32'd0, 32'h0000_0001);
        check_result(OP_SLL, 32'h0000_0001, 32'd31, 32'h8000_0000);
        check_result(OP_SRL, 32'h8000_0000, 32'd31, 32'h0000_0001);
        check_result(OP_SLL, 32'h0000_0001, 32'd32, 32'h0000_0001);

        // Signed comparison and arithmetic-shift boundaries.
        check_result(OP_SRA, 32'h8000_0000, 32'd31, 32'hFFFF_FFFF);
        check_result(OP_SLT, 32'h8000_0000, 32'h7FFF_FFFF, 32'd1);
        check_result(OP_SLT, 32'h7FFF_FFFF, 32'h8000_0000, 32'd0);
        check_result(OP_SLTU, 32'h0000_0001, 32'hFFFF_FFFF, 32'd1);
        check_result(OP_SLTU, 32'hFFFF_FFFF, 32'h0000_0001, 32'd0);

        // Unsupported opcode must be rejected.
        valid  = 1'b1;
        opcode = 4'hF;
        #1;
        if (result_valid !== 1'b0 || illegal_op !== 1'b1 || result !== 32'h0) begin
            $display("FAIL: illegal opcode handling");
            $fatal(1);
        end

        // Invalid input must not advertise a valid result or illegal opcode.
        valid = 1'b0;
        #1;
        if (result_valid !== 1'b0 || illegal_op !== 1'b0 || result !== 32'h0) begin
            $display("FAIL: invalid-cycle handling");
            $fatal(1);
        end

        $display("PASS: AETHER ALU Lane v0.1");
        $finish;
    end

endmodule
