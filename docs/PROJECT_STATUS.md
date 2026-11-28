# AETHER-GPU — Project History and Current Status

**Document ID:** AETHER-PM-001  
**Revision:** 0.1.0  
**Last updated:** 2026-11-28  
**Project:** AETHER-GPU  
**Status:** Early Architecture Research and RTL Development

## 1. Project Vision

AETHER-GPU is an independent GPU architecture and hardware research project.

The long-term ambition is to develop an original graphics processor architecture and, if technically and financially feasible, progress toward a personal-use graphics card that can be installed in a PC.

The intended workload balance includes:

- Rasterization graphics.
- Ray tracing.
- General-purpose parallel computation.

The project is also intended to become a reproducible engineering portfolio for future university applications and research opportunities.

All technical documentation in this repository is written in English.

## 2. Project Configuration and Main Decisions

| Item | Decision | Status |
|---|---|---|
| Project name | AETHER-GPU | Established |
| Repository | Public GitHub repository | Established |
| Development strategy | Hybrid: original architecture and commercial prototyping platforms | Selected |
| Overall priority | Both: original architecture and eventual usable personal graphics card | Selected |
| Execution model | Hybrid SIMD/SIMT | Selected as initial direction |
| Workload objective | Balanced graphics and compute | Selected |
| Initial ASIC research platform | SkyWater SKY130 | Selected for investigation |
| Future budget ceiling | USD 20,000 | Planning constraint |

## 3. Long-Term Hardware Targets

The following are long-term goals, not validated specifications:

- 24 GB GDDR7 graphics memory.
- 384-bit memory interface.
- Balanced rasterization, ray tracing, and general-purpose compute.
- Original instruction set and execution architecture.
- Custom silicon and package research.
- Custom PCIe graphics board.

No final clock frequency, die area, power consumption, performance, or game compatibility has been demonstrated.

## 4. High-Level GPU Architecture

The proposed logical architecture includes:

1. AETHER Command Processor.
2. AETHER Scheduler.
3. AETHER Shader and Compute Architecture.
4. AETHER Matrix Engine.
5. AETHER Raster Engine.
6. AETHER Texture Engine.
7. AETHER Ray Engine.
8. AETHER Memory Fabric.
9. AETHER Display Engine.
10. AETHER External Interface.

These are proposed architectural blocks, not completed hardware.

## 5. Hybrid SIMD/SIMT Execution Model

The initial execution architecture combines:

- SIMT-style logical thread groups.
- SIMD-style parallel execution lanes.
- Active-lane masks.
- Hardware warp scheduling.
- Divergence handling.
- Reconvergence mechanisms to be specified.

An initial warp width of 32 threads was proposed.

This parameter remains subject to simulation, synthesis, and workload evaluation.

## 6. Repository Setup

The public repository was created:

https://github.com/bridyzrrr/AETHER-GPU

The initial organization includes:

- `rtl/` — hardware RTL.
- `verification/` — testbenches.
- `docs/architecture/` — architecture specifications.
- `README.md` — project entry point.

An accidental nested directory named `aether-gpu-starter-v0.1/` was removed after its useful files were placed in the main repository structure.

The repository has been organized through GitHub's web interface.

## 7. Existing RTL Work: AETHER ALU Lane v0.1

The first execution component is a combinational 32-bit integer ALU.

Verified repository files:

- `rtl/aether_alu_lane.sv`
- `verification/tb_aether_alu_lane.sv`
- `docs/architecture/ALU_LANE_V0_1.md`

The ALU defines:

- ADD.
- SUB.
- AND.
- OR.
- XOR.
- SLL.
- SRL.
- SRA.
- SLT.
- SLTU.
- Invalid opcode reporting.
- Result-valid signaling.

The testbench includes directed functional checks for the operations and invalid inputs.

**Current evidence status:** RTL and directed testbench passed in GitHub Actions with Verilator. See the RTL Verification workflow history.

## 8. Previous Exploratory Simulations

Earlier project discussions included these Python experiments:

- `sim_aether_4090.py` — tiled matrix multiplication and bottleneck exploration.
- `sim_aether_v2.py` — expanded cache-oriented simulation.
- `render_aether.py` — tile/framebuffer rendering experiment.
- `aether_frame.ppm` — generated rendering output.

These are exploratory software models, not physical GPU benchmarks.

Their current presence in this repository has not been verified.

## 9. AETHER-ET1: Experimental Silicon

AETHER-ET1 is the proposed first small experimental chip within AETHER-GPU.

Its purpose is to establish a learning and validation path from transistor-level circuits to RTL, synthesis, physical implementation, and potentially a small research fabrication run.

It is not a complete GPU and is not intended to run games.

Proposed incremental contents:

1. CMOS logic experiments.
2. Basic combinational circuits.
3. ALU and supporting control logic.
4. Register storage.
5. Reduced execution datapath.
6. Debug and test interfaces.

