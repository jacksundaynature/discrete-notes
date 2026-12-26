#!/usr/bin/env python3
"""Interval-arithmetic checks of the explicit systems in the paper.  Needs mpmath.
System: x_i' = k1 x^alpha - k2 x^beta + c_i(1-x_i), beta = alpha+d (all nu_i=1, kappa_i=c_i).
Steady states <-> zeros of F(t) = k1 x(t)^alpha - k2 x(t)^beta - t, x_i(t) = 1+t/c_i, t in the interval where all x_i>0.
All parameters are exact rational numbers.  Exit status 0 only if every check succeeds and every control behaves as stated."""
import sys
from fractions import Fraction as Q
from mpmath import iv, mp
iv.dps = 80; mp.dps = 80
bad = 0
def check(ok, text):
    global bad
    print(("ok   " if ok else "FAIL ") + text)
    bad |= (not ok)
def I(q): return iv.mpf(q.numerator) / iv.mpf(q.denominator)
def FdF(P, lo, hi=None):
    """interval enclosures of F and F' on [lo,hi]"""
    c, al, d, k1, k2 = P
    t = I(lo) if hi is None else iv.mpf([I(lo).a, I(hi).b])
    la = lb = sa = sb = iv.mpf(0)
    for ci, a, di in zip(c, al, d):
        x = 1 + t / I(ci); L = iv.log(x); r = 1 / (I(ci) * x)
        la += I(a) * L; lb += I(a + di) * L; sa += I(a) * r; sb += I(a + di) * r
    A = I(k1) * iv.exp(la); B = I(k2) * iv.exp(lb)
    return A - B - t, A * sa - B * sb - 1
def sgn(v): return 1 if v.a > 0 else -1 if v.b < 0 else 0
def signs(P, ts): return [sgn(FdF(P, t)[0]) for t in ts]
def changes(s): return sum(a != b for a, b in zip(s, s[1:]))
def enclose(P, lo, hi, width=Q(1, 10**30)):
    s = sgn(FdF(P, lo)[0])
    while hi - lo > width * lo:
        m = (lo + hi) / 2; m = Q('%s' % mp.nstr(mp.mpf(m.numerator) / m.denominator, 60))
        v = sgn(FdF(P, m)[0]); assert v != 0
        if v == s: lo = m
        else: hi = m
    return lo, hi
H, Q4, T4, N10 = Q(1, 2), Q(1, 4), Q(3, 4), Q(9, 10)
E = [
 ("E1", (Q4, Q4), ("649/640", 1), (1, 10**10), "0.8991312849276", "0.001356395350749", "0.115146 247.315 652379 575109000 7998340000 1348960000000"),
 ("E2", (H, H), ("803/800", 1), (1, 10**10), "0.9659575375057", "0.000003997396933613", "0.22182 747.309 1185090 482225000 3347730000 772236000000"),
 ("E3", (T4, T4), ("3203/3200", 1), (1, 10**9), "0.9906813395056", "0.00000008947459372499", "0.483059 2398.83 409261 22490500 120226000 44055500000"),
 ("E4", (N10, N10), ("4001/4000", 3), (1, 10**10), "0.9971435697211", "0.000000001962791644768", "0.916748 9332.54 1372460 54922500 268071000 210136000000"),
 ("E5", (H, Q(0)), ("803/800", 1), (1, 10**10), "0.9659575375057", "0.000003997396933613", "0.22182 747.309 1185090 482225000 3347730000 772236000000"),
]
scan = [Q(10) ** (k // 50) * Q('%.6f' % 10 ** ((k % 50) / 50.0)) for k in range(-150, 801)]
for name, d, al, c, k1, k2, pts in E:
    P = ([Q(x) for x in c], [Q(x) for x in al], list(d), Q(k1), Q(k2)); ts = [Q(x) for x in pts.split()]
    s = signs(P, ts); check(s == [1, -1, 1, -1, 1, -1], f"{name} gaps {tuple(map(str, d))}: signs + - + - + - at the six points")
    roots, ds = [], []
    for a, b in zip(ts, ts[1:]):
        lo, hi = enclose(P, a, b); roots.append(lo); ds.append(sgn(FdF(P, lo, hi)[1]))
    check(ds == [-1, 1, -1, 1, -1], f"{name} five simple roots t = " + ", ".join('%.8g' % float(r) for r in roots))
    if name != "E5":
        n1 = changes(signs((P[0], P[1], [Q(1)] * 2, P[3], P[4]), scan)); n2 = changes(signs((P[0], P[1], P[2], P[3], 2 * P[4]), scan))
        check((n1, n2) == (1, 3), f"{name} controls on a grid of {len(scan)} points: gaps replaced by 1 -> {n1} sign change; k2 doubled -> {n2}")
def theorem3(n, eta):
    m = n - 1; r = [Q(4) ** i for i in range(m)]; T = [Q(4) ** j / 2 for j in range(m + 1)]
    M = mp.matrix(m + 1, m + 1); y = mp.matrix(m + 1, 1)
    for j, t in enumerate(T):
        M[j, 0] = 1; y[j] = (-1) ** j
        for i in range(m): M[j, i + 1] = mp.log(1 + mp.mpf((t / r[i]).numerator) / (t / r[i]).denominator)
    g = mp.lu_solve(M, y); sc = mp.mpf(9) / 10 / max(abs(g[i]) for i in range(1, m + 1))
    g = [Q(mp.nstr(sc * g[i], 20)) for i in range(m + 1)]
    lam = Q(mp.nstr(mp.sqrt(mp.mpf(eta.numerator) / eta.denominator), 30))
    K = 1 / (1 + eta / lam - eta * g[0])
    P = ([eta] + r, [1 + lam] + [lam * (1 - x) for x in g[1:]], [eta] * n, lam / K, lam)
    s = [1 if P[3] > P[4] else 0] + signs(P, T)           # F(0) = k1-k2
    # far out: t = exp(X), log x_i >= X - log c_i, so w >= K exp(eta sum(X-log c_i)); w>1 implies F<0
    X = iv.mpf(10) ** 10; e = iv.log(I(K)) + I(eta) * sum((X - iv.log(I(c)) for c in P[0]), iv.mpf(0))
    s.append(-1 if e.a > 0 else 0)
    return s
for n, k in zip(range(2, 9), (6, 8, 10, 12, 14, 16, 18)):
    s = theorem3(n, Q(1, 10 ** k)); want = n if n % 2 else n + 1
    check(0 not in s and changes(s) == want, f"Theorem 3: n={n}, common gap 1e-{k}: {changes(s)} sign changes")
s = theorem3(6, Q(1, 100)); check(changes(s) < 7, f"control: n=6, common gap 1e-2 (too large): {changes(s)} sign change(s), not 7")
print("RESULT", "FAILED" if bad else "all checks passed"); sys.exit(1 if bad else 0)
