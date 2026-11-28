# AETHER Four-lane SIMD ALU v0.1

**Document ID:** AETHER-ARCH-SIMD4-001  
**Revision:** 0.1.0  
**Status:** RTL implemented; automated verification pending.

## 1. Purpose

This block instantiates four copies of the verified scalar AETHER ALU Lane. All lanes share one opcode, while each lane has independent 32-bit operands and an independent enable bit.

## 2. Interface

| Signal | Width | Description |
|---|---:|---|
| valid | 1 | Global operation validity |
| lane_enable | 4 | Per-lane execution mask |
| opcode | 4 | Shared ALU operation |
| operand_a | 128 | Four packed 32-bit A operands |
| operand_b | 128 | Four packed 32-bit B operands |
| result | 128 | Four packed 32-bit results |
| result_valid | 4 | Per-lane result validity |
| illegal_op | 4 | Per-lane illegal opcode indication |

Lane 0 occupies bits [31:0], lane 1 [63:32], lane 2 [95:64], and lane 3 [127:96].

## 3. Behavior

- All four lanes receive the same opcode.
- Each lane operates on its own operand pair.
- A lane executes only when global valid and its lane_enable bit are both asserted.
- Disabled lanes produce zero result, deassert result_valid, and do not report illegal_op.
- An unsupported opcode is reported for each enabled lane.
- This is a fixed four-lane SIMD datapath, not a warp scheduler or full SIMT implementation.

## 4. Verification

The directed testbench covers four-way ADD, four-way XOR, lane masking, illegal opcode reporting, and global valid gating. Automated CI must pass before the block is marked verified.

## 5. Limitations and next steps

This module has no per-lane opcode divergence, predicate registers, lane crossbar, shuffle operations, reduction network, vector register file, scheduler, or pipeline registers. Future work should measure synthesis area and timing before increasing lane count.
