#!/usr/bin/env python3
"""Needs sympy.  (a) formula (5) for BD, N=3, as an identity of rational functions of r, from the hitting equations;
(b) the polynomial identities in the proof of Theorem 3, as identities in x and N."""
import sys
import sympy as S
bad = 0
def check(ok, text):
    global bad
    print(("ok   " if ok else "FAIL ") + text); bad |= (not ok)
r, x, N = S.symbols("r x N", positive=True)
def total(word):
    """sum over the phases of u_t(1), returned as (numerator, denominator); u_0 = P u_0 + c over one period"""
    T = {}
    for ch, a in (("+", r), ("-", 1 / r)):
        up = lambda i: a * i / (a * i + 3 - i) * S.Rational(3 - i, 3); dn = lambda i: S.Integer(3 - i) / (a * i + 3 - i) * S.Rational(i, 3)
        d = 3 * (r + 2) * (2 * r + 1)
        M = S.Matrix([[1 - up(1) - dn(1), up(1), 0], [dn(2), 1 - up(2) - dn(2), up(2)], [0, 0, 1]])
        T[ch] = (M * d).applyfunc(lambda e: S.expand(S.cancel(e)))
    num, den = 0, None
    for t in range(len(word)):
        P = S.eye(3)
        for ch in word[t:] + word[:t]: P = (P * T[ch]).applyfunc(S.expand)
        D = P[2, 2]; h = S.expand((D - P[0, 0]) * (D - P[1, 1]) - P[0, 1] * P[1, 0])
        assert den is None or S.expand(den - h) == 0
        den = h; num += S.expand((D - P[1, 1]) * P[0, 2] + P[0, 1] * P[1, 2])
    return S.expand(num), den
def formula(k):
    z = r + 1 / r - 2
    q = 4771600*z**6 + 139195440*z**5 + 1672874748*z**4 + 10621154700*z**3 + 37628775261*z**2 + 70618646988*z + 54901094976
    return S.fraction(S.together(k * (r - 1 / r) ** 3 * (z + 3) * (170 * z**2 + 1542 * z + 3501) / q))
(n1, d1), (n2, d2) = total("++-+--"), total("--+-++")
for k, want in ((432, True), (433, False)):
    p, q = formula(k); same = S.expand((n2 * d1 - n1 * d2) * q - 6 * p * d1 * d2) == 0
    check(same == want, "formula (5) for all r" if want else "control: 433 in place of 432 is rejected")
br = lambda f: (1 - x) * (f.subs(x, x + 1 / N) - f) - x * (f.subs(x, x - 1 / N) - f)
Pn = lambda f: f + x * (1 - x) * (f.subs(x, x + 1 / N) + f.subs(x, x - 1 / N) - 2 * f)
e2 = x * (1 - x); e3 = e2 * (1 - 2 * x); zero = lambda f: S.expand(S.together(f) * N**6) == 0 or S.simplify(f) == 0
g = e2 * (N - 2) * (N - 1 - 6 * N * e2) / N**3; G = -(N - 2) / 2 * (e2**2 + (N + 1) / N**2 * e2)
check(zero(Pn(x) - x) and zero(Pn(e2) - (1 - 2 / N**2) * e2) and zero(Pn(e3) - (1 - 6 / N**2) * e3), "P x = x, P e2 = nu e2, P e3 = mu e3")
check(zero(br(x) - 1 / N) and zero(e2 * br(e2) - (N - 1) / N**2 * e3) and zero(e2 * br(e3) - g), "D1 x, D1 e2, D1 e3")
check(zero(G - Pn(G) - g) and zero(G.subs(x, 1 / N) + (N - 1) * (N - 2) / N**3), "(1-P)G = D1 e3 and G(1/N)")
check(not zero(Pn(e3) - (1 - 5 / N**2) * e3), "control: a wrong eigenvalue is rejected")
th = S.symbols("theta"); pr = x * S.exp(th) / (x * S.exp(th) + 1 - x)
check(all(S.simplify(S.diff(pr, th, k).subs(th, 0) - v) == 0 for k, v in ((1, e2), (2, e3))), "first two derivatives of the parent probability")
m, v = S.symbols("mu nu"); a = [1, 1, -1, 1, -1, -1]
C = lambda j, k: S.Rational(sum(a[t] * a[(t + j) % 6] * a[(t + j + k) % 6] for t in range(6)), 6)
s = sum(m**(j - 1) * v**(k - 1) * (C(j, k) - C(k, j)) for j in range(1, 7) for k in range(1, 7)); gg = lambda z: (1 + z) * (1 + z**2 + z**4)
check(S.cancel(s / ((1 - m**6) * (1 - v**6)) - S.Rational(4, 3) * (v - m) * (1 + m**2 * v**2) / (gg(m) * gg(v))) == 0, "the kernel for ++-+--")
print("RESULT", "FAILED" if bad else "all checks passed"); sys.exit(1 if bad else 0)
