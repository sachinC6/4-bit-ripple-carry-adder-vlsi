# Full adder gate schematic

```mermaid
flowchart LR
    A --> X1[XOR]
    B --> X1
    A --> A1[AND]
    B --> A1
    X1 -- P --> X2[XOR]
    Cin --> X2
    X1 -- P --> A2[AND]
    Cin --> A2
    A1 -- G --> O[OR]
    A2 -- T --> O
    X2 --> Sum
    O --> Cout
```
