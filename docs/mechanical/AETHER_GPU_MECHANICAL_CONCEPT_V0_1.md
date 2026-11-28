# AETHER-GPU Mechanical Concept v0.1

**Status:** Proposed / editable concept model  
**Source:** `cad/openscad/aether_gpu_mechanical_v0_1.scad`  
**Format:** OpenSCAD parametric source (export to STL from OpenSCAD)

## Purpose

This model establishes a first shared mechanical envelope for the AETHER-GPU project: a PCIe-style add-in card, a central AETHER-ET1 package placeholder, memory and power-component placeholders, a dual-fan shroud, a simplified heatsink, and an optional backplate.

It is intended for early visualization and mechanical-layout discussions. It is **not** a PCB design, electrical pinout, thermal simulation, or manufacturing package.

## Initial visual envelope

| Parameter | Initial value | Status |
|---|---:|---|
| PCB outline | 180 × 100 mm | Placeholder |
| PCB thickness | 1.6 mm | Common concept assumption; unvalidated |
| Corner radius | 4 mm | Placeholder |
| Main package body | 28 × 28 mm | Placeholder only |
| Fan diameter | 58 mm | Placeholder |
| Cooling concept | Dual axial fans + fin stack | Concept only |
| Expansion interface | PCIe-style edge contact | Visual placeholder only |

All dimensions are editable at the top of the OpenSCAD file. These values must not be treated as final card dimensions or manufacturing constraints.

## Model contents

- Rounded PCB envelope and four mounting-hole placeholders.
- Simplified PCIe edge-contact strip and rear I/O bracket.
- Central AETHER-ET1 package placeholder.
- Four memory-package placeholders.
- VRM and miscellaneous component placeholders.
- Dual-fan shroud and simplified fin-stack heatsink.
- Optional backplate and exploded cooler display.

## How to open and edit

1. Install OpenSCAD.
2. Open `aether_gpu_mechanical_v0_1.scad`.
3. Change the parameters in the first section.
4. Press **F5** for preview or **F6** for a full render.
5. Export STL from the File menu when a mesh is needed.

For a lightweight first pass, keep the model in preview mode and avoid excessive facet counts.

## Engineering limitations and next gates

Before this concept can become a manufacturable board, the project must define and verify:

1. Actual chip package outline, substrate, ball map, keep-outs, and mounting constraints.
2. Memory technology, package dimensions, routing topology, and placement rules.
3. PCIe electrical generation, lane count, connector geometry, and mechanical compliance.
4. Power-input architecture, current budget, VRM topology, and thermal limits.
5. PCB layer stack-up, copper weights, impedance constraints, and routing.
6. Cooler contact pressure, heatsink mass, airflow, fan curves, and thermal measurements.
7. Mechanical clearance, bracket standard, enclosure compatibility, and manufacturability.

No electrical or performance specifications are implied by this model. In particular, the placeholder package and memory blocks do not establish a working GPU or a valid pinout.

## Evidence level

This deliverable is **Specified** as a parametric mechanical concept. It has not yet been exported, dimensionally inspected against a standard, assembled, simulated thermally, or validated for manufacturing.
