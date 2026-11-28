# AETHER-ET1 Package Concept v0.1

**Status:** Proposed mechanical concept; not a selected manufacturing package  
**Editable source:** `cad/openscad/aether_et1_package_v0_1.scad`

## 1. Purpose

This artifact defines a first visual package stack for the AETHER-ET1 experimental chip. It is intended to help coordinate the die, package body, substrate, external interconnect concept, and future board-level placement.

It does **not** establish a foundry-approved package, a real ball map, an electrical pinout, or a package that can currently be ordered.

## 2. Parametric geometry assumptions

| Parameter | Initial model value | Evidence |
|---|---:|---|
| Package body | 18 × 18 mm | Visual placeholder |
| Substrate thickness | 1.0 mm | Visual placeholder |
| Die | 8 × 8 × 0.35 mm | Visual placeholder |
| Lid | 14 × 14 × 0.8 mm | Visual placeholder |
| Interconnect pattern | 10 × 10 illustrative ball field | Not an electrical map |
| Ball pitch / diameter | 1.0 / 0.55 mm | Visual placeholder |

These dimensions are deliberately editable. They are not derived from a SKY130 die estimate, package vendor capability, signal-integrity analysis, thermal analysis, or a fabrication quote.

## 3. Stack concept

From top to bottom, the model depicts:

1. Optional metal lid / heat-spreader placeholder.
2. Silicon die placeholder.
3. Die-attach layer placeholder.
4. Package substrate placeholder with decorative edge traces.
5. Illustrative solder-ball field.

The model can display an exploded stack by setting `exploded = true`.

## 4. Why there is no ball map yet

The current RTL work contains a small integer datapath and SIMD experiments. It does not yet define a complete chip top-level with external memory, host interface, clock/reset strategy, test access, power domains, or physical I/O constraints.

Assigning signal names to package balls now would create false engineering certainty. The correct order is:

1. Define the AETHER-ET1 chip-level top module and its external interfaces.
2. Separate power, ground, clock, reset, test, and functional signals.
3. Establish I/O voltage and electrical standards from the chosen implementation flow.
4. Select a real package and assembly route compatible with the shuttle / fabrication service.
5. Generate a pin/ball assignment and package constraints.
6. Validate board footprint, escape routing, decoupling, and thermal path.

## 5. Open decisions

- Whether the first physical demonstrator should use a packaged ASIC, an FPGA, or remain an RTL-only prototype.
- Actual die dimensions and pad-ring requirements after synthesis and physical design.
- Wire-bond versus flip-chip assembly, or another packaging route.
- Package outline, substrate layers, ball count, pitch, ball metallurgy, and assembly rules.
- Thermal interface material, lid attachment, and heat-spreader requirements.
- Package vendor / shuttle compatibility, cost, lead time, and test access.

## 6. Evidence level

**Specified:** editable mechanical stack concept.  
**Not yet performed:** RTL top-level I/O definition, synthesis-based die estimation, package selection, pin assignment, SI/PI analysis, thermal analysis, footprint validation, DRC, assembly review, or fabrication.

Do not use this model to order a PCB or package.
