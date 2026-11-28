# AETHER-ET1 Power Architecture v0.1

**Status:** Architecture proposal only — no component values or power rails released for PCB use.

## 1. Design intent

AETHER-ET1 is currently a small RTL demonstrator. The power architecture must therefore be designed around the actual synthesized implementation and selected fabrication / prototype platform, not around the imagined power needs of a future gaming GPU.

The first silicon-learning target and a future graphics card are separate power problems:

- **AETHER-ET1 demonstrator:** low-complexity core, clock/reset, test access, and a limited set of I/O.
- **Future AETHER-GPU board:** host interface, memory subsystem, higher-current conversion, cooling, protection, and system-level power sequencing.

No TDP, input connector, regulator part number, rail voltage, current limit, or power budget is approved by this document.

## 2. Functional power-tree blocks

The conceptual power tree is:

```text
External regulated DC source (prototype-specific)
                 |
          Input protection
                 |
        +--------+---------+
        |                  |
   Core regulator     I/O regulator
        |                  |
   Core supply       I/O supply
        |                  |
   AETHER-ET1        Interface / test
        |
   Local decoupling

Separate branches, if required by the chosen platform:
- clock source / clock conditioning
- memory subsystem
- board management / monitoring
```

This is a block diagram, not a wiring instruction. The source voltage and all regulator choices must come from the selected board platform and component datasheets.

## 3. Required circuit blocks

| Block | Purpose | Design status |
|---|---|---|
| Input protection | Protect against reverse polarity, overcurrent, and transients | To be specified |
| Core regulator | Supply the digital core | Voltage/current TBD |
| I/O regulator | Supply selected I/O standard | Depends on foundry / FPGA / interface |
| Decoupling network | Control local supply impedance | Requires package + PDN analysis |
| Power-good monitor | Indicate valid rails | To be selected |
| Reset supervisor | Hold logic in reset until supplies and clock are valid | To be specified |
| Clock source | Provide a defined reference clock | Frequency TBD |
| Test access | Enable bring-up and debug | Interface TBD |
| Current / voltage measurement | Observe prototype behavior | Instrumentation TBD |

## 4. Sequencing and reset policy

The initial board-level policy should be:

1. External source is connected and input protection is active.
2. Regulators establish their outputs.
3. Power-good signals are checked against the selected devices' requirements.
4. Clock source becomes stable.
5. Reset is released synchronously inside the digital design.
6. Test / debug interface is enabled.

The exact rail order, delays, thresholds, and reset polarity must be derived from the selected regulator, clock, FPGA or ASIC, and I/O datasheets. Do not assume all rails can ramp simultaneously.

## 5. Power-integrity work required

Before schematic release, collect:

- Synthesized cell area and cell mix.
- Clock frequency target and estimated switching activity.
- Core and I/O voltage requirements from the chosen implementation platform.
- Package pin / ball map and power-ground allocation.
- Decoupling recommendations and impedance targets.
- Regulator efficiency and thermal data.
- Transient load estimates and measurement plan.

Then perform power estimation, PDN analysis, placement-aware decoupling review, and thermal checks.

## 6. Safety and prototype boundary

This document is for low-voltage electronic design planning and simulation. Any physical power circuitry, soldering, energized testing, or high-current supply work must be reviewed and supervised by a qualified adult / electronics professional. Do not connect an unreviewed prototype to mains power or a PC.

## 7. Release gates

- **Gate P0 — architecture:** block diagram and unknowns documented. (This document.)
- **Gate P1 — platform selected:** FPGA / ASIC / evaluation platform and datasheets identified.
- **Gate P2 — budgets calculated:** rail voltages, current estimates, sequencing, and thermal estimates documented.
- **Gate P3 — schematic reviewed:** complete schematic and ERC clean.
- **Gate P4 — board verified:** PCB DRC, assembly review, and safe bring-up procedure approved.

Current evidence: **P0 only**.
