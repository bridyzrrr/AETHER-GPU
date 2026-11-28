// AETHER-GPU - Registered Execution Stage v0.1 testbench
// Self-checking synchronous tests. Run with Verilator --timing.

`timescale 1ns/1ps

module tb_aether_execution_stage;

    logic        clk;
    logic        rst_n;
    logic        in_valid;
    logic [3:0]  in_opcode;
    logic [31:0] in_operand_a;
    logic [31:0] in_operand_b;
    logic        out_valid;
    logic [31:0] out_result;
    logic        out_illegal_op;

    localparam logic [3:0] OP_ADD  = 4'h0;
    localparam logic [3:0] OP_SUB  = 4'h1;
    localparam logic [3:0] OP_XOR  = 4'h4;
    localparam logic [3:0] OP_SRA  = 4'h7;
    localparam logic [3:0] OP_SLT  = 4'h8;
    localparam logic [3:0] OP_SLTU = 4'h9;

    aether_execution_stage dut (
        .clk            (clk),
        .rst_n          (rst_n),
        .in_valid       (in_valid),
        .in_opcode      (in_opcode),
        .in_operand_a   (in_operand_a),
        .in_operand_b   (in_operand_b),
        .out_valid      (out_valid),
        .out_result     (out_result),
        .out_illegal_op (out_illegal_op)
    );

    always #5 clk = ~clk;

    task automatic drive_and_check(
        input logic        valid,
        input logic [3:0]  op,
        input logic [31:0] a,
        input logic [31:0] b,
        input logic        expected_valid,
        input logic [31:0] expected_result,
        input logic        expected_illegal
    );
        begin
            @(negedge clk);
            in_valid     = valid;
            in_opcode    = op;
            in_operand_a = a;
            in_operand_b = b;
            @(posedge clk);
            #1;
            if (out_valid !== expected_valid ||
                out_result !== expected_result ||
                out_illegal_op !== expected_illegal) begin
                $display("FAIL op=%h a=%h b=%h | valid=%b result=%h illegal=%b",
                         op, a, b, out_valid, out_result, out_illegal_op);
                $display("EXPECTED valid=%b result=%h illegal=%b",
                         expected_valid, expected_result, expected_illegal);
                $fatal(1);
            end
        end
    endtask

    initial begin
        clk          = 1'b0;
        rst_n        = 1'b0;
        in_valid     = 1'b0;
        in_opcode    = 4'h0;
        in_operand_a = 32'h0;
        in_operand_b = 32'h0;

        // Synchronous reset: outputs clear on the rising edge.
        @(posedge clk);
        #1;
        if (out_valid !== 1'b0 || out_result !== 32'h0 || out_illegal_op !== 1'b0)
            $fatal(1, "FAIL: reset state");

        @(negedge clk);
        rst_n = 1'b1;

        // Basic operation and signedness checks.
        drive_and_check(1'b1, OP_ADD, 32'd19, 32'd23, 1'b1, 32'd42, 1'b0);
        drive_and_check(1'b1, OP_SUB, 32'd9, 32'd14, 1'b1, 32'hFFFF_FFFB, 1'b0);
        drive_and_check(1'b1, OP_XOR, 32'hAAAA_5555, 32'hFFFF_0000,
                        1'b1, 32'h5555_5555, 1'b0);
        drive_and_check(1'b1, OP_SRA, 32'h8000_0000, 32'd31,
                        1'b1, 32'hFFFF_FFFF, 1'b0);
        drive_and_check(1'b1, OP_SLT, 32'hFFFF_FFFF, 32'd1, 1'b1, 32'd1, 1'b0);
        drive_and_check(1'b1, OP_SLTU, 32'hFFFF_FFFF, 32'd1, 1'b1, 32'd0, 1'b0);

        // Back-to-back requests: a new result is accepted every cycle.
        drive_and_check(1'b1, OP_ADD, 32'd1, 32'd2, 1'b1, 32'd3, 1'b0);
        drive_and_check(1'b1, OP_ADD, 32'd3, 32'd4, 1'b1, 32'd7, 1'b0);
        drive_and_check(1'b1, OP_ADD, 32'd5, 32'd6, 1'b1, 32'd11, 1'b0);

        // Illegal opcode is reported in the registered output.
        drive_and_check(1'b1, 4'hF, 32'h1234_5678, 32'h9ABC_DEF0,
                        1'b0, 32'h0, 1'b1);

        // Invalid cycle clears all status and result outputs.
        drive_and_check(1'b0, OP_ADD, 32'd10, 32'd20, 1'b0, 32'h0, 1'b0);

        // Reset can clear a previously valid result.
        drive_and_check(1'b1, OP_ADD, 32'd100, 32'd200, 1'b1, 32'd300, 1'b0);
        @(negedge clk);
        rst_n = 1'b0;
        @(posedge clk);
        #1;
        if (out_valid !== 1'b0 || out_result !== 32'h0 || out_illegal_op !== 1'b0)
            $fatal(1, "FAIL: reset did not clear outputs");

        $display("PASS: AETHER Registered Execution Stage v0.1");
        $finish;
    end

endmodule
