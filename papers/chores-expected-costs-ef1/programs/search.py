#!/usr/bin/env python3
"""Hill climbing for monotone valuations with no ex-ante EF lottery over EF1 allocations.
usage: search.py n m goods|chores cyc|gen seconds seed
value = min over lotteries on EF1 allocations of max expected envy (> 0 means counterexample).
cyc: n=3, agent i's table is agent 0's table rotated (items in 3-cycles, rest fixed)."""
import sys, time, random
from itertools import product
import numpy as np
from scipy.optimize import linprog

n, m, kind, mode, T, seed = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], sys.argv[4], float(sys.argv[5]), int(sys.argv[6])
chores = kind == "chores"
rng = random.Random(seed)
M = 1 << m
own = np.array([[sum(1 << g for g in range(m) if o[g] == i) for i in range(n)] for o in product(range(n), repeat=m)])
below = [[S & ~(1 << g) for g in range(m) if S >> g & 1] for S in range(M)]
above = [[S | (1 << g) for g in range(m) if not S >> g & 1] for S in range(M)]
BS = np.array([[(below[S] + [S] * m)[k] if below[S] else S for k in range(m)] for S in range(M)])
PAIRS = [(i, j) for i in range(n) for j in range(n) if i != j]
grid = np.linspace(0, 1, 41)

def rotations(cycles):
    def rot(S, k):
        out = 0
        for g in range(m):
            if S >> g & 1:
                h = 3 * (g // 3) + (g % 3 + k) % 3 if g < 3 * cycles else g
                out |= 1 << h
        return out
    return [np.array([rot(S, -i) for S in range(M)]) for i in range(3)]

def evaluate(V, smooth=True):
    """V: n x 2^m table of values (goods) or costs (chores). Returns (exact-ish value, fitness)."""
    R = V[np.arange(n)[:, None, None], BS[None]].min(axis=2)   # cheapest / smallest one-item removal
    ok = np.ones(len(own), bool)
    for i, j in PAIRS:
        if chores:
            ok &= R[i][own[:, i]] <= V[i][own[:, j]]
        else:
            ok &= V[i][own[:, i]] >= R[i][own[:, j]]
    A = own[ok]
    if not len(A):
        return 0.0, 0.0
    sg = 1 if chores else -1
    E = np.array([sg * (V[i][A[:, i]] - V[i][A[:, j]]) for i, j in PAIRS], float)
    if mode == "cyc":
        F = E[[PAIRS.index((i, (i + 1) % 3)) for i in range(3)]].mean(0)
        B = E[[PAIRS.index((i, (i - 1) % 3)) for i in range(3)]].mean(0)
        L = np.outer(grid, F) + np.outer(1 - grid, B)
        mins = L.min(1)
        soft = mins - 0.05 * np.log(np.exp(-(L - mins[:, None]) / 0.05).sum(1))
        return float(mins.max()), float(soft.max())
    k = len(PAIRS)
    U = np.unique(E, axis=1)
    c = np.zeros(U.shape[1] + 1); c[-1] = 1
    res = linprog(c, A_ub=np.hstack([U, -np.ones((k, 1))]), b_ub=np.zeros(k),
                  A_eq=np.array([[1] * U.shape[1] + [0]]), b_eq=[1],
                  bounds=[(0, None)] * U.shape[1] + [(None, None)], method="highs")
    return float(res.fun), float(res.fun) - (0.002 * np.log(U.shape[1]) if smooth else 0)

def main():
    orbit = None
    best_overall, evals, restarts = -1e9, 0, 0
    t0 = time.time()
    while time.time() - t0 < T:
        restarts += 1
        K = rng.choice([4, 8, 20, 60])
        cycles = rng.choice([c for c in range(1, m // 3 + 1)]) if mode == "cyc" else 0
        perms = rotations(cycles) if mode == "cyc" else None
        k = 1 if mode == "cyc" else n
        base = np.zeros((k, M), int)
        for a in range(k):
            step = max(1, K // m)
            for S in sorted(range(1, M), key=lambda s: bin(s).count("1")):
                base[a, S] = max(base[a, T_] for T_ in below[S]) + rng.randint(0, step)
        full = (lambda b: np.array([b[0][perms[i]] for i in range(3)])) if mode == "cyc" else (lambda b: b)
        val, fit = evaluate(full(base)); evals += 1
        stale = 0
        while stale < 1500 and time.time() - t0 < T:
            new = base.copy()
            for _ in range(rng.choice([1, 1, 1, 2, 3, 6])):
                a, S = rng.randrange(k), rng.randrange(1, M)
                lo = max(new[a, X] for X in below[S])
                hi = min((new[a, X] for X in above[S]), default=lo + K // 2 + 1)
                new[a, S] = rng.randint(lo, hi)
            v2, f2 = evaluate(full(new)); evals += 1
            if f2 >= fit - 1e-12:
                stale = 0 if f2 > fit + 1e-9 else stale + 1
                base, val, fit = new, v2, f2
            else:
                stale += 1
            if val > best_overall + 1e-9:
                best_overall = val
            if val > 1e-6:
                print(f"FOUND value {val} cycles={cycles} evals={evals}\n{full(base).tolist()}")
                return
    print(f"no counterexample: n={n} m={m} {kind} {mode} seed={seed} best value {best_overall:.6f} evals={evals} restarts={restarts} time={time.time()-t0:.0f}s")

main()
