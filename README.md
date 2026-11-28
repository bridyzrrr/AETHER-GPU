# AETHER-GPU

**Independent GPU Architecture & Hardware Research**

AETHER-GPU is an independent research project exploring an original graphics-processor architecture, RTL implementation, verification, and a long-term path toward FPGA and ASIC prototyping.

The project is not a working GPU. Its current work is a small integer execution datapath used to establish sound hardware-design and verification practices before moving toward parallel execution, memory systems, and graphics-specific hardware.

## Current verified RTL blocks

The following blocks have passed directed self-checking simulation in GitHub Actions using Verilator:

| Block | Description | Evidence |
|---|---|---|
| AETHER ALU Lane v0.1 | Combinational 32-bit integer ALU | CI passed |
| Registered Execution Stage v0.1 | Synchronous one-operation result stage | CI passed |
| Register File v0.1 | 32 x 32-bit, 2 read ports, 1 write port; x0 hardwired zero | CI passed |
| Instruction Decoder v0.1 | Draft 32-bit register-register ALU decoder | CI passed |

The integrated Minimal Integer Datapath v0.1 connects the decoder, register file, and ALU; its directed testbench has passed in CI. A four-lane SIMD ALU has also been implemented and its dedicated CI test is pending.

**Latest verification workflow:**  
https://github.com/bridyzrrr/AETHER-GPU/actions

A passed directed simulation is evidence of the tested behavior only. It is not proof of complete functional correctness, synthesis quality, timing closure, FPGA operation, or silicon behavior.

## Architecture documents

- [ALU Lane v0.1](docs/architecture/ALU_LANE_V0_1.md)
- [Registered Execution Stage v0.1](docs/architecture/EXECUTION_STAGE_V0_1.md)
- [Register File v0.1](docs/architecture/REGISTER_FILE_V0_1.md)
- [Instruction Encoding v0.1 — experimental draft](docs/architecture/INSTRUCTION_ENCODING_V0_1.md)
- [Minimal Integer Datapath v0.1](docs/architecture/INTEGER_DATAPATH_V0_1.md)
- [Four-lane SIMD ALU v0.1](docs/architecture/SIMD4_ALU_V0_1.md)
- [Project status and engineering evidence](docs/PROJECT_STATUS.md)

## Mechanical concept model

The first editable card-level mechanical concept is available as an OpenSCAD parametric model:

- [AETHER-GPU Mechanical Concept v0.1 — OpenSCAD source](cad/openscad/aether_gpu_mechanical_v0_1.scad)
- [Mechanical concept specification and limitations](docs/mechanical/AETHER_GPU_MECHANICAL_CONCEPT_V0_1.md)

This is a visual/mechanical envelope with placeholder package, memory, power, connector, and cooling geometry. It is not a validated PCB, electrical design, thermal solution, or manufacturing package. See the specification before using any dimensions.

## AETHER-ET1 package concept

A separate editable package-stack model has been added:

- [AETHER-ET1 package concept — OpenSCAD source](cad/openscad/aether_et1_package_v0_1.scad)
- [Package concept specification and open decisions](docs/packaging/AETHER_ET1_PACKAGE_CONCEPT_V0_1.md)

The die, substrate, lid, and illustrative solder-ball field are placeholders. No signal-to-ball assignment exists yet; package selection must follow the chip-level I/O definition and a compatible fabrication / assembly route.

## AETHER-ET1 logical chip top

The current integer datapath is now exposed through a dedicated logical top-level wrapper:

- [RTL top module](rtl/aether_et1_top.sv)
- [Top-level verification testbench](verification/tb_aether_et1_top.sv)
- [Logical interface specification and physical-design limitations](docs/architecture/AETHER_ET1_LOGICAL_TOP_V0_1.md)

This is a testable RTL boundary, not a physical pad ring or complete GPU. Package balls remain unassigned until the physical I/O architecture and implementation flow are defined.

## Electrical and system architecture

- [AETHER-ET1 power architecture v0.1](docs/electrical/AETHER_ET1_POWER_ARCHITECTURE_V0_1.md) — conceptual power tree, sequencing, and verification gates; no released rail values yet.
- [AETHER-GPU system partition v0.1](docs/architecture/AETHER_GPU_SYSTEM_PARTITION_V0_1.md) — separates the RTL demonstrator, physical prototype, and long-term graphics card.

## Repository layout

- `rtl/` — synthesizable SystemVerilog design sources.
- `verification/` — self-checking testbenches.
- `docs/architecture/` — architecture and interface specifications.
- `.github/workflows/` — reproducible automated verification.

## Run a testbench locally

Install Verilator with timing support, then run the ALU testbench from the repository root:

```bash
verilator --binary --timing -Wall --Wno-fatal \
  --Mdir obj_dir \
  --top-module tb_aether_alu_lane \
  rtl/aether_alu_lane.sv \
  verification/tb_aether_alu_lane.sv

./obj_dir/Vtb_aether_alu_lane
```

The GitHub Actions workflow contains the build and run commands for all current testbenches.

## Project principles

- Develop original architecture and independently authored RTL.
- Use public technical knowledge without copying proprietary designs.
- Specify interfaces and behavior before integrating blocks.
- Verify each component before scaling it.
- Keep proposed targets separate from measured results.
- Preserve reproducible commands, logs, and reports.
- Prefer open tools and reproducible workflows where practical.

## Initial toolchain

| Tool | Role | Current evidence |
|---|---|---|
| SystemVerilog | RTL design | In use |
| Verilator | Simulation and lint exploration | CI simulation in use |
| Yosys | Logic synthesis | Planned; not yet run |
| SKY130 PDK | Initial ASIC research platform | Selected for investigation; setup not verified |
| OpenROAD | Physical design | Planned |
| KLayout | Layout inspection | Planned |
| SPICE | Transistor-level simulation | Planned |

## Long-term direction

The long-term ambition is to investigate an original GPU architecture and, if technically and financially feasible, a custom PCIe graphics card. This requires a complete graphics and compute architecture, parallel scheduling, memory hierarchy, external memory interface, physical interface, firmware, compiler, drivers, board design, and extensive validation.

No GPU performance, game compatibility, FPGA operation, ASIC fabrication, or silicon measurement claims are made at this stage.
