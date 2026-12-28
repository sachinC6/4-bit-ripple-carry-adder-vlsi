# 4-Bit Ripple Carry Adder – VLSI Design

![Project Status](https://img.shields.io/badge/Project-In%20Progress-orange)
![Domain](https://img.shields.io/badge/Domain-VLSI%20Design-blue)
![Focus](https://img.shields.io/badge/Focus-CMOS%20Design-green)

## Overview

This project focuses on the design and implementation of a **4-Bit Ripple Carry Adder (RCA)** as part of a VLSI Design Internship.

A Ripple Carry Adder is a digital combinational circuit that performs binary addition using multiple full-adder stages connected in series. The carry output of each stage is passed to the next stage.

The project explores the design process from fundamental CMOS concepts to circuit simulation, delay analysis, physical layout and fault testing.

## Project Objectives

- Understand the working principle of half adders and full adders.
- Study CMOS-based digital circuit implementation.
- Design a 1-bit full-adder circuit.
- Develop a 4-bit Ripple Carry Adder using four full-adder stages.
- Simulate and verify circuit functionality.
- Study carry propagation and propagation delay.
- Explore stick diagrams and physical layout.
- Perform basic fault-testing analysis.

## Block Diagram

```text
             A3 B3       A2 B2       A1 B1       A0 B0
               |           |           |           |
Cin --------> [FA 0] ----> [FA 1] ----> [FA 2] ----> [FA 3]
               |           |           |           |
              S0          S1          S2          S3
                                                       |
                                                      Cout
```

*Conceptual representation of four cascaded full-adder stages. Carry propagates from the least significant bit to the most significant bit.*

## Working Principle

The 4-bit Ripple Carry Adder consists of four full adders.

For each stage:

**Sum equation:**

`S = A XOR B XOR Cin`

**Carry equation:**

`Cout = (A AND B) OR (Cin AND (A XOR B))`

The carry output from one full-adder stage becomes the carry input of the next stage.

The final output consists of four sum bits and one carry-out bit.

## Project Development Flow

1. Study of IC technology and MOS fundamentals.
2. CMOS circuit design and layout fundamentals.
3. Full-adder and gate-level circuit design.
4. 1-bit full-adder schematic and simulation.
5. 4-bit Ripple Carry Adder implementation.
6. Functional verification and delay analysis.
7. Stick diagram and physical layout.
8. Fault testing and final documentation.

## Tools and Technologies

*Tools will be updated after confirmation during the internship.*

- Circuit design and simulation tools: To be decided.
- Layout design tools: To be decided.
- Documentation: Markdown and GitHub.

## Repository Structure

```text
4-bit-ripple-carry-adder-vlsi/
│
├── docs/
│   └── design-flow.md
│
├── theory/
│   └── ripple-counter.md
│
├── schematics/
├── simulation/
├── delay-analysis/
├── layout/
├── fault-testing/
│
└── README.md
```

## Expected Outcomes

- Functional 1-bit full-adder design.
- 4-bit Ripple Carry Adder circuit.
- Verified simulation results.
- Propagation-delay observations.
- Stick diagram and physical layout.
- Fault-testing documentation.

## Project Status

**Currently in progress.**

Implementation details, circuit diagrams, simulation waveforms, layout images and test results will be added as the project progresses.

## Author

**Sachin Chandra**

Electronics Engineering Student | VLSI & Digital Design Enthusiast

GitHub: [@sachinC6](https://github.com/sachinC6)

---

*This repository documents my learning and implementation journey in VLSI Design.*
