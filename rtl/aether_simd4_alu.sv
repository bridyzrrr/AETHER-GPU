// AETHER-GPU - Four-lane SIMD ALU v0.1
// Copyright (c) AETHER-GPU contributors.
// SPDX-License-Identifier: MIT
//
// Four parallel 32-bit integer ALU lanes sharing one opcode.
// Each lane has an independent enable bit and independent operands.

module aether_simd4_alu (
    input  logic         valid,
    input  logic [3:0]   lane_enable,
    input  logic [3:0]   opcode,
    input  logic [127:0] operand_a,
    input  logic [127:0] operand_b,
    output logic [127:0] result,
    output logic [3:0]   result_valid,
    output logic [3:0]   illegal_op
);

    genvar lane;
    generate
        for (lane = 0; lane < 4; lane = lane + 1) begin : gen_alu_lanes
            aether_alu_lane u_lane (
                .valid        (valid && lane_enable[lane]),
                .opcode       (opcode),
                .operand_a    (operand_a[lane*32 +: 32]),
                .operand_b    (operand_b[lane*32 +: 32]),
                .result       (result[lane*32 +: 32]),
                .result_valid (result_valid[lane]),
                .illegal_op   (illegal_op[lane])
            );
        end
    endgenerate

endmodule
