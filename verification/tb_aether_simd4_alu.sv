// AETHER-GPU - Four-lane SIMD ALU v0.1 testbench
`timescale 1ns/1ps
module tb_aether_simd4_alu;
    logic valid;
    logic [3:0] lane_enable, opcode;
    logic [127:0] operand_a, operand_b, result;
    logic [3:0] result_valid, illegal_op;

    localparam logic [3:0] OP_ADD = 4'h0;
    localparam logic [3:0] OP_SUB = 4'h1;
    localparam logic [3:0] OP_XOR = 4'h4;
    localparam logic [3:0] OP_SLT = 4'h8;

    aether_simd4_alu dut (.*);

    initial begin
        valid = 1;
        lane_enable = 4'b1111;
        opcode = OP_ADD;
        operand_a = {32'd40, 32'd30, 32'd20, 32'd10};
        operand_b = {32'd4, 32'd3, 32'd2, 32'd1};
        #1;
        if (result !== {32'd44, 32'd33, 32'd22, 32'd11} ||
            result_valid !== 4'b1111 || illegal_op !== 4'b0000)
            $fatal(1, "FAIL: parallel ADD");

        // One shared XOR opcode, independent lane operands.
        opcode = OP_XOR;
        operand_a = {32'hFFFF_0000, 32'hAAAA_5555, 32'h1234_5678, 32'h0F0F_0F0F};
        operand_b = {32'h00FF_00FF, 32'hFFFF_0000, 32'hFFFF_0000, 32'h3333_3333};
        #1;
        if (result !== {32'hFF00_00FF, 32'h5555_5555, 32'hEDCB_5678, 32'h3C3C_3C3C})
            $fatal(1, "FAIL: parallel XOR");

        // Mask off lanes 1 and 3; disabled lanes return invalid and zero.
        opcode = OP_SUB;
        lane_enable = 4'b0101;
        operand_a = {32'd100, 32'd90, 32'd20, 32'd10};
        operand_b = {32'd1, 32'd2, 32'd3, 32'd4};
        #1;
        if (result_valid !== 4'b0101 || result[31:0] !== 32'd6 ||
            result[63:32] !== 32'd0 || result[95:64] !== 32'd17 ||
            result[127:96] !== 32'd0 || illegal_op !== 4'b0000)
            $fatal(1, "FAIL: lane masking");

        // A common illegal opcode is reported independently for enabled lanes.
        opcode = 4'hF;
        lane_enable = 4'b1011;
        #1;
        if (result_valid !== 4'b0000 || illegal_op !== 4'b1011)
            $fatal(1, "FAIL: illegal opcode reporting");

        // Global valid suppresses all lanes.
        valid = 0;
        opcode = OP_ADD;
        #1;
        if (result_valid !== 4'b0000 || illegal_op !== 4'b0000 || result !== 128'd0)
            $fatal(1, "FAIL: global valid gating");

        $display("PASS: AETHER Four-lane SIMD ALU v0.1");
        $finish;
    end
endmodule
