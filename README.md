# 4-Bit Ripple Carry Adder

A 4-bit ripple carry adder in Verilog, built from four full adders, with
exhaustive verification, gate-delay analysis and fault simulation.
Developed as part of a VLSI design internship.

```
Cin --> [FA0] --C1--> [FA1] --C2--> [FA2] --C3--> [FA3] --> Cout
          |             |             |             |
          S0            S1            S2            S3
```

## Results
| Check | Result |
|---|---|
| Functional test | All 512 input combinations, 0 errors |
| Worst-case delay (assumed gate delays) | 10 ns |
| Stuck-at faults (fanout branches not modelled) | 58 of 58 detected with 3 vectors |

Delays assume XOR = 2 ns and AND/OR = 1 ns. They are not transistor or
post-layout delays.

## Repository structure
| Folder | Contents |
|---|---|
| `rtl/` | Full adder and 4-bit adder |
| `simulation/` | Testbenches |
| `delay-analysis/` | Gate-delay model and results |
| `fault-testing/` | Python stuck-at fault simulator |
| `theory/`, `schematics/`, `docs/` | Notes and design flow |
| `layout/` | Planned, not started |

## Quick start
```bash
git clone https://github.com/sachinC6/4-bit-ripple-carry-adder-vlsi.git
cd 4-bit-ripple-carry-adder-vlsi
iverilog -g2012 -o rca.vvp rtl/*.v simulation/tb_ripple_carry_adder_4bit.v
vvp rca.vvp
iverilog -g2012 -o delay.vvp delay-analysis/rca4_gate_delay.v
vvp delay.vvp
python3 fault-testing/fault_sim.py
```

## Next steps
Stick diagrams, full-adder layout, DRC and post-layout delay comparison.

## Author
Sachin Chandra ([sachinC6](https://github.com/sachinC6))
