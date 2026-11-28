# AETHER-GPU

**Independent GPU Architecture & Hardware Research**

AETHER-GPU is an independent, research-oriented graphics processor architecture. The project combines original RTL and architecture work with commercially available prototyping platforms.

## Current milestone

**AETHER ALU Lane v0.1** is the first RTL component. It is a combinational 32-bit integer arithmetic and logic unit with a self-checking SystemVerilog testbench.

This milestone is deliberately small. It validates an instruction-to-result datapath before adding registers, issue logic, parallel lanes, memory, or graphics functionality.

## Repository status

| Area | Status |
|---|---|
| Architecture goals | Initial definition |
| AETHER ALU Lane v0.1 | RTL drafted; simulation not yet run |
| Self-checking testbench | Included; simulation not yet run |
| FPGA implementation | Not started |
| Graphics pipeline | Not started |
| Custom ASIC | Research only |

Do not describe this project as a working GPU yet. Keep theoretical targets, simulated results, FPGA measurements, and silicon measurements clearly separated.

## Project principles

- Original architecture and independently written RTL.
- Learn from public architectural concepts without copying proprietary implementations.
- Verify each component before scaling it.
- Record assumptions, limitations, test results, and design changes.
- Prefer open tools and reproducible workflows where practical.

## Initial toolchain

- SystemVerilog for RTL.
- Verilator for simulation and linting.
- Yosys for synthesis experiments where the selected FPGA/ASIC flow supports the required RTL subset.
- Git for version control.

Official documentation:
- Verilator: https://verilator.org/guide/latest/
- Yosys: https://yosyshq.readthedocs.io/

## Run the ALU testbench

From the repository root, with Verilator installed:

```bash
verilator --binary --timing -Wall --top-module tb_aether_alu_lane rtl/aether_alu_lane.sv verification/tb_aether_alu_lane.sv
```

On Linux/macOS:

```bash
./obj_dir/Vtb_aether_alu_lane
```

On Windows PowerShell:

```powershell
.\\obj_dir\\Vtb_aether_alu_lane.exe
```

Expected successful testbench message:

```text
PASS: AETHER ALU Lane v0.1
```

This expected message is not evidence that the test has already been run. Record the actual tool version, command, output, and date after executing it.

## Next milestone

After the ALU passes simulation:
1. Add a registered execution stage.
2. Define a minimal AETHER instruction encoding document.
3. Add a small register file.
4. Build a single-lane execution unit.
5. Expand to a small parallel execution group (initially 4 lanes).

## Long-term direction

The long-term goal is to investigate a custom PCIe graphics card. That requires much more than an ALU: a complete graphics architecture, memory subsystem, physical interface, firmware, compiler, drivers, validation, and a realistic software compatibility strategy. No performance or game-compatibility claims are made at this stage.
