"""Compare the scalar bound with a search over oriented target geodesics."""
from math import acosh, atanh, cosh, sinh, tanh, sqrt, log, exp
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions")


def radius(p, direction, x):
    w = direction*tanh(x/2)
    return 2*atanh(abs((p+w)/(1+p*w)))


def bound(l, r, a, b):
    if a+b < l+r:
        return max(0, a-l, b-r)
    return acosh(max(1, (sinh(r)*cosh(a)+sinh(l)*cosh(b))/sinh(l+r)))


def possible(t, l, r, a, b):
    # At fixed t the left radius decreases and the right increases
    # with the real part of the unit direction.
    p = tanh(t/2)
    lo, hi = -1., 1.
    for _ in range(55):
        m = (lo+hi)/2
        if radius(p, complex(m, sqrt(1-m*m)), -l) >= a:
            lo = m
        else:
            hi = m
    direction = complex(lo, sqrt(1-lo*lo))
    return radius(p, direction, -l) >= a-1e-13 and radius(p, direction, r) >= b-1e-13


counts = [0, 0, 0]
for i, j in product(range(1, 6), repeat=2):
    for u, v in product(range(13), repeat=2):
        if abs(u-v) > i+j:
            continue
        l, r, a, b = i/4, j/4, u/4, v/4
        t = bound(l, r, a, b)
        counts[1 + (u+v > i+j) - (u+v < i+j)] += 1
        assert possible(t, l, r, a, b)
        if t > 1e-6:
            assert not possible(t-1e-6, l, r, a, b)
print("sum below, equal, above length:", *counts)

# Wrong interpolation using exp(t) in place of cosh(t).
h = log(2)
mid = radius(1/3, 1j, 0)
wrong = exp(radius(1/3, 1j, h))/cosh(h)
assert wrong > exp(mid) + 0.1
print("exponential control rejected")

# Re-evaluate three failures with a different choice of parameters.
for a, b, q, n, expected in [(2, -0.5, 0, 1, 1/8), (0.5, 0.5, log(8), 1, 1/16),
                              (0.5, 0.5, log(8), 2, 31/640)]:
    c = a*(cosh(q)+b)-b
    p = sqrt((c-1)/(c+1))
    margins = []
    for x in (-h, 0, h):
        s = radius(p, 1j, x)
        y = tanh(x/2)**n
        t = radius(tanh(q/2), 1j if n == 1 else 1, 2*atanh(y))
        margins.append(a*(cosh(t)+b)-b-cosh(s))
    assert max(abs(m-e) for m, e in zip(margins, [expected, 0, expected])) < 1e-12
    print("control margins", *(format(abs(m), ".8f") for m in margins))
