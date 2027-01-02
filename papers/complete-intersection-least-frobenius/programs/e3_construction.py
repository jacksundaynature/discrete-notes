#!/usr/bin/env python3
"""usage: python3 e3_construction.py M

Theorem 3 construction for e = 3: S = a<p,p+1> + m N, p = floor(sqrt m), a = least integer > m/p
coprime to m.  Checks the conditions and reports c / (2 m^(3/2))."""
import math, sys
def check(m):
    p = math.isqrt(m)
    a = m // p + 1
    while math.gcd(a, m) != 1: a += 1
    assert a * p > m and p >= 2 and m - p >= p * (p - 1)
    c = a * p * (p - 1) + (a - 1) * (m - 1)
    return c
worst = 0
for m in range(4, int(sys.argv[1]) + 1):
    c = check(m)
    lb = 2 * m * (math.sqrt(m) - 1)
    assert c >= lb
    worst = max(worst, (c - 2 * m ** 1.5) / m)
    if m in (10, 100, 1000, 10**4, 10**5, 10**6): print(m, c, round(c / (2 * m ** 1.5), 5), round(lb / (2 * m ** 1.5), 5))
print("max over m of (c - 2 m^1.5)/m =", round(worst, 3))
