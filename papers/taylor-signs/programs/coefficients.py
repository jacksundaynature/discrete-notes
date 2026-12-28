"""Check finite products by differentiation in the cosine variable."""
from fractions import Fraction as Q
from itertools import product
from math import comb


def multiply(f, g):
    result = {}
    for i, a in f.items():
        for j, b in g.items():
            result[i+j] = result.get(i+j, 0) + a*b
    return {i: a for i, a in result.items() if a}


def differentiate(poly, times=1):
    for _ in range(times):
        poly = {k-1: k*v for k, v in poly.items() if k}
    return poly


def trig_check(roots, odd, q):
    # u = cos x, f = sin(x)^odd P(u). Advance by minus two derivatives.
    poly = {0: 1}
    for a in roots:
        poly = multiply(poly, {0: a-1, 1: 1})
    for _ in range(q):
        poly = multiply(poly, {0: 1, 1: -1})
    for j in range(24):
        value = (-1)**q * sum(poly.values())
        if (j < q and value != 0) or (j >= q and value <= 0):
            return False
        new = {}
        for k, c in poly.items():
            new[k] = new.get(k, 0) + (k+odd)**2*c
            if k >= 2:
                new[k-2] = new.get(k-2, 0) - k*(k-1)*c
        poly = new
    return True


def line_check(roots, odd, q):
    poly = {2*q+odd: 1}
    for a in roots:
        poly = multiply(poly, {0: a, 2: -1})
    for j in range(len(roots)+1):
        d = differentiate(poly, 2*(j+q)+odd).get(0, 0)
        if (-1)**j*d <= 0:
            return False
    return True


def quartic(freq2):
    # Coefficients are polynomials in a, frequencies represent 2i times T.
    spectrum = {-2: {1: -1}, -1: {0: -1}, 1: {0: 1}, 2: {1: 1}}
    residual = {}
    for k, l, m in product(spectrum, repeat=3):
        term = multiply(multiply(spectrum[k], spectrum[l]), spectrum[m])
        t = k+l+m
        multiplier = {2: 1, -2: -1, 1: -freq2, -1: freq2}.get(-t, 0)
        for j, coeff in term.items():
            residual[j] = residual.get(j, 0) + multiplier*coeff
    return {k: Q(v, 16) for k, v in residual.items() if v}


count = 0
for size in range(1, 6):
    for roots in product((Q(1, 2), 2, 3), repeat=size):
        for odd, q in product(range(2), range(3)):
            if not trig_check(roots, odd, q) or not line_check(roots, odd, q):
                raise RuntimeError("positive-root check failed")
            count += 1
print(count, "cases per space passed, including initial zeros.")
expected = {0: Q(-3, 4), 1: Q(3, 4), 2: Q(-3, 2), 3: Q(3, 8)}
if quartic(2) != expected:
    raise RuntimeError("quartic moments")
print("Quartic residual in ascending order:", *[expected[j] for j in range(4)])
if trig_check([-1], 0, 0) or line_check([-1], 0, 0):
    raise RuntimeError("negative root passed")
if quartic(1) == expected:
    raise RuntimeError("wrong derivative multiplier passed")
print("Rejected a negative root in each space and a wrong frequency multiplier.")
