# Compares the histograms of q0exact with direct enumeration of all four-element sets (independent code).
import subprocess, sys
from itertools import combinations
def brute(h, q):
    f = {}
    for A in combinations(range(q), 4):
        S = {0}
        for _ in range(h):
            S = {s + a for s in S for a in A}
        f[len(S)] = f.get(len(S), 0) + 1
    return f
for h, q in [(2, 30), (3, 40), (4, 40), (5, 36), (6, 46), (7, 40), (9, 36)]:
    out = subprocess.run([sys.argv[1], str(h), str(h), "dump", str(q)], capture_output=True, text=True, check=True).stdout
    g = {int(a): int(b) for _, a, b in (l.split() for l in out.splitlines() if l.startswith("hist"))}
    f = brute(h, q)
    print("h", h, "q", q, "sizes", len(f), "equal", f == g)
    assert f == g
