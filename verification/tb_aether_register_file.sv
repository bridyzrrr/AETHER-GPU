// AETHER-GPU - Register File v0.1 self-checking testbench
// Run with Verilator --binary --timing.
`timescale 1ns/1ps
module tb_aether_register_file;
    logic clk, rst_n, write_enable;
    logic [4:0] write_addr, read_addr_a, read_addr_b;
    logic [31:0] write_data, read_data_a, read_data_b;
    aether_register_file dut (.*);
    always #5 clk = ~clk;

    task automatic check_reads(input logic [4:0] aa, input logic [31:0] ea,
                               input logic [4:0] ab, input logic [31:0] eb);
        begin
            read_addr_a = aa; read_addr_b = ab; #1;
            if (read_data_a !== ea || read_data_b !== eb) begin
                $display("FAIL A[%0d]=%h expected=%h; B[%0d]=%h expected=%h",
                         aa, read_data_a, ea, ab, read_data_b, eb);
                $fatal(1);
            end
        end
    endtask

    task automatic write_register(input logic [4:0] addr, input logic [31:0] data);
        begin
            @(negedge clk); write_enable = 1'b1; write_addr = addr; write_data = data;
            @(posedge clk); #1;
            @(negedge clk); write_enable = 1'b0;
        end
    endtask

    initial begin
        clk = 0; rst_n = 0; write_enable = 0;
        write_addr = 0; write_data = 0; read_addr_a = 0; read_addr_b = 0;
        @(posedge clk); #1;
        check_reads(0, 0, 31, 0);
        @(negedge clk); rst_n = 1;

        write_register(1, 32'h1234_5678);
        write_register(7, 32'hA5A5_5A5A);
        check_reads(1, 32'h1234_5678, 7, 32'hA5A5_5A5A);
        check_reads(7, 32'hA5A5_5A5A, 7, 32'hA5A5_5A5A);

        write_register(31, 32'hFFFF_0001);
        check_reads(31, 32'hFFFF_0001, 1, 32'h1234_5678);
        write_register(1, 32'hDEAD_BEEF);
        check_reads(1, 32'hDEAD_BEEF, 31, 32'hFFFF_0001);

        write_register(0, 32'hFFFF_FFFF);
        check_reads(0, 0, 1, 32'hDEAD_BEEF);

        @(negedge clk);
        write_enable = 0; write_addr = 1; write_data = 0;
        @(posedge clk); #1;
        check_reads(1, 32'hDEAD_BEEF, 0, 0);

        @(negedge clk); rst_n = 0;
        @(posedge clk); #1;
        check_reads(1, 0, 31, 0);
        $display("PASS: AETHER Register File v0.1");
        $finish;
    end
endmodule
