# AETHER Register File v0.1

**Document ID:** AETHER-ARCH-RF-001  
**Revision:** 0.1.0  
**Status:** RTL implemented; automated verification pending.

## 1. Purpose

The AETHER Register File provides integer operand storage for the initial execution datapath. This is a baseline research implementation, not a frozen GPU register-file design.

## 2. Initial interface

| Property | v0.1 definition |
|---|---|
| Register count | 32 logical registers |
| Register width | 32 bits |
| Read ports | 2 asynchronous combinational ports |
| Write ports | 1 synchronous port |
| Register x0 | Hardwired to zero |
| Write edge | Rising clock edge |
| Reset | Synchronous, active-low |
| Write to x0 | Ignored |
| Read-after-write | New value visible after write edge and combinational settling |

## 3. Behavioral contract

- Reads from address zero always return 32'h00000000.
- Writes to address zero are ignored.
- Writes to addresses 1 through 31 occur only when write_enable is high at the rising clock edge.
- Both read ports operate independently and may select the same register.
- When reset is sampled low at a rising edge, all writable registers are cleared.
- There is no separate write-bypass path; asynchronous reads reflect the updated stored value after the sequential update settles.

## 4. Reset trade-off

Clearing all 31 writable registers simplifies deterministic simulation and early FPGA prototyping. It may create reset-routing and cell-selection costs in an ASIC. A later implementation may remove data-array reset and use initialization/validity tracking or architectural software initialization, after area, timing, and verification trade-offs are measured.

## 5. Verification plan

The self-checking testbench covers reset initialization, independent dual-port reads, same-address dual-port reads, low and high register indices, overwrite behavior, hardwired-zero behavior, ignored writes to x0, disabled writes, and reset after populated state.

The testbench must pass in CI before this block is marked verified.

## 6. Explicit non-goals

This block does not yet implement floating-point/vector register files, per-thread or per-warp banking, multiple write ports, register renaming, scoreboarding, hazard detection, ECC/parity, or physical SRAM macros.

## 7. Next integration step

Connect the two read ports to the execution operand path and route a selected writeback result to the single write port. Instruction decode, destination selection, and hazard policy must be specified before claiming a complete processor datapath.