Final chip contents, package, pinout, die dimensions, timing, and power remain open.

## 10. SKY130 Research Platform

SkyWater SKY130 was selected as the initial process platform to investigate.

The initial standard-cell library candidate is `sky130_fd_sc_hd`.

The nominal library supply is 1.8 V, subject to the selected PDK version, models, and operating conditions.

The first transistor-level learning circuit is a CMOS inverter consisting of:

- One PMOS transistor.
- One NMOS transistor.
- A shared input.
- An output node.
- Supply and ground connections.

A simplified educational SPICE model was drafted during project discussions. It is not an official SKY130 model and has not been verified as a repository artifact.

The following remain pending:

- SKY130 PDK setup.
- Simulation with official SKY130 device models.
- CMOS inverter verification.
- NAND and NOR transistor-level circuits.
- One-bit adder.
- Synthesis against the selected SKY130 library.
- Physical implementation.

## 11. PCB and Graphics Card Research

The future board-level architecture will investigate:

- GPU die and package.
- External graphics memory.
- PCI Express.
- Power delivery and voltage regulation.
- Clocking and reset.
- Display interfaces.
- PCB stack-up.
- Signal integrity.
- Cooling and mechanical design.
- Firmware.
- Compiler and runtime.
- GPU drivers.

The final PCB cannot be frozen until the chip's package, pinout, electrical interfaces, power domains, memory PHY, and timing requirements are defined.

The 24 GB GDDR7 and 384-bit targets remain long-term research goals.

## 12. Development Tools

The proposed toolchain includes:

| Tool | Purpose |
|---|---|
| SystemVerilog | RTL design |
| Verilator | RTL simulation and linting |
| Yosys | Logic synthesis |
| SKY130 PDK | Initial ASIC research |
| OpenROAD | Physical design |
| KLayout | Layout inspection |
| SPICE | Transistor-level simulation |
| KiCad | Future PCB design |

Tool versions and actual execution results must be recorded as the workflow is established.

## 13. Current Evidence Status

| Component | Status |
|---|---|
| Public GitHub repository | Created |
| Initial repository organization | Established |
| Hybrid SIMD/SIMT decision | Selected |
| High-level GPU architecture | Proposed |
| ALU microarchitecture | Documented |
| ALU RTL | Implemented; directed simulation passed |
| ALU testbench | Passed in GitHub Actions / Verilator |
| CMOS inverter | Proposed; repository artifact and official-model verification pending |
| SKY130 PDK installation | Not verified |
| SKY130 synthesis | Not started |
| Physical floorplan | Not started |
| FPGA prototype | Not started |
| Custom ASIC fabrication | Long-term objective |
| Custom graphics card PCB | Research only |
| Working graphics card | Not built |

## 14. Registered Execution Stage v0.1

The next RTL block is a single-issue, one-operation-per-cycle registered wrapper around the combinational ALU.

Repository files:
- `rtl/aether_execution_stage.sv`
- `verification/tb_aether_execution_stage.sv`
- `docs/architecture/EXECUTION_STAGE_V0_1.md`

The stage uses an active-low synchronous reset, samples one operation per rising clock edge, and registers the ALU result and status outputs. It has no stall, flush, backpressure, instruction decode, or architectural register file.

**Evidence status:** RTL and directed testbench passed in GitHub Actions with Verilator (run 46167321337). The block is verified at RTL simulation level; synthesis and hardware testing remain pending.

## 15. Next Development Milestones

### Milestone 1 — Verify Existing ALU

- Install or access Verilator.
- Run the existing testbench.
- Record the tool version.
- Save the exact command and output.
- Fix any failures.
- Add boundary tests.

### Milestone 2 — CMOS Fundamentals

- Study NMOS and PMOS operation.
- Simulate a CMOS inverter.
- Configure official SKY130 device models.
- Investigate NAND and NOR gates.
- Build a one-bit adder.

### Milestone 3 — AETHER-ET1 RTL

- Define the reduced chip architecture.
- Integrate the ALU with sequential logic.
- Add register storage.
- Add control logic.
- Develop a verification plan.

### Milestone 4 — SKY130 Physical Design

- Configure the PDK.
- Synthesize verified RTL.
- Review cell statistics and timing.
- Perform floorplanning and placement.
- Investigate clock distribution and routing.
- Run applicable DRC and LVS checks.

### Milestone 5 — FPGA and Board Prototyping

- Evaluate an appropriate FPGA platform.
- Validate the architecture in hardware.
- Develop a separate experimental board.
- Research the eventual custom graphics board.

## 16. Engineering Evidence Policy

Every result must be classified correctly:

