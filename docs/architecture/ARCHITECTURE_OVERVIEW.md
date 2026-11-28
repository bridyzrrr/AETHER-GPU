# AETHER-GPU Architecture Overview

**Document ID:** AETHER-ARCH-001  
**Version:** 0.1.0  
**Status:** Proposed Architecture  
**Project:** AETHER-GPU  
**Architecture Model:** Hybrid SIMD/SIMT  
**Primary Design Objective:** Balanced Graphics and Compute Performance

---

## 1. Introduction

AETHER-GPU is an independent graphics processor architecture research and hardware development project.

Its objective is to design, simulate, verify, and eventually prototype an original GPU architecture, progressing from instruction-set design and execution units to memory systems, graphics processing, physical implementation, and a custom graphics card.

The architecture is intended to support three major workloads:

1. Rasterization-based graphics rendering.
2. Hardware-assisted ray tracing.
3. General-purpose parallel computation.

The project follows a hybrid development strategy: original hardware architecture and RTL are developed independently, while commercial FPGA platforms and other available components are used for prototyping and validation.

This document defines the proposed high-level architecture. It does not describe a completed or physically validated GPU.

## 2. Architectural Design Principles

AETHER-GPU follows these principles:

- **Balanced performance:** Avoid optimizing the architecture for a single workload at the expense of the others.
- **Scalability:** Design components that can be replicated or expanded after individual validation.
- **Modularity:** Separate execution, scheduling, memory, graphics, and interface subsystems.
- **Verifiability:** Every hardware module must have a defined specification and corresponding verification strategy.
- **Efficiency:** Consider throughput, latency, area, power consumption, and memory bandwidth together.
- **Original implementation:** Develop independent architectural decisions and RTL based on public technical knowledge.
- **Reproducibility:** Document tools, configurations, measurements, and simulation results.

## 3. High-Level Architecture

The proposed GPU consists of the following major subsystems:

| Subsystem | Primary responsibility |
|---|---|
| AETHER Command Processor | Command processing and workload dispatch |
| AETHER Scheduler | Scheduling and execution resource allocation |
| AETHER Compute Architecture | Parallel shader and compute execution |
| AETHER Matrix Engine | Accelerated matrix operations |
| AETHER Raster Engine | Primitive and rasterization processing |
| AETHER Texture Engine | Texture addressing, sampling, and filtering |
| AETHER Ray Engine | Acceleration of ray traversal and intersection operations |
| AETHER Memory Fabric | Internal data movement and memory access |
| AETHER Display Engine | Framebuffer output and display management |
| AETHER External Interface | Host communication and external connectivity |

These are logical architectural blocks. Their final physical organization, replication count, and interconnection topology remain open design decisions.

## 4. Execution Model: Hybrid SIMD/SIMT

### 4.1. Overview

AETHER-GPU adopts a proposed Hybrid SIMD/SIMT execution model.

SIMT provides a thread-oriented programming and scheduling model. SIMD provides the underlying parallel execution mechanism through multiple processing lanes.

A group of threads executes a shared instruction stream while individual lanes operate on different data elements.

### 4.2. Warp Organization

The initial architectural proposal uses a warp width of 32 threads.

A warp contains:

- One logical instruction stream.
- 32 logical execution lanes.
- An active-lane mask.
- Per-thread architectural state.
- Scheduling and execution status.

The warp width is a configurable architectural proposal and has not yet been validated against area, timing, or workload measurements.

### 4.3. Active-Lane Mask

The active-lane mask determines which threads participate in a given instruction.

This mechanism is required to support conditional execution and divergent control flow.

The initial design will investigate:

- Predicate-based execution.
- Branch divergence detection.
- Active-lane tracking.
- Warp reconvergence.
- Correct handling of inactive lanes.

The reconvergence mechanism remains to be specified.

### 4.4. Warp Scheduling

The proposed scheduler selects eligible warps for execution.

Its responsibilities include:

