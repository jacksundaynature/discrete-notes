"""Evaluates the definitions of the Lean files (box, nBars, nContacts, deficit, On, Gam, cK, vK, eps) literally on random
packings that are periodic under LZ x LZ, and tests the statements. Integers only. Not a proof."""
import random, sys
from collections import Counter
AL = {1: (1, 0), 0: (0, 1)}; AC = {1: (0, 1), 0: (1, 0)}   # direction 1: vertical bars

def packing(m, L, rng, p):
    """bars as (direction, first cell in the box); maximal on the torus"""
    own, P = {}, set()
    def cells(o, z): return [((z[0] + i * AL[o][0]) % L, (z[1] + i * AL[o][1]) % L) for i in range(m)]
    pl = [(o, (r, c)) for o in (0, 1) for r in range(L) for c in range(L) if rng.random() < p[o]]
    rest = [(o, (r, c)) for o in (0, 1) for r in range(L) for c in range(L)]
    rng.shuffle(pl); rng.shuffle(rest)
    for o, z in pl + rest:
        cs = cells(o, z)
        if len(set(cs)) == m and not any(x in own for x in cs):
            P.add((o, z))
            for x in cs: own[x] = (o, z)
    return P

def example(m):
    q = m * m + 1
    return q, {(o, (r, c)) for r in range(q) for c in range(q) for o in (0, 1) if (c + m * r - m * o) % q == 0}

def stats(m, L, P, short=0, wide=0):
    """short, wide: controls (a wrong length of the runs; a side one cell too long)"""
    def barat(z):  # the bar of Z^2 that contains z, by its first cell in Z^2
        for o in (0, 1):
            for i in range(m):
                w = (z[0] - i * AL[o][0], z[1] - i * AL[o][1])
                if (o, (w[0] % L, w[1] % L)) in P: return o, w
    B = {(r, c): barat((r, c)) for r in range(-m, L + m + 1) for c in range(-m, L + m + 1)}
    box = [(r, c) for r in range(L) for c in range(L)]
    X = [(z, d) for z in box for d in (1, 0)
         if B[z] and B[z[0] + AC[d][0], z[1] + AC[d][1]] and B[z] != B[z[0] + AC[d][0], z[1] + AC[d][1]]]
    delta = 0
    for (r, c) in box:
        for A, b in ((lambda x: B[r, x] is not None, c), (lambda x: B[x, c] is not None, r)):
            for a in range(b - m + 1, b + 1):
                if all(not A(x) for x in range(a, b + 1)) and A(a - 1) and A(b + 1): delta += (m - 1) - (b - a + 1) + short
    V = [(z, o, s) for (o, z) in P for s in (0, 1)]
    at = {}
    for v in V:
        z, o, s = v
        for i in range(m + wide):
            w = tuple((z[k] + i * AL[o][k] - (0 if s else AC[o][k])) % L for k in (0, 1))
            at.setdefault((w, o), set()).add(v)
    S = [frozenset(at.get(x, ())) for x in X]
    assert wide or all(len(s) <= 2 for s in S); 
    if not wide: assert set().union(*S) == set(V)
    comp = {v: v for v in V}
    def f(v):
        while comp[v] != v: v = comp[v]
        return v
    for s in S:
        s = list(s)
        for u in s[1:]: comp[f(u)] = f(s[0])
    vK = Counter(f(v) for v in V); cK = Counter(f(next(iter(s))) for s in S if s)
    E = {}
    for s in S:
        if len(s) == 2: E.setdefault(f(next(iter(s))), []).append(s)
    ends = Counter(f(next(iter(s))) for s in S if len(s) == 1)
    bad = 0
    ok = True
    for K in vK:
        ok &= vK[K] <= cK[K] + 1
        e = E.get(K, [])
        tree = len(set(e)) == vK[K] - 1 and vK[K] >= 2 and len(e) == len(set(e)) and ends[K] == 0
        ok &= tree == (vK[K] == cK[K] + 1); bad += tree
    eps = 0
    for (z, d) in X:
        z1 = (z[0] + AC[d][0], z[1] + AC[d][1])
        eps += B[z][0] != d and B[z1][0] != d
    n, M = len(P), m - 1
    T = M * len(X) + delta - 2 * M * n
    return dict(p1=T == (m * m + 1) * n - 2 * L * L, p3=T == M * sum(cK[K] - vK[K] for K in vK) + M * eps + delta, l2=ok, bad=bad, T=T, eps=eps, delta=delta)

rng = random.Random(37); tot = Counter()
for m in range(2, 7):
    for L in range(m, 2 * m + 5):
        for _ in range(12):
            P = packing(m, L, rng, rng.choice([(0, 0), (.3, .3), (.5, .02), (.02, .5)]))
            s = stats(m, L, P)
            tot['packings'] += 1; tot['bad chains'] += s['bad']; tot['eps>0'] += s['eps'] > 0; tot['delta>0'] += s['delta'] > 0; tot['T<0'] += s['T'] < 0
            for k in ('p1', 'p3', 'l2'): tot['fail ' + k] += not s[k]
            a = stats(m, L, P, short=1); tot['control short: p1 fails'] += not a['p1']
            b = stats(m, L, P, wide=1); tot['control wide: p3 or l2 fails'] += not (b['p3'] and b['l2'])
for m in range(2, 8):
    q, P = example(m); s = stats(m, q, P)
    tot['example T=0'] += s['T'] == 0 and s['p1'] and s['p3'] and s['l2'] and len(P) == 2 * q
    cov = {((z[0] + i * AL[o][0]) % q, (z[1] + i * AL[o][1]) % q) for (o, z) in P for i in range(m)}
    for N in range(1, 2 * q, 3):
        for r, c in ((0, 0), (3, 5), (q - 2, 7)):
            k = sum(((r + i) % q, (c + j) % q) in cov for i in range(N) for j in range(N))
            tot['squares'] += 1
            tot['fail count'] += abs(q * k - 2 * m * N * N) > 2 * m * q * N
            tot['fail lower'] += (m + 1) * k < 2 * N * N - 2 * m ** 3 * N
for k, v in tot.items(): print(k, v)
sys.exit(any(v for k, v in tot.items() if k.startswith('fail')) or tot['example T=0'] != 6)
