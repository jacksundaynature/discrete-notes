"""Exact integration for rational step functions by clipping rectangles."""
from fractions import Fraction as Q
from itertools import product
from math import sqrt


def cut(vertices, a, b, bound):
    result = []
    for i, (x, y) in enumerate(vertices):
        u, v = vertices[i - 1]
        old = a*u + b*v - bound
        new = a*x + b*y - bound
        if (old > 0) != (new > 0):
            t = old / (old - new)
            result.append((u + t*(x-u), v + t*(y-v)))
        if new <= 0:
            result.append((x, y))
    return result


def area(boxes, scale, sign):
    (l, r, _), (b, t, _), first, second = boxes
    poly = [(l, b), (r, b), (r, t), (l, t)]
    for (lo, hi, _), (x, y) in zip((first, second), ((1, sign), (-1, sign))):
        poly = cut(poly, scale*x, scale*y, hi)
        poly = cut(poly, -scale*x, -scale*y, -lo)
    return sum((poly[i-1][0]*y - poly[i-1][1]*x
                for i, (x, y) in enumerate(poly)), Q(0)) / 2


def mass(step):
    return sum((hi-lo)*v*v for lo, hi, v in step)


def integral(step, scale, sign=1):
    total = Q(0)
    for box in product(step, repeat=4):
        term = area(box, scale, sign)
        for _, _, height in box:
            term *= height
        total += term
    return total


def ceiling_bound(scale):
    # scale = lambda / sqrt(2)
    lam = sqrt(2)*float(scale)
    s = max(lam, 1/lam)
    c = 1 + sqrt(2)
    k = 1
    if s < sqrt(2)*c*c:
        k = 2
        while s**k < c*c:
            k += 2
    return 1 - Q(1, (2*k+1)**2)


samples = [
    [(-1, 1, 1)],
    [(0, 2, 1)],
    [(-5, -2, 1), (-1, 0, 3), (0, 4, 2)],
    [(-12, -1, 1), (-1, 1, 4), (1, 12, 1)],
    [(-9, -8, 3), (-2, -1, 4), (0, 1, 1), (2, 3, 5)],
]
scales = [Q(1, 16), Q(1, 4), Q(1, 2), Q(2, 3), Q(3, 4), Q(1), Q(8)]
count = 0
for raw in samples:
    f = [tuple(map(Q, item)) for item in raw]
    for a in scales:
        value = integral(f, a)
        assert value == integral(f, 1/(2*a))/(2*a*a)
        ratio_sq = 2*a*a*value**2 / mass(f)**4
        assert 0 <= ratio_sq <= ceiling_bound(a)
        count += 1
        if a == Q(1, 16):
            print("scale 1/16, squared ratio", ratio_sq)
print("exact area, reciprocal and gap tests:", count)
assert integral(samples[0], Q(1, 2)) == 4
assert integral(samples[1], Q(1, 2)) == 2
assert integral(samples[1], Q(1, 2), -1) != 2
print("rejected sign independence for a one-sided interval")

# Omitting the Jacobian falsely predicts identical unnormalized integrals.
assert integral(samples[1], Q(1, 2)) != integral(samples[1], Q(1))
print("rejected reciprocal identity without the Jacobian")
