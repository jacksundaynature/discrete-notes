#!/usr/bin/env python3
"""Floating-point search for counterexamples to the key step of Theorem 1 (NOT a proof).  Needs numpy.
On {s>0} the function phi=log(-u'/w') must have at most two monotone pieces.  Families: (i) every gap 0 or >=1;
(ii) one species with nu>0, gap in (0,1), any species with nu<0.  Controls: families outside the hypothesis, where 4 pieces must be seen."""
import sys
from collections import Counter
import numpy as np
rng = np.random.default_rng(20261226)
def grid(r, sg):
    if not (sg < 0).any():
        return np.exp(np.linspace(np.log(r.min() * 1e-4), np.log(r.max() * 1e4), 20001))
    q = r[sg < 0].min()
    a = np.exp(np.linspace(np.log(min(r.min(), q) * 1e-4), np.log(q / 2), 12001))
    return np.concatenate([a, (q - np.exp(np.linspace(np.log(q / 2), np.log(q * 1e-6), 8001)))[1:]])
def pieces(r, sg, al, d):
    r, sg, al, d = map(np.asarray, (r, sg, al, d)); t = grid(r, sg)
    y = t / r[:, None]; X = 1 + sg[:, None] * y
    S = (al[:, None] * sg[:, None] * y / X).sum(0) - 1; W = (np.abs(d)[:, None] * y / X).sum(0)
    ok = (S > 0) & (W > 0)
    if ok.sum() < 5: return 0
    S, W, X, t = S[ok], W[ok], X[:, ok], t[ok]
    phi = np.log(S) + np.log(t) - (al[:, None] * np.log(X)).sum(0) - ((sg * np.abs(d))[:, None] * np.log(X)).sum(0) - np.log(W)
    D = np.diff(phi); D = D[np.abs(D) > 1e-11]
    return int((D[1:] * D[:-1] < 0).sum()) + 1
def case1():
    n = rng.integers(1, 6); r = 10 ** rng.uniform(-4, 4, n); sg = np.where(rng.random(n) < .65, 1, -1)
    al = np.where(rng.random(n) < .5, rng.uniform(0, 2, n), 10 ** rng.uniform(-1, 2, n))
    d = np.where(rng.random(n) < .25, 0, np.where(rng.random(n) < .6, rng.uniform(1, 2, n), rng.uniform(1, 6, n)))
    return pieces(r, sg, np.where(sg < 0, al + d, al), d)
def case2(control):
    m = rng.integers(0, 4); d1 = rng.uniform(.02, .9); e = 1 - d1
    s = e * e / 4 * rng.uniform(.02, .5) if control or rng.random() < .6 else rng.uniform(0, 5)
    dm = list(rng.uniform(0, 3, m)); r = [1.] + list(10 ** rng.uniform(1, 12, m)); sg = [1] + [-1] * m; d = [d1] + dm
    al = [1 + s] + [x + (0 if rng.random() < .5 else 10 ** rng.uniform(-3, 1)) for x in dm]
    if control:  # a second species with nu>0, close to the family used for Theorem 2
        R = 10 ** rng.uniform(6, 11); r = [1.] + [R * 10 ** rng.uniform(3, 5) for _ in range(m)] + [R]
        sg = sg + [1]; d = d + [rng.uniform(0, 1)]; al = [1 + s] + dm + [3.]
    return pieces(r, sg, al, d)
bad = 0
for name, f, N, control in (("case (i)", case1, 6000, 0), ("case (ii)", lambda: case2(False), 6000, 0), ("control, bad side", lambda: case2(True), 1500, 1)):
    c = Counter(f() for _ in range(N)); ok = (max(c) >= 4) if control else (max(c) <= 2); bad |= not ok
    print("ok  " if ok else "FAIL", name, N, "systems; largest number of monotone pieces", max(c), "" if not control else "(4 or more expected)")
print("RESULT", "FAILED" if bad else "all checks passed"); sys.exit(1 if bad else 0)
