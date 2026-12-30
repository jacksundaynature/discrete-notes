"""Gaussian integrals by determinants, geometric tests and negative controls."""
from itertools import product
from math import ceil, log, sqrt, isclose, pi, erf
from fractions import Fraction as Q


def ratio(lam, d, inputs):
    # A list of widths denotes a sum of unit L2 Gaussians.
    def squared_norm(widths):
        return sum((2*a*b/(a*a+b*b))**(d/2) for a, b in product(widths, repeat=2))

    norm_product = 1.
    for widths in inputs:
        norm_product *= sqrt(squared_norm(widths))
    total = 0.
    for a, b, e, h in product(*inputs):
        diagonal = lam**2*(e*e + h*h)/2
        cross = lam**2*(e*e - h*h)/2
        determinant = (a*a+diagonal)*(b*b+diagonal) - cross**2
        total += (4*lam**2*a*b*e*h/determinant)**(d/2)
    return total / norm_product


def shared(lam, d, widths):
    return ratio(lam, d, [widths]*4)


c = 1+sqrt(2)
threshold = sqrt(2)*c*c
cap = sqrt(8/9)
for d in (1, 2, 5, 10):
    for lam in (0.01, 0.1, 1/threshold, 0.3, 0.9, 0.999, 1., 1.1, 2., 10., 100.):
        assert isclose(ratio(lam, d, [[lam], [lam], [1.], [1.]]), 1., abs_tol=1e-11)
        single = shared(lam, d, [1.])
        assert isclose(single, (2*lam/(1+lam**2))**d, rel_tol=1e-11)
        if lam == 1:
            continue
        s = max(lam, 1/lam)
        k = 1 if s >= threshold else 2*ceil(log(c)/log(s))
        bound = sqrt(1-1/(2*k+1)**2)
        for widths in ([1.], [1., lam], [0.5, 1., 2., lam]):
            result = shared(lam, d, widths)
            assert isclose(result, shared(1/lam, d, widths), abs_tol=1e-10)
            assert result <= bound
        if lam == 0.1:
            print("d =", d, "single %.8f  mixture %.8f" % (single, shared(lam, d, [1., lam])))
print("Gaussian checks: 4 dimensions, 11 scales, 3 shared families")

assert shared(1., 1, [1.]) > cap
assert ratio(.1, 1, [[.1], [.1], [1.], [1.]]) > cap
assert shared(.1, 1, [1., .1]) > shared(.1, 1, [1.])
truncated_mass = erf(8*sqrt(2*pi))/sqrt(2)
assert abs(truncated_mass - .5) > .2
print("rejected a unit-scale gap, an independent gap, single Gaussian optimality and squared norm 1/2 in dimension one")

# Direct arithmetic with unscaled sums and differences.
def comparable(a, b):
    return max(a, b) < (3+2*sqrt(2))*min(a, b)


def norm2(v):
    return sum(x*x for x in v)


def rotate(x, y):
    return tuple(a+b for a, b in zip(x, y)), tuple(b-a for a, b in zip(x, y))


outside = 0
for coords in product(range(-6, 7), repeat=4):
    x, y = coords[:2], coords[2:]
    if not any(coords):
        continue
    u, v = rotate(x, y)
    assert rotate(u, v) == (tuple(2*a for a in y), tuple(-2*a for a in x))
    assert norm2(u)+norm2(v) == 2*(norm2(x)+norm2(y))
    if not comparable(norm2(x), norm2(y)):
        outside += 1
        assert comparable(norm2(u), norm2(v))
print("cone inclusions checked on", outside, "outside pairs in dimension two")
u, v = rotate((1, 0), (0, 1))
assert comparable(norm2(u), norm2(v))
assert max(abs(1+1), abs(1-1))/sqrt(2) > 1
print("rejected cone exchange and max-norm preservation for one rotation")

count = 0
for x, y in product(range(-60, 61), repeat=2):
    if abs(x) == abs(y):
        continue
    if abs(x) > abs(y):
        x, y = y, x
    for sign in (-1, 1):
        assert sign*(x+3*sign*y)*y > y*y
    count += 1
assert abs(-2) < abs(3) and abs(-2+3) <= abs(3)
print("shear tests after coordinate exchange:", count, "points, both signs")
print("rejected the same inclusion for shear coefficient one")

# A two-arrow control. U shifts disjoint normalized dyadic annuli.
for m in (1, 2, 8, 32, 128):
    overlap = sum(Q(1, m) for j in range(m) if j+1 < m)
    assert overlap == 1-Q(1, m)
assert overlap**2 > Q(8, 9)
print("two-arrow overlap at 128 annuli:", overlap, "rejects the four-arrow cap")
