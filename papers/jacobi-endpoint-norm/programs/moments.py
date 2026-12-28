"""Shifted Gram-Schmidt with normalized beta moments, then a limit check."""
from fractions import Fraction as Q
from math import comb, pi


def inner(f, g, moments):
    return sum(a*b*moments[i+j] for i, a in enumerate(f) for j, b in enumerate(g))


def check(alpha, beta, limit):
    # t=(1-x)/2. Normalize the unshifted measure to mass one.
    moments = [Q(1)]
    for j in range(2*limit+1):
        moments.append(moments[-1]*(alpha+1+j)/(alpha+beta+2+j))
    shifted = [2*m for m in moments[1:]]
    basis = []
    for n in range(limit+1):
        f = [Q(0)]*n + [Q(1)]
        for g in basis:
            projection = inner(f, g, shifted)/inner(g, g, shifted)
            for j, value in enumerate(g):
                f[j] -= projection*value
        assert all(inner(f, [0]*j+[1], shifted) == 0 for j in range(n))
        basis.append(f)
        target = inner(f, f, moments)
        minimum = inner(f, f, shifted)
        assert 2*(alpha+1)*target == (2*n+alpha+beta+2)*minimum
        assert 2*(alpha+1)*target != (2*n+alpha+beta+1)*minimum
        if alpha == beta == 0:
            assert 4**n * target == Q(4**n, comb(2*n+1, n)**2)


for a, b in [(0, 0), (Q(-1, 2), Q(-1, 2)), (Q(5, 3), Q(-1, 3)),
             (Q(-4, 5), Q(-2, 3)), (Q(1, 3), Q(7, 4))]:
    check(Q(a), Q(b), 12)
    print(f"p=2  alpha={a}  beta={b}  degrees 0..12 passed, 13 wrong ratios rejected")

for n in (16, 64, 256, 1024):
    scaled = Q(2*16**n, n*comb(2*n+1, n)**2)
    print(f"n={n:4d}  4^n J/n divided by (pi/2) = {float(scaled)/(pi/2):.8f}")