- **Proposed:** design idea or target.
- **Specified:** behavior and requirements documented.
- **Implemented:** source code or RTL exists.
- **Simulated:** simulation actually executed.
- **Verified:** defined tests passed and evidence was recorded.
- **Synthesized:** synthesis completed and reports were saved.
- **FPGA tested:** design programmed and tested on physical FPGA hardware.
- **Silicon tested:** fabricated silicon was measured and results recorded.

No result may be promoted to a higher evidence level without supporting artifacts.

---

**AETHER-GPU — Independent GPU Architecture & Hardware Research**

**Current focus:** Verify the existing ALU and establish the first reproducible SKY130 transistor-to-layout workflow.


## 17. AETHER Register File v0.1

Repository files:
- `rtl/aether_register_file.sv`
- `verification/tb_aether_register_file.sv`
- `docs/architecture/REGISTER_FILE_V0_1.md`

The initial register file contains 32 logical 32-bit registers, two asynchronous read ports, and one synchronous write port. Register x0 is hardwired to zero and ignores writes. The initial implementation clears writable registers on synchronous active-low reset.

**Evidence status:** RTL, testbench, and specification are committed. The dedicated Verilator build and run step passed in GitHub Actions run 46167579509.

## 18. RTL Verification Automation

The GitHub Actions workflow `.github/workflows/alu-verification.yml` now runs three self-checking Verilator testbenches:
1. AETHER ALU Lane.
2. AETHER Registered Execution Stage.
3. AETHER Register File.

Latest run: https://github.com/bridyzrrr/AETHER-GPU/actions/runs/46167579509

The ALU and registered execution stage have passed in a previous completed workflow run. Register File verification is pending the latest run.

## 19. Updated Engineering Priorities

1. Complete and record the Register File CI result.
2. Specify the initial instruction encoding and decode/control contract.
3. Integrate a minimal register-read → ALU → writeback datapath.
4. Add program-counter and instruction-fetch research blocks only after the instruction format is stable.
5. Add lint, synthesis, and reproducible reports before physical-design claims.
6. Establish a separate transistor-level SKY130 workflow with official PDK models.


## 20. AETHER Instruction Decoder v0.1

Repository files:
- `rtl/aether_instruction_decoder.sv`
- `verification/tb_aether_instruction_decoder.sv`
- `docs/architecture/INSTRUCTION_ENCODING_V0_1.md`

An experimental fixed-width 32-bit register-register ALU instruction format has been documented. The decoder recognizes the initial ALU function codes, extracts rd/rs1/rs2, rejects unsupported major opcodes, rejects nonzero reserved bits, and suppresses writes to x0.

**Evidence status:** RTL and directed testbench passed in GitHub Actions run 46167674496. The instruction encoding remains a draft and is not a finalized ISA.

## 21. AETHER Minimal Integer Datapath v0.1

Repository files:
- `rtl/aether_integer_datapath.sv`
- `verification/tb_aether_integer_datapath.sv`
- `docs/architecture/INTEGER_DATAPATH_V0_1.md`

The first integrated path connects instruction decode, two register-file read ports, the ALU, and synchronous register writeback. A dedicated debug write port is included for early bring-up and verification and currently has priority over architectural writeback.

**Evidence status:** RTL, testbench, and specification passed the integrated Verilator workflow in GitHub Actions run 46167787768.

## 22. Current RTL Verification Matrix

| Block | RTL | Directed Verilator CI |
|---|---|---|
| ALU Lane | Implemented | Passed |
| Registered Execution Stage | Implemented | Passed |
| Register File | Implemented | Passed |
| Instruction Decoder | Implemented | Passed |
| Minimal Integer Datapath | Implemented | Pending latest CI run |

Latest integrated workflow: https://github.com/bridyzrrr/AETHER-GPU/actions/runs/46167787768


## 23. AETHER Four-lane SIMD ALU v0.1

Repository files:
- `rtl/aether_simd4_alu.sv`
- `verification/tb_aether_simd4_alu.sv`
- `docs/architecture/SIMD4_ALU_V0_1.md`

Four scalar ALUs are instantiated in parallel with a shared opcode and independent operands and lane enables. The design supports a four-bit execution mask and per-lane valid/illegal status.

**Evidence status:** RTL, testbench, and specification are committed. A dedicated Verilator build/run step has been added to CI. The latest SIMD-enabled workflow must pass before this block is marked verified.

## 24. Updated RTL Verification Matrix

| Block | Directed Verilator CI |
|---|---|
| ALU Lane | Passed |
| Registered Execution Stage | Passed |
| Register File | Passed |
| Instruction Decoder | Passed |
| Minimal Integer Datapath | Passed |
| Four-lane SIMD ALU | Pending latest CI |

The integrated integer datapath passed in GitHub Actions run 46167787768:
https://github.com/bridyzrrr/AETHER-GPU/actions/runs/46167787768

Latest SIMD-enabled workflow:
https://github.com/bridyzrrr/AETHER-GPU/actions
