"""Floating-point cross-check from Fourier expansions on the imaginary axis."""
from decimal import Decimal as D, getcontext
from math import comb

getcontext().prec = 75
pi = D("3.141592653589793238462643383279502884197169399375105820974944592307816406286")


def multiply(series, factor):
    out = [0]*len(series)
    for n, value in factor.items():
        for j in range(len(series)-n):
            out[n+j] += value*series[j]
    return out


def coefficients(a, b, cutoff):
    # q = exp(2 pi i z). Pull the leading q^a out of the theta_2 power.
    series = [1] + [0]*(cutoff-a)
    half = {2*n*(n+1): 1 for n in range(cutoff) if 2*n*(n+1) <= cutoff}
    for _ in range(2*a):
        series = multiply(series, half)
    for count, sign in [(2*a, -1), (4*b, 1)]:
        theta = {2*n*n: (2 if n else 1)*sign**n for n in range(cutoff)
                 if 2*n*n <= cutoff}
        for _ in range(count):
            series = multiply(series, theta)
    return [0]*a + series


def normalized(a, b, cutoff):
    k = 2*(a+b)
    w = k-2
    series = coefficients(a, b, cutoff)
    # Integrate t^j exp(-pi n t / 2) on [1,infinity) by parts.
    high = [D(0)]*(w+1)
    for n, coeff in enumerate(series):
        if not coeff:
            continue
        rate = pi*n/2
        boundary = (-rate).exp()
        value = D(0)
        for j in range(w+1):
            value = (boundary + j*value)/rate
            high[j] += coeff*value
    # Inversion of the theta constants gives G(i/t) = t^k G(it).
    moments = [high[j] + high[w-j] for j in range(w+1)]
    return [(-1)**(j//2)*comb(w, j)*moments[w-j]/moments[w]
            for j in range(0, w+1, 2)]


def test(a, b, expected=None):
    k = 2*(a+b)
    p = normalized(a, b, 96)
    longer = normalized(a, b, 144)
    tol = D("1e-32")
    assert max(abs(x-y) for x, y in zip(p, longer)) < tol
    value = sum(longer)
    slope = sum(2*j*c for j, c in enumerate(longer))
    if expected:
        assert len(expected) == len(p)
        assert max(abs(x-y) for x, y in zip(longer, expected)) < tol
    if a == 1:
        assert abs(value) < tol
        if k % 4 == 2:
            assert abs(slope) < tol
    else:
        assert abs(value) > 1
    def display(x):
        return "below tolerance" if abs(x) < tol else format(x, ".5E")

    print("a=%d k=%2d  R(1)=%s  R'(1)=%s" %
          (a, k, display(value), display(slope)))


if not __debug__:
    raise RuntimeError("Assertions must be enabled")
for b in range(1, 13):
    test(1, b, {1: [1, -1], 2: [1, -2, 1]}.get(b))
test(2, 1, [1, -4, 1])
print("Oldform rejected. Numerical checks only, no certified error bounds.")
