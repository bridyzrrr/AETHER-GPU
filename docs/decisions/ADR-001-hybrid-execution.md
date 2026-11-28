# ADR-001: Hybrid SIMD/SIMT Execution Model

- **Status:** Accepted as initial design direction
- **Date:** 2026-11-28
- **Decision owner:** AETHER-GPU project
- **Scope:** Compute and shader execution architecture

## Context

AETHER-GPU targets balanced performance across rasterization, ray tracing, and general-purpose computation.

A purely SIMD-oriented design may provide a relatively explicit vector execution model but can make thread-oriented programming and divergent control flow less convenient.

A SIMT-oriented design provides a thread-based programming model and group scheduling, while relying on parallel execution hardware to process multiple threads.

## Decision

Adopt a Hybrid SIMD/SIMT model.

The initial proposal consists of:

- 32-thread logical warps.
- SIMD execution lanes.
- Shared warp instruction control.
- Per-lane data processing.
- Active-lane masks.
- Hardware-managed warp scheduling.
- A reconvergence mechanism to be specified.

## Rationale

The hybrid approach is intended to provide:

- Thread-oriented execution.
- Explicit parallel datapath organization.
- Support for shader workloads.
- A scalable execution model.
- Opportunities for latency hiding.

## Consequences

The architecture must define:

- Warp state.
- Lane state.
- Active-mask semantics.
- Divergence behavior.
- Reconvergence behavior.
- Scheduling policy.
- Register allocation.
- Execution dependencies.

The selected design must be evaluated against alternative configurations using reproducible simulation and synthesis experiments.

## Validation Requirements

This decision will be reviewed after:

1. The initial ALU and register file are integrated.
2. A basic instruction decoder is functional.
3. A first warp execution prototype exists.
4. Divergence and scheduling tests are available.
5. Synthesis and resource estimates can be compared.

The 32-thread warp width remains a proposal until validated.
