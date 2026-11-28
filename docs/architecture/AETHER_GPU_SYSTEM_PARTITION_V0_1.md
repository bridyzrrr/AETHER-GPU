# AETHER-GPU System Partition v0.1

**Status:** Architecture proposal; boundaries and responsibilities are being defined.

## 1. System overview

The project is split into three engineering targets. They must not be conflated.

1. **AETHER-ET1 RTL demonstrator:** validates digital design fundamentals.
2. **AETHER-ET1 physical prototype:** validates a selected FPGA or small ASIC implementation and its board/package interfaces.
3. **AETHER-GPU graphics card:** long-term product architecture with host interface, memory, graphics/compute engines, firmware, driver, and cooling.

The existing RTL only implements a small integer datapath and four-lane ALU experiment. It is not yet a GPU.

## 2. Proposed future card-level partition

```text
Host PC
  |
PCI Express endpoint / host interface  [not implemented]
  |
Command processor + queues              [not implemented]
  |
Scheduler / dispatch                    [not implemented]
  |
Compute / SIMD clusters                 [prototype: SIMD4 ALU only]
  |
Register files / local storage           [partial RTL blocks]
  |
Memory fabric                            [not implemented]
  |
External graphics memory                 [not selected]

Supporting systems:
- clock and reset
- power management and monitoring
- debug / test
- firmware and driver
- thermal monitoring and fan control
```

## 3. Existing RTL assets

| Block | Current state |
|---|---|
| 32-bit ALU lane | Implemented and previously CI-tested |
| Registered execution stage | Implemented and previously CI-tested |
| 32 × 32 register file | Implemented and previously CI-tested |
| Experimental instruction decoder | Implemented and previously CI-tested |
| Minimal integer datapath | Implemented and previously CI-tested |
| Four-lane SIMD ALU | Implemented; latest CI result must be checked |
| AETHER-ET1 logical top wrapper | Implemented; latest CI result must be checked |

The RTL has no cache hierarchy, shader core, rasterizer, texture unit, ray-tracing unit, PCIe controller, DRAM controller, display engine, or production instruction set.

## 4. Next RTL architecture sequence

1. Stabilize CI and resolve any failures in the new logical-top verification.
2. Define a clean command / instruction valid-ready interface.
3. Add a program counter and a small instruction storage / fetch model for simulation.
4. Define a documented ISA revision and assembler test vectors.
5. Add control-flow operations and a basic control unit.
6. Add multi-lane execution control and lane masks.
7. Only then introduce memory interfaces and a memory subsystem model.

## 5. Board and package dependencies

The future PCB must be driven by actual interfaces and selected parts. The mechanical envelope can continue evolving, but its placeholder component locations are not a netlist.

Before schematic capture, define:
- implementation target (FPGA board or ASIC shuttle)
- external clock and reset
- debug / programming interface
- power input and regulated rails
- I/O voltage standards
- package outline and footprint
- connector and enclosure requirements

## 6. Evidence discipline

Every feature must be labeled Proposed, Specified, Implemented, Simulated, Verified, Synthesized, FPGA-tested, or Silicon-tested. A render or conceptual block diagram is not evidence of hardware functionality.
