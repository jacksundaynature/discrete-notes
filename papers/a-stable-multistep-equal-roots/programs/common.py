"""Polynomials are lists of coefficients, lowest degree first."""
from fractions import Fraction as Q
from math import factorial


def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return r


def add(p, q):
    n = max(len(p), len(q))
    return [(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)]


def val(p, x):
    r = 0
    for c in reversed(p):
        r = r * x + c
    return r


def to_zeta(p, k):
    """(zeta-1)^k p((zeta+1)/(zeta-1)) for deg p <= k."""
    out = [Q(0)]
    for i, c in enumerate(p):
        t = [c]
        for _ in range(i):
            t = mul(t, [1, 1])
        for _ in range(k - i):
            t = mul(t, [-1, 1])
        out = add(out, t)
    return out


def order_and_constant(alpha, beta):
    """The three residuals of the conditions for order 2 and the error constant C_3/sigma(1),
    straight from the definition."""
    k = len(alpha) - 1
    c = []
    for p in range(4):
        s = 0
        for j in range(k + 1):
            s += alpha[j] * Q(j ** p, factorial(p)) if isinstance(alpha[j], Q) else alpha[j] * j ** p / factorial(p)
            if p:
                f = factorial(p - 1)
                s -= beta[j] * Q(j ** (p - 1), f) if isinstance(beta[j], Q) else beta[j] * j ** (p - 1) / f
        c.append(s)
    return c[:3], c[3] / sum(beta)
