# AETHER ALU Lane v0.1 — Microarchitecture Specification

**Status:** RTL draft; simulation pending  
**Block type:** Combinational integer execution datapath  
**Data width:** 32 bits  
**Clocking:** No internal clock; intended to be placed inside a later registered execution stage

## 1. Purpose

The ALU Lane is the first independently designed execution datapath in AETHER-GPU. It accepts two 32-bit operands and a 4-bit operation selector. It returns a 32-bit result and status signals.

It is intentionally not yet a complete shader core. It has no instruction fetch, decode pipeline, register file, scheduler, floating-point unit, memory interface, or lane-group control.

## 2. Interface

| Signal | Direction | Width | Meaning |
|---|---|---:|---|
| `valid` | Input | 1 | Input operation is active |
| `opcode` | Input | 4 | AETHER integer operation selector |
| `operand_a` | Input | 32 | First source operand |
| `operand_b` | Input | 32 | Second source operand |
| `result` | Output | 32 | ALU result |
| `result_valid` | Output | 1 | Result is valid |
| `illegal_op` | Output | 1 | Opcode is not implemented |

## 3. Initial opcode map

| Opcode | Mnemonic | Definition |
|---:|---|---|
| `0x0` | ADD | 32-bit addition; overflow wraps modulo 2^32 |
| `0x1` | SUB | 32-bit subtraction; underflow wraps modulo 2^32 |
| `0x2` | AND | Bitwise AND |
| `0x3` | OR | Bitwise OR |
| `0x4` | XOR | Bitwise XOR |
| `0x5` | SLL | Logical left shift by `operand_b[4:0]` |
| `0x6` | SRL | Logical right shift by `operand_b[4:0]` |
| `0x7` | SRA | Arithmetic right shift by `operand_b[4:0]` |
| `0x8` | SLT | Signed less-than; result is 0 or 1 |
| `0x9` | SLTU | Unsigned less-than; result is 0 or 1 |
| `0xA–0xF` | Reserved | Illegal operation in v0.1 |

## 4. Behavioral rules

- When `valid=0`, `result_valid=0`, `illegal_op=0`, and `result=0`.
- When `valid=1` and the opcode is supported, `result_valid=1` and `illegal_op=0`.
- When `valid=1` and the opcode is reserved, `result_valid=0`, `illegal_op=1`, and `result=0`.
- Shift amounts use only the low five bits of operand B.
- This block is combinational. Timing closure and pipeline placement are future tasks.

## 5. Verification plan

The included testbench checks:
- Basic addition and subtraction.
- Bitwise operations.
- Logical and arithmetic shifts.
- Signed and unsigned comparisons.
- Reserved opcode handling.
- Invalid-cycle behavior.

The testbench is a starting point, not exhaustive verification. Later work should add randomized testing, boundary cases, assertions, coverage, and independent reference-model comparison.

## 6. Known limitations

- No floating-point operations.
- No multiply, divide, fused multiply-add, or special functions.
- No saturation arithmetic.
- No exception flags or condition-code register.
- No pipeline registers or handshake/backpressure.
- No power, area, frequency, or performance claims.
- No FPGA synthesis or hardware validation has been performed.

## 7. Design decisions to revisit

1. Whether the base lane should remain 32-bit only or support configurable widths.
2. Whether shifts and comparisons share an execution subunit.
3. Whether multiply should be a separate multi-cycle unit.
4. How execution lanes will be grouped and scheduled.
5. How predication and divergent control flow will be represented.
