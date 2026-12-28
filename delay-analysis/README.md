# Delay analysis

Gate-level simulation with assumed delays (XOR 2 ns, AND/OR 1 ns).
These are not transistor or post-layout delays.

| Case | Delay |
|---|---|
| Cin 0 to 1, A=1111, B=0000 | 8 ns |
| Worst case over all input transitions | 10 ns |

The worst path starts at A0 or B0: XOR (2) + AND (1) + OR (1) = 4 ns to C1,
then 2 ns per later stage. Delay grows linearly with the number of bits.
