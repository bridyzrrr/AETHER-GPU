# AETHER-ET1 Logical Chip Interface v0.1

**Status:** Implemented logical wrapper; physical interface not defined  
**RTL top:** `aether_et1_top`  
**Source:** `rtl/aether_et1_top.sv`

## Purpose

This module creates a stable logical top-level boundary around the current verified integer-datapath demonstrator. It is a stepping stone toward a chip-level design, package I/O planning, and later FPGA prototyping.

It is **not** a complete GPU top, physical pad ring, IO-cell implementation, memory controller, PCIe endpoint, or fabricated-chip interface.

## Logical ports

| Port | Direction | Width | Meaning |
|---|---|---:|---|
| clk | input | 1 | Functional clock |
| rst_n | input | 1 | Active-low synchronous reset as implemented by current sequential blocks |
| instruction | input | 32 | Experimental instruction word |
| debug_write_enable | input | 1 | Bring-up register initialization control |
| debug_write_addr | input | 5 | Register-file write address |
| debug_write_data | input | 32 | Register-file write data |
| instruction_valid | output | 1 | Decoder accepted the instruction encoding |
| illegal_instruction | output | 1 | Unsupported instruction / ALU opcode indicator |
| execution_valid | output | 1 | Current instruction produces a valid ALU result |
| execution_result | output | 32 | Combinational ALU result |
| operand_a | output | 32 | Register-file read port A (debug visibility) |
| operand_b | output | 32 | Register-file read port B (debug visibility) |

## Timing and behavior

- Instruction decode and register reads are combinational.
- The ALU result is combinational.
- Register writeback occurs on the active clock edge.
- The current register file uses a synchronous active-low reset.
- There is no instruction fetch unit, program counter, bus protocol, stall/flush, interrupt controller, or external memory interface.
- The debug write port is retained for verification and bring-up; it is not yet a production host interface.

## Physical-design boundary

These logical ports must not be mapped directly to package balls yet. A future physical top must introduce and verify:

1. Clock/reset conditioning and suitable physical IO cells.
2. Explicit IO voltage and drive/termination requirements.
3. Test access and scan strategy appropriate to the chosen flow.
4. Power and ground pads, domains, decoupling, and current budgets.
5. A package and assembly route compatible with the chosen fabrication service.
6. Timing constraints and pin assignments based on the selected die/package/board implementation.

The next architectural expansion should define a deliberate external host/debug interface and separate functional core signals from test-only observability.

## Evidence

The wrapper is intended to be functionally equivalent to the integrated datapath and is exercised by a dedicated Verilator testbench in CI. Passing that test establishes only the tested RTL behavior, not physical I/O, synthesis, timing closure, or silicon functionality.
