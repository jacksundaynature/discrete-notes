#!/usr/bin/env python3
"""Compare the fast evaluator of search.py (numpy + HiGHS) with the literal definition (verify.ef1, exact game)."""
import sys, random, os
from itertools import product, combinations
here = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, here)
from verify import game

def literal(V, n, m, chores):
    u = [{frozenset(g for g in range(m) if S >> g & 1): (-v if chores else v) for S, v in enumerate(row)} for row in V]
    allocs = []
    for o in product(range(n), repeat=m):
        A = [frozenset(g for g in range(m) if o[g] == i) for i in range(n)]
        if all(u[i][A[i]] >= u[i][A[j]] or any(u[i][A[i] - {h}] >= u[i][A[j] - {h}] for h in A[i] | A[j])
               for i in range(n) for j in range(n) if i != j):
            allocs.append(A)
    return len(allocs), game([[int(u[i][A[j]] - u[i][A[i]]) for A in allocs]
                              for i in range(n) for j in range(n) if i != j])[0]

rng = random.Random(5); total = positive = 0
for n, m in [(2, 4), (3, 4), (3, 5)]:
    for kind in ("goods", "chores"):
        ns = {"__name__": "s"}
        sys.argv = ["x", str(n), str(m), kind, "gen", "0", "0"]
        exec(open(os.path.join(here, "search.py")).read().replace("\nmain()\n", "\n"), ns)
        for _ in range(60):
            V = []
            for i in range(n):
                t = [0] * (1 << m)
                for S in sorted(range(1, 1 << m), key=lambda s: bin(s).count("1")):
                    t[S] = max(t[S & ~(1 << g)] for g in range(m) if S >> g & 1) + rng.choice([0, 0, 1, 2, 5])
                V.append(t)
            fast = ns["evaluate"](ns["np"].array(V), smooth=False)[0]
            k, exact = literal(V, n, m, kind == "chores")
            assert abs(fast - float(exact)) < 1e-7, (n, m, kind, V, fast, exact)
            total += 1; positive += exact > 0
print(f"crosscheck: {total} random instances agree; {positive} of them have value > 0")

# positive instance: the four-chore example through both evaluators
from verify import costs
ns = {"__name__": "s"}; sys.argv = ["x", "3", "4", "chores", "gen", "0", "0"]
exec(open(os.path.join(here, "search.py")).read().replace("\nmain()\n", "\n"), ns)
V = [[c[frozenset(g for g in range(4) if S >> g & 1)] for S in range(16)] for c in costs()]
fast = ns["evaluate"](ns["np"].array(V), smooth=False)[0]
k, exact = literal(V, 3, 4, True)
assert abs(fast - 1 / 3) < 1e-7 and exact * 3 == 1 and k == 18
print(f"positive instance: fast {fast:.6f}, literal {exact}, EF1 allocations {k}")
