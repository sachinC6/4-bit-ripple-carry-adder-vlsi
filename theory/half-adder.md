# 1-Bit Half Adder – Theory and Design

## 1. Introduction

A Half Adder is a combinational digital circuit that performs the addition of two single-bit binary inputs.

It has two inputs:

- A – First binary input
- B – Second binary input

It produces two outputs:

- Sum (S) – Result of binary addition
- Carry (C) – Carry generated during addition

A Half Adder is a fundamental building block in digital arithmetic circuits.

## 2. Truth Table

| A | B | Sum | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## 3. Boolean Expressions

### Sum Output

The Sum output is generated using an XOR gate.

`S = A XOR B`

### Carry Output

The Carry output is generated using an AND gate.

`C = A AND B`

## 4. Working Principle

- When both inputs are LOW, Sum and Carry are LOW.
- When only one input is HIGH, Sum is HIGH and Carry is LOW.
- When both inputs are HIGH, Sum is LOW and Carry is HIGH.

This follows the binary addition rule:

`1 + 1 = 10`

Here, 0 is the Sum and 1 is the Carry.

## 5. Logic Gate Implementation

A Half Adder requires two basic logic operations:

1. XOR gate for Sum.
2. AND gate for Carry.

Both outputs are generated simultaneously from the same two inputs.

## 6. Applications

- Full Adder construction
- Binary arithmetic circuits
- Digital calculators
- Arithmetic Logic Units
- Basic digital computing systems

## 7. Relationship with Full Adder

A Full Adder can be implemented using two Half Adders and one OR gate.

The first Half Adder adds A and B.

The second Half Adder adds the first Sum output and Carry-in.

The two Carry outputs are combined using an OR gate to generate the final Carry-out.

## 8. Relation to This Project

The Half Adder provides the foundation for understanding the Full Adder used in this 4-Bit Ripple Carry Adder project.

## 9. Current Status

Half Adder theory, truth table and Boolean expressions documented.

Circuit schematic and simulation results will be added during implementation.

---

**Author:** Sachin Chandra

**Project:** 4-Bit Ripple Carry Adder – VLSI Design
