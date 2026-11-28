# AETHER Registered Execution Stage v0.1

**Document ID:** AETHER-MICROARCH-EXE-001  
**Revision:** 0.1.0  
**Status:** Proposed interface; RTL implementation and simulation are tracked separately  
**Block type:** Single-issue, single-cycle registered integer execution stage  
**Data width:** 32 bits  
**Clocking:** Rising-edge synchronous design

## 1. Purpose

This block places a clocked boundary around the combinational `aether_alu_lane`. It is the first step toward a pipelined execution datapath. It is not an instruction decoder, shader core, SIMD group, or complete processor.

## 2. v0.1 interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| `clk` | Input | 1 | Rising-edge clock |
| `rst_n` | Input | 1 | Active-low synchronous reset |
| `in_valid` | Input | 1 | Input operation is present |
| `in_opcode` | Input | 4 | AETHER integer ALU opcode |
| `in_operand_a` | Input | 32 | First source operand |
| `in_operand_b` | Input | 32 | Second source operand |
| `out_valid` | Output | 1 | Registered result is valid |
| `out_result` | Output | 32 | Registered ALU result |
| `out_illegal_op` | Output | 1 | Registered illegal-opcode indication |

## 3. Timing and transfer rules

- Inputs are sampled on the rising edge of `clk`.
- The corresponding outputs update after that same rising edge, representing one registered stage of latency from the sampled input.
- The stage can accept one operation on every clock cycle; there is no backpressure or ready signal in v0.1.
- When `in_valid=0), the next output state is `out_valid=0`, `out_result=0`, and `out_illegal_op=0`.
- For a supported opcode with `in_valid=1`, the next output state contains the ALU result, `out_valid=1`, and `out_illegal_op=0`.
- For a reserved opcode with `in_valid=1`, the next output state is `out_valid=0`, `out_result=0`, and `out_illegal_op=1`.
- When `rst_n=0) at a rising edge, all outputs are cleared.
- Reset is synchronous and active-low. Reset deassertion does not itself change outputs; a rising clock edge is required.

## 4. Opcode compatibility

The stage forwards the v0.1 opcode map defined in [ALU_LANE_V0_1.md](ALU_LANE_V0_1.md). This document does not freeze a complete architectural instruction set or machine-code encoding.

## 5. Microarchitectural boundaries

Included:
- One combinational integer ALU instance.
- One set of output registers.
- One operation accepted per cycle.
- Explicit valid and illegal-opcode status.

Not included:
- Instruction fetch or decode.
- Architectural register file.
- Program counter or branch unit.
- Stall, flush, replay, or backpressure.
- SIMD lane grouping, warp scheduling, or divergence.
- Floating-point, multiply/divide, texture, raster, or memory operations.

## 6. Verification requirements

The self-checking testbench must cover:
1. Synchronous reset behavior.
2. ADD and SUB result registration.
3. Bitwise and shift operation forwarding.
4. Signed and unsigned comparison forwarding.
5. Reserved opcode reporting.
6. Invalid input clearing the output-valid flag and data.
7. Back-to-back operations on consecutive cycles.
8. Output stability between active clock edges.

## 7. Design risks and future decisions

- This v0.1 stage has no pipeline stall or flush support.
- Reset style and clock-domain assumptions must be revisited before integration into a larger system.
- The stage has not been characterized for timing, area, power, or a specific process node.
- Future pipeline integration must define how exceptions, branches, and instruction tags travel alongside data.

## 8. Evidence policy

The specification being present does not prove RTL correctness. Implementation, simulation, synthesis, and hardware validation are separate evidence levels and must be reported independently.