- Tracking warp readiness.
- Selecting executable instructions.
- Handling execution dependencies.
- Avoiding unnecessary pipeline stalls.
- Switching between ready warps when execution resources are available.

The initial implementation will prioritize correctness and a simple scheduling policy before introducing advanced scheduling optimizations.

### 4.5. Latency Hiding

AETHER-GPU will investigate hardware-managed latency hiding.

When one warp is waiting for an operation to complete, another ready warp may use the available execution resources.

The effectiveness of this approach will depend on register capacity, the number of resident warps, execution latency, and memory behavior.

## 5. Compute Architecture

### 5.1. Execution Lanes

The initial compute architecture will use 32-bit integer execution lanes.

The first RTL implementation is the AETHER ALU Lane.

Its initial operations include:

- Addition and subtraction.
- Bitwise AND, OR, and XOR.
- Logical and arithmetic shifts.
- Signed and unsigned comparisons.

Floating-point support will be developed as a separate architectural milestone.

### 5.2. Register Architecture

The proposed initial register-file experiment uses:

- 32-bit registers.
- Two read ports.
- One write port.
- A zero-register convention for R0.

This is an initial implementation proposal, not a final architectural commitment.

Register-file capacity, banking, access latency, and physical implementation will be evaluated as the design evolves.

### 5.3. Execution Pipeline

The proposed pipeline will be developed incrementally.

Initial logical stages:

1. Instruction Fetch.
2. Instruction Decode.
3. Operand Read.
4. Execute.
5. Writeback.

Pipeline depth, forwarding, hazard handling, and timing will be determined through RTL development and verification.

## 6. Memory Architecture

AETHER-GPU will use a hierarchical memory architecture.

The proposed logical hierarchy includes:

1. Per-thread architectural registers.
2. Execution-unit local storage.
3. Shared local memory.
4. L1 cache.
5. L2 cache.
6. External graphics memory.

The exact cache sizes, associativity, banking, replacement policies, and coherence requirements are not yet defined.

### 6.1. External Memory Target

The long-term graphics card target is:

- 24 GB GDDR7.
- 384-bit memory interface.

These are project targets, not validated implementation specifications.

A functional GDDR7 implementation requires a compatible memory controller, PHY, package design, signal-integrity analysis, timing validation, and suitable memory components.

The FPGA prototype will initially use memory resources supported by its selected development platform.

## 7. Graphics Processing Architecture

The graphics subsystem is divided into independently verifiable stages.

### 7.1. Rasterization

The proposed rasterization pipeline includes:

1. Vertex processing.
2. Primitive assembly.
3. Primitive setup.
4. Rasterization.
5. Fragment processing.
6. Depth and stencil operations.
7. Framebuffer output.

### 7.2. Texture Processing

The texture subsystem will investigate:

- Texture addressing.
- Texture formats.
- Sampling.
- Filtering.
- Cache integration.

### 7.3. Ray Tracing

The proposed ray subsystem will investigate hardware acceleration for:

- Ray generation support.
- Bounding Volume Hierarchy traversal.
- Ray-box intersection.
- Ray-triangle intersection.
- Shader integration.

The first implementation will prioritize a limited, independently testable traversal and intersection engine.

Full commercial ray-tracing API compatibility is outside the scope of this initial specification.

## 8. Matrix Processing

AETHER-GPU will investigate a specialized matrix-processing subsystem.

Its purpose is to accelerate suitable parallel matrix workloads without preventing the general-purpose compute architecture from handling other operations.

The implementation will require decisions about:

- Supported numerical formats.
- Accumulation precision.
- Matrix tile dimensions.
- Data movement.
- Register and shared-memory integration.
- Throughput and area trade-offs.

No matrix throughput target is considered validated at this stage.

## 9. Command Processing and Scheduling

The command processor receives work from the host software stack and dispatches workloads to the appropriate GPU subsystems.

The proposed responsibilities include:

- Command decoding.
- Workload dispatch.
- Resource allocation.
- Execution synchronization.
- Completion reporting.

The hardware/software command interface will be specified after the initial execution architecture is functional.

