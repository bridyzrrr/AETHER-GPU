# AETHER Initial Instruction Encoding v0.1

**Document ID:** AETHER-ISA-DRAFT-001  
**Revision:** 0.1.0  
**Status:** Experimental draft; decoder RTL and testbench implemented; CI pending.

## 1. Scope

This document defines only the first fixed-width register-register ALU instruction format used to connect instruction bits to the initial register file and ALU. It is an AETHER research encoding, not a complete ISA, and it does not claim compatibility with RISC-V, x86, ARM, or any existing software ecosystem.

## 2. Instruction layout

All instructions in this draft are 32 bits.

| Bits | Width | Field | Meaning |
|---|---:|---|---|
| [31:26] | 6 | major_opcode | 6'h01 identifies register-register ALU operations |
| [25:21] | 5 | rd | Destination register |
| [20:16] | 5 | rs1 | First source register |
| [15:11] | 5 | rs2 | Second source register |
| [10:7] | 4 | alu_function | Existing AETHER ALU operation code |
| [6:0] | 7 | reserved | Must be zero in v0.1 |

## 3. Supported ALU functions

| alu_function | Operation |
|---|---|
| 0x0 | ADD |
| 0x1 | SUB |
| 0x2 | AND |
| 0x3 | OR |
| 0x4 | XOR |
| 0x5 | SLL |
| 0x6 | SRL |
| 0x7 | SRA |
| 0x8 | SLT |
| 0x9 | SLTU |

Values 0xA through 0xF are illegal in this draft.

## 4. Decoder behavior

- A legal instruction asserts instruction_valid.
- An unsupported major opcode, nonzero reserved field, or unsupported ALU function asserts illegal_instruction.
- Legal instructions expose rd, rs1, rs2, and alu_function.
- register_write_enable is asserted for legal instructions only when rd is not zero.
- This decoder does not read registers, execute operations, update state, or handle exceptions beyond the illegal-instruction indication.

## 5. Deliberate limitations

This draft contains no immediate instructions, loads, stores, branches, jumps, control/status registers, floating-point instructions, vector instructions, privilege model, exception PC, or binary compatibility commitment. Those features require separate design decisions and verification.

## 6. Next integration

The minimal datapath will connect:
1. Instruction fields to the two register-file read addresses.
2. Register-file read data to the ALU operands.
3. Decoded ALU function to the ALU opcode.
4. ALU result to the register-file write data.
5. rd and register_write_enable to the register-file write controls.

Pipeline timing and hazards must be specified before this becomes a complete pipelined core.
