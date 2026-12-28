"""Degree one with shifted weight 1-x. All enclosures use rationals."""
from fractions import Fraction as Q
from math import comb


def enclose(m, q):
    # t^q = (1+c)/(1-c), P=x-c. Split the first variation at c.
    p = Q(m, q)
    lo, hi = Q(0), Q(1)
    for _ in range(72):
        t = (lo + hi) / 2
        if t**m * (p + 1 + p*t**q) < 1:
            lo = t
        else:
            hi = t

    # J/h^(p+1) and I/h^(p+2), h=1-c, are increasing in t.
    def masses(t):
        j = (1 + t**(m+q)) / (p+1)
        i = 1 / ((p+1)*(p+2)) + t**(m+q)/(p+1) + t**(m+2*q)/(p+2)
        return j, i

    j0, i0 = masses(lo)
    j1, i1 = masses(hi)
    return j0*(1 + lo**q)/(2*i1), j1*(1 + hi**q)/(2*i0)


for m, q in [(1, 1), (11, 10), (3, 2), (2, 1), (7, 3), (4, 1), (13, 2)]:
    p = Q(m, q)
    low, high = enclose(m, q)
    assert low < (p+2)/2 < high
    assert high-low < Q(1, 10**18)
    assert not low <= (p+1)/2 <= high
    print(f"p={p}  J/I encloses {(p+2)/2}  width < 10^-18  wrong numerator rejected")

# Independent trial value at x+1/4, with no root computation.
trial = sum(Q(comb(4, j), 4**(4-j)) *
            (Q(2, j+1) if j % 2 == 0 else -Q(2, j+2)) for j in range(5))
assert 16*trial < Q(9, 2)
print(f"p=4  n=1  16 times shifted trial integral = {16*trial} < 9/2")
