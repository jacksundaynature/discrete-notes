"""Reproduce the finite checks. Run without Python's -O flag."""
from fractions import Fraction as Q
from mpmath import mp
from exact import coefficients, enclosure
from boundary import solve

if not __debug__:
    raise RuntimeError("Enable assertions")

p = Q(3, 2)
c = coefficients(p, 20)
assert c[1:4] == [Q(50, 729), Q(17071, 531441), Q(22314248, 1162261467)]
assert all(v > 0 for v in c[1:])
assert coefficients(Q(1), 6) == [0]*7
assert coefficients(Q(2), 6)[1] == Q(1, 8)
low, high = enclosure(c)
left = Q("5.7422891323029732759344840")
right = Q("5.7422891323029732759344842")
assert left < low < high < right
print("p=3/2, c1 to c3:", *c[1:4])
print("p=3/2, a=1/2, N=20: inside the stated rational interval")
bad = coefficients(p, 6, drop=True)
assert bad[:3] == c[:3]
assert c[3]-bad[3] == Q(108580, 387420489)
assert enclosure(bad)[1] < low
print("Truncated negative modes detected, c3 loss:", c[3]-bad[3])

mp.dps = 75
half = mp.mpf("0.5")
d = 2*half/(1+half**2)
slit = 4*mp.ellipk(d*d)/mp.ellipk(1-d*d)
disk = 2*mp.pi/mp.log(2)
def real(q):
    return mp.mpf(q.numerator)/q.denominator

for a, s, target, tol in [
        (half, half, disk, "1e-45"),
        (half, 0, slit, "1e-24"),
        (mp.mpf("0.4"), mp.mpf("0.1"), None, "1e-23"),
        (half, mp.mpf("0.25"), None, "1e-23"),
        (half, half*(mp.sqrt(2)-1), real((left+right)/2), "1.1e-25"),
        (mp.mpf("0.8"), mp.mpf("0.3"), mp.mpf("10.15585205509004"), "1e-11")]:
    compare_series = target is None or a > half
    if compare_series:
        shape = 2-4*mp.atan(s/a)/mp.pi
        degree = 20 if a <= half else 45
        terms = coefficients(shape, degree)
        modulus = mp.log(shape/a)-mp.fsum(v*a**(4*i) for i, v in enumerate(terms))
        remainder = (mp.log(shape)-sum(terms))*a**(4*degree+4)
        lower, upper = 2*mp.pi/modulus, 2*mp.pi/(modulus-remainder)
        print("Series degree and rounded bounds", degree, mp.nstr(lower, 30), mp.nstr(upper, 30))
        if target is None:
            target = lower
    for n in ((20, 44, 64) if a > half else (20, 44)):
        cap, residual = solve(a, s, n)
        print("a, s, n, capacity, sampled residual, reference difference",
              mp.nstr(a, 5), mp.nstr(s, 9), n, mp.nstr(cap, 29),
              mp.nstr(residual, 4), mp.nstr(abs(cap-target), 4))
    assert abs(cap-target) < mp.mpf(tol)
    if compare_series:
        assert lower < cap < upper
    assert abs(cap/2-target) > 1
assert 2*mp.pi/mp.log(3) < real(low)
print("Half flux and leading term alone rejected")
