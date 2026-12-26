"""Sharp examples, the remark on ties, and the arithmetic step of Theorem 1. Exact arithmetic, standard library only."""
from fractions import Fraction as F
from itertools import product
from math import isqrt

def beta(K):
    q = isqrt(K); return min(F(1, q), F(q + 1, K))

def ratios(v1, v2):
    """EFX ratio (at most 1) of every maximiser of the Nash product, two agents."""
    v = (v1, v2); out = []; top = -1
    for own in product((0, 1), repeat=len(v1)):
        u = [sum(v[i][g] for g in range(len(v1)) if own[g] == i) for i in (0, 1)]
        r = F(1)
        for i in (0, 1):
            for d in range(len(v1)):
                if own[d] != i:
                    t = sum(v[i][g] for g in range(len(v1)) if own[g] != i and g != d)
                    if t: r = min(r, F(u[i]) / t)
        p = u[0] * u[1]
        if p > top: top, out = p, []
        if p == top: out.append(r)
    return out

def example(K):
    q = isqrt(K); b, d = (q, q * q) if K <= q * (q + 1) else (q + 1, K)
    return (b, d, 1), (1, d, b)

errors = 0
for K in range(1, 2001):
    r = ratios(*example(K)); q = isqrt(K)
    if min(r) != beta(K): errors += 1
    if K > q * (q + 1) and set(r) != {beta(K)}: errors += 1
print("sharp example, K = 1..2000, and every maximiser if K > q(q+1): errors", errors)
e = 0
for K in range(1, 401):
    for x in range(1, 4 * K + 1):
        t = x * (x + min(K, x * x)) // (x + 1)
        if x < beta(K) * t: e += 1
print("arithmetic step of Theorem 1, K = 1..400, x = 1..4K: errors", e); errors += e
e = 0
for c in range(1, 61):          # Theorem 2, K = (c/12 + 1)^2: b = sqrt(K), d = K
    b = 1 + F(c, 12); d = b * b
    if min(ratios((b, d, F(1)), (F(1), d, b))) != 1 / b: e += 1
    b2 = b + F(1, 1000)         # slightly larger b: every maximiser is bad
    if set(ratios((b2, d, F(1)), (F(1), d, b2))) != {b2 / d}: e += 1
print("examples for Theorem 2, 60 values of K: errors", e); errors += e
# control: with b one smaller the allocation is no longer a maximiser
low = sum(min(ratios((isqrt(K) - 1, isqrt(K) ** 2, 1), (1, isqrt(K) ** 2, isqrt(K) - 1))) == F(isqrt(K) - 1, isqrt(K) ** 2) for K in range(9, 2001))
print("control, b replaced by q - 1, K = 9..2000: cases that still give (q-1)/q^2:", low); errors += low
raise SystemExit(1 if errors else 0)
