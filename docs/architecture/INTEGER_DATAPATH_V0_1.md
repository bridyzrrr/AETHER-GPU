# AETHER Minimal Integer Datapath v0.1

**Document ID:** AETHER-ARCH-DP-001  
**Revision:** 0.1.0  
**Status:** RTL implemented; automated verification pending.

## 1. Purpose

This block is the first integration of the experimental instruction decoder, 32 x 32-bit register file, and combinational ALU. It demonstrates the basic register-register execution path and synchronous writeback.

## 2. Dataflow

```text
32-bit instruction
       |
       v
Instruction Decoder
   | rd, rs1, rs2, ALU function
   |                 |
   v                 v
Register File     ALU Control
  2 read ports       |
   |       |         |
   A       B         |
    \     /          |
     v   v           |
       ALU <---------+
        |
        | result
        v
 Register File writeback (rising clock edge)
```

## 3. Timing model

- Decode and register reads are combinational.
- ALU execution is combinational.
- A legal result is written to the destination register at the next rising clock edge.
- The design accepts one instruction input per cycle in this baseline model.
- There is no pipeline stall, forwarding, hazard detection, branch handling, or memory access.

## 4. Bring-up interface

A dedicated debug write port is included to initialize registers during early verification and bring-up. It has priority over architectural writeback. It is a research/debug feature and must be reviewed before defining a production-facing core interface.

## 5. Verification scope

The testbench initializes source registers through the debug port and checks ADD, XOR, SUB, signed comparison, x0 behavior, and rejection of an unsupported instruction. It checks both operand values and execution outputs.

## 6. Limitations

This is not yet a complete CPU, shader core, GPU command processor, or game-capable graphics processor. It has no instruction fetch, program counter, instruction memory, load/store unit, scheduler, warp state, SIMD/SIMT issue, caches, memory fabric, graphics pipeline, or host interface.

## 7. Next steps

1. Pass integrated RTL simulation.
2. Add independent reference-model and randomized tests.
3. Add lint and synthesis checks.
4. Define pipeline boundaries and hazard policy.
5. Evaluate register-file reset implementation and ASIC mapping.
