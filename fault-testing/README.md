# Fault testing

Single stuck-at-0/1 faults on each net (fanout-branch faults not modelled).
All 58 faults are detected by 3 test vectors.

| A | B | Cin | Expected Cout,Sum |
|---|---|---|---|
| 0000 | 0000 | 0 | 00000 |
| 1111 | 1111 | 1 | 11111 |
| 0000 | 1111 | 1 | 10000 |
