# 1-Bit Full Adder – Theory and Design

## 1. Introduction

A Full Adder is a combinational digital circuit that performs the addition of three binary input bits.

It has three inputs:

- A – First binary input
- B – Second binary input
- Cin – Carry input from the previous stage

It produces two outputs:

- Sum (S) – Result of binary addition
- Carry-out (Cout) – Carry generated from the addition

A 1-bit Full Adder is the fundamental building block used in the design of a multi-bit Ripple Carry Adder.

## 2. Truth Table

| A | B | Cin | Sum | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## 3. Boolean Expressions

### Sum Output

The Sum output is obtained using the XOR operation:

`S = A XOR B XOR Cin`

### Carry Output

The Carry output is:

`Cout = (A AND B) OR (A AND Cin) OR (B AND Cin)`

An alternative expression is:

`Cout = (A AND B) OR (Cin AND (A XOR B))`

## 4. Working Principle

The Full Adder adds three binary inputs.

- When the number of HIGH inputs is zero, both outputs are LOW.
- When one input is HIGH, Sum is HIGH.
- When two inputs are HIGH, Carry-out is HIGH.
- When all three inputs are HIGH, both Sum and Carry-out are HIGH.

The Carry-out is connected to the Carry-in of the next Full Adder when multiple stages are cascaded.

## 5. Implementation Using Two Half Adders

A Full Adder can be constructed using two Half Adders and one OR gate.

**First Half Adder:**

`P = A XOR B`

`C1 = A AND B`

**Second Half Adder:**

`S = P XOR Cin`

`C2 = P AND Cin`

**Final Carry Output:**

`Cout = C1 OR C2`

## 6. Applications

- Binary addition circuits
- Arithmetic Logic Units (ALUs)
- Ripple Carry Adders
- Digital processors
- Arithmetic datapaths

## 7. Relation to This Project

In this project, four 1-bit Full Adders will be connected in cascade to construct a 4-Bit Ripple Carry Adder.

The carry output of each stage will be connected to the carry input of the next stage.

## 8. Current Status

Theory and Boolean expressions documented.

Circuit schematic and simulation verification will be added in subsequent development stages.

---

**Author:** Sachin Chandra

**Project:** 4-Bit Ripple Carry Adder – VLSI Design
