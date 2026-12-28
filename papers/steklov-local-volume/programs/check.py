"""Exact finite checks. Run without optimization."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("assertions are required")


def test_deficit():
    rejections = {F(1, 5): 0, F(2): 0}
    cases = 0
    for n in range(1, 7):
        for core in (F(1, 3), F(1), F(4)):
            for shell in (F(1, 4), F(2), F(16)):
                for lam in (1, 7, 31):
                    for width in rejections:
                        p = lam * core**(n-2)
                        q = lam * width * shell**(n-2)
                        # Only the shell carries a gradient.
                        g = shell**n / width
                        gap = save(p, q, g)
                        assert gap == (p + q/2)**2 / (p + q/3 + g)
                        assert gap >= p**2 / (p + g)
                        rejections[width] += gap < p**2 / (p + g/4)
                        cases += 1
    assert cases == 324 and rejections == {F(1, 5): 78, F(2): 10}
    print("cutoff cases", cases, "doubled-width rejections", sum(rejections.values()))


def test_layers():
    cases = errors = 0
    for h in (4, 8, 16, 32):
        lo, hi = flux(1, F(1, 2), h)
        assert F(1, 24) - F(1, 240*h*h) <= h**3*(F(1, 2*h)-hi)
        assert h**3*(F(1, 2*h)-lo) <= F(1, 24)
        assert h**3*(F(1, 2*h)-lo) < F(1, 12)
        for n in range(3, 13):
            for a in (1, h**(n-2)):
                height = h*h
                length = F(a, height**(n-2))
                eps = F(1, height**(3*n))
                lo, hi = flux(n, length, height)
                assert 0 < lo <= hi < a
                assert a - lo/(1+eps*lo) <= F(a**3, 3*height**(2*n-2)) + eps*a*a
                errors += hi < a
                cases += 1
    assert errors == cases
    print("interval cases 4, wrong leading coefficients rejected 4")
    print("plateau cases", cases, "zero loss rejected", errors)


def test_strips():
    controls = 0
    for h in (4, 8, 16, 32, 64, 128):
        for n in (1, 2, 3, 5, 10):
            assert positive(h, n, True)
            controls += not positive(h, n, False)
    assert controls > 0
    print("ladder cases 30, weakened column rejections", controls)


def save(core, shell, gradient):
    # One constant core, with a linear ramp through a uniform shell.
    # Minimize in the value z on the core by three-point interpolation.
    def energy(z):
        return core*z*z + shell*(1+z+z*z)/3 + gradient*(1-z)**2

    linear = (energy(1)-energy(-1))/2
    quadratic = (energy(1)+energy(-1))/2-energy(0)
    return energy(1)-energy(0)+linear**2/(4*quadratic)


def flux(n, length, height):
    # lambda=1. Bound exp(2 length / height) using a geometric tail.
    x = 2*length/height
    term = total = F(1)
    for j in range(1, 15):
        term *= x/j
        total += term
    upper = total + term*x/15/(1-x/16)
    return tuple(height**(n-1)*(z-1)/(z+1) for z in (total, upper))


def positive(h, n, reinforced):
    # Two parallel chains with H intervals. Ground the bottom row.
    # Check E - H/22 times trapezoidal mass - H/32 times top mass.
    w = F(1, h**(2*n-1))
    left = w*h*(h**(2*n) if reinforced else 1)
    right = (1-w)*h
    a = b = c = F(0)
    for i in range(1, h+1):
        factor = 2 if i < h else 1
        loss = F(factor, 44) + (F(h, 32) if i == h else 0)
        aa = factor*left + h - w*loss
        bb = -h
        cc = factor*right + h - (1-w)*loss
        if i > 1:
            # Eliminate the preceding two variables by a Schur complement.
            det = a*c-b*b
            aa -= left*left*c/det
            bb += left*right*b/det
            cc -= right*right*a/det
        a, b, c = aa, bb, cc
        if a <= 0 or a*c <= b*b:
            return False
    return True


test_deficit()
test_layers()
test_strips()
