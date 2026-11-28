// AETHER-GPU - AETHER Register File v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
// 32 x 32-bit integer register file: 2 asynchronous reads, 1 synchronous write.
// Register x0 is hardwired to zero. Reset is synchronous and active-low.
module aether_register_file (
    input logic clk, input logic rst_n,
    input logic write_enable, input logic [4:0] write_addr,
    input logic [31:0] write_data,
    input logic [4:0] read_addr_a, input logic [4:0] read_addr_b,
    output logic [31:0] read_data_a, output logic [31:0] read_data_b
);
    logic [31:0] registers [1:31];
    integer i;
    always_ff @(posedge clk) begin
        if (!rst_n) begin
            for (i = 1; i < 32; i = i + 1)
                registers[i] <= 32'h0000_0000;
        end else if (write_enable && (write_addr != 5'd0)) begin
            registers[write_addr] <= write_data;
        end
    end
    always_comb begin
        if (read_addr_a == 5'd0) read_data_a = 32'h0000_0000;
        else read_data_a = registers[read_addr_a];
        if (read_addr_b == 5'd0) read_data_b = 32'h0000_0000;
        else read_data_b = registers[read_addr_b];
    end
endmodule