## 10. External Interfaces

The eventual graphics card is intended to communicate with a host computer through PCI Express.

The final PCIe generation, lane configuration, controller implementation, and physical interface are not yet selected.

The display subsystem will also require a separate interface specification.

These decisions depend on the eventual ASIC implementation and available interface IP.

## 11. Physical Implementation Strategy

The physical development process will investigate:

1. RTL design.
2. Functional simulation.
3. RTL verification.
4. Logic synthesis.
5. Timing and area estimation.
6. Floorplanning.
7. Physical design.
8. Package and interface planning.
9. ASIC fabrication feasibility.
10. PCB and board-level integration.

An FPGA prototype will be used to validate selected architectural components before considering custom silicon.

A custom ASIC is a long-term research objective and is not implied by successful simulation or FPGA implementation.

## 12. Verification Strategy

Each subsystem must have independent verification criteria.

The initial verification stages are:

- Unit-level functional testing.
- Directed test cases.
- Edge-case testing.
- Randomized testing where appropriate.
- Integration testing.
- Synthesis checks.
- FPGA validation.

Every reported result must identify its verification level.

The project will distinguish between:

- Proposed.
- Implemented.
- Simulated.
- Verified in simulation.
- Synthesized.
- FPGA tested.
- ASIC fabricated and tested.

## 13. Initial Architectural Parameters

| Parameter | Proposed value | Status |
|---|---:|---|
| Execution model | Hybrid SIMD/SIMT | Selected |
| Warp width | 32 threads | Proposed |
| Logical lanes per warp | 32 | Proposed |
| Integer datapath | 32-bit | Initial RTL target |
| Register-file ports | 2R/1W | Proposed |
| External memory capacity | 24 GB | Long-term target |
| External memory type | GDDR7 | Long-term target |
| Memory interface width | 384-bit | Long-term target |
| Compute-unit count | TBD | Not validated |
| Clock frequency | TBD | Not validated |
| Cache capacities | TBD | Not validated |
| Power envelope | TBD | Not validated |
| Die area | TBD | Not validated |

## 14. Current Development Milestones

### Milestone 1 — Execution Foundation

- AETHER ALU Lane.
- Register File.
- Instruction decoder.
- Basic execution pipeline.
- Unit verification.

### Milestone 2 — Parallel Execution

- Initial ISA specification.
- Warp organization.
- Warp scheduler.
- Active-lane masks.
- Divergence handling.

### Milestone 3 — Memory System

- Local storage.
- Register-file optimization.
- Cache architecture.
- Memory controller research.

### Milestone 4 — Graphics and Compute

- Rasterization.
- Texture processing.
- Matrix processing.
- Ray traversal experiments.

### Milestone 5 — FPGA Prototype

- Platform selection.
- Synthesis.
- Timing analysis.
- Hardware testing.

### Milestone 6 — Physical and Board Research

- ASIC feasibility.
- Floorplanning.
- Package research.
- PCIe interface.
- PCB architecture.
- Power and cooling.

## 15. Open Architectural Questions

The following questions require research and experimental evaluation:

1. Which warp scheduling policy offers the best balance of simplicity and throughput?
2. How should divergent warps reconverge?
3. Should integer and floating-point execution share resources?
4. How should execution lanes access the register file?
5. What memory hierarchy provides a reasonable area and latency trade-off?
6. Which graphics pipeline stages should use dedicated hardware?
7. Which ray-tracing operations justify dedicated acceleration?
8. How should the internal interconnect scale across multiple compute units?
9. What FPGA resources are required for the first complete prototype?
10. Which ASIC process and physical implementation strategy are realistic?

## 16. Engineering Status

This document describes a proposed architecture.

It does not claim that a complete GPU, ASIC, graphics card, driver, or commercial game-compatible implementation currently exists.

All architectural parameters must be reviewed against simulation results, synthesis reports, timing analysis, and physical implementation constraints.

**AETHER-GPU — Independent GPU Architecture & Hardware Research.**
