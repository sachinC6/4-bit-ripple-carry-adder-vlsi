"""Single stuck-at fault simulation of the 4-bit RCA."""
from itertools import product

def adder(a, b, cin, fault=None):
    def net(name, value):
        return fault[1] if fault and fault[0] == name else value
    c, result = net("Cin", cin), 0
    for i in range(4):
        x = net(f"A{i}", a >> i & 1)
        y = net(f"B{i}", b >> i & 1)
        p = net(f"P{i}", x ^ y)
        g = net(f"G{i}", x & y)
        t = net(f"T{i}", p & c)
        result |= net(f"S{i}", p ^ c) << i
        c = net(f"C{i+1}", g | t)
    return result | c << 4

nets = ["Cin"] + [f"{n}{i}" for i in range(4) for n in "ABPGTS"] + [f"C{i}" for i in range(1, 5)]
faults = [(n, v) for n in nets for v in (0, 1)]
vectors = list(product(range(16), range(16), (0, 1)))
detects = {v: {f for f in faults if adder(*v, f) != adder(*v)} for v in vectors}

remaining, chosen = set(faults), []
while remaining:
    best = max(vectors, key=lambda v: len(detects[v] & remaining))
    if not detects[best] & remaining:
        break
    chosen.append(best)
    remaining -= detects[best]

print(f"Faults: {len(faults)}  detected: {len(faults) - len(remaining)}  undetected: {sorted(remaining)}")
print(f"Test set ({len(chosen)} vectors):")
for a, b, c in chosen:
    print(f"  A={a:04b} B={b:04b} Cin={c}  expected Cout,Sum={adder(a, b, c):05b}")
