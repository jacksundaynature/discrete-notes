"""Check complete lists of blocks without any group. Usage: python3 check_lists.py FILE [FILE ...]
Each line of a file is one block: n-1 permutations of 0..n-1, each written as the string of its images."""
import sys
from math import factorial

def check(lines):
    blocks = [l.split() for l in lines]
    n = len(blocks[0][0]); points = '0123456789'[:n]; full = set(points)
    d = sum((-1)**k * factorial(n) // factorial(k) for k in range(n + 1))   # number of derangements
    seen = set(); total = 0
    for b in blocks:
        if len(b) != n - 1: return f"n={n}: a block has {len(b)} permutations"
        for s in b:
            if len(s) != n or set(s) != full: return f"n={n}: {s} is not a permutation"
            if any(x == y for x, y in zip(s, points)): return f"n={n}: {s} has a fixed point"
            seen.add(s); total += 1
        for column in zip(points, *b):          # the block with the identity as first row
            if set(column) != full: return f"n={n}: not a Latin square: {' '.join(b)}"
    if total != len(seen): return f"n={n}: {total - len(seen)} repetitions"
    if total != d: return f"n={n}: {total} of {d} derangements"
    return f"n={n}: OK, {len(blocks)} blocks, {d} derangements, each exactly once"

good = True
for name in sys.argv[1:]:
    lines = open(name).read().splitlines()
    r = check(lines); good &= ": OK" in r; print(r)
    a, b = lines[0].split(), lines[1].split(); a[0], b[0] = b[0], a[0]
    c1 = check([' '.join(a), ' '.join(b)] + lines[2:]); c2 = check(lines[1:]); c3 = check(lines + lines[:1])
    good &= not any(": OK" in c for c in (c1, c2, c3))
    print("   control, two permutations exchanged:", c1); print("   control, one line removed:", c2); print("   control, one line repeated:", c3)
print("ALL CHECKS PASSED" if good else "FAILURE"); sys.exit(not good)
