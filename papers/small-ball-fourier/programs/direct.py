"""Integrate phases on the input side, then count output windows."""
from math import cos, exp, fsum, log, pi, sin, sqrt
from itertools import product


def sample(power, tilt, scale, count):
    pairs = []
    for i in range(count):
        x = (i + 0.5) / count
        phase = scale * (x**power - x / 4)
        pairs.append((phase, exp(tilt * x)))
    return pairs


def measure(pairs, radius):
    pairs.sort()
    mass = fsum(w for _, w in pairs)
    real = fsum(w * cos(x) for x, w in pairs)
    imag = fsum(w * sin(x) for x, w in pairs)
    left = 0
    total = best = 0.0
    for x, weight in pairs:
        total += weight
        while x - pairs[left][0] > 2 * radius:
            total -= pairs[left][1]
            left += 1
        best = max(best, total)
    return abs(complex(real, imag)) / mass, best / mass


def require_violation(label, lhs, rhs):
    if lhs <= rhs:
        raise AssertionError("control failed to reject " + label)
    print("REJECT", label, "ratio %.5f" % (lhs / rhs))


peak = 0
for d, tilt, scale in product(range(1, 8), (-6, 0, 6), (1, 10, 100, 400)):
    h, q = measure(sample(d, tilt, scale, 32768), 1)
    if h > 80 * d**6 * q:
        raise AssertionError((d, tilt, scale))
    peak = max(peak, h / q)
print("one input: 84 grids, max H/Q %.6f" % peak)

for d in (2, 3, 5):
    for n in (128, 256, 512):
        a = sample(d, 3, 60, n)
        b = sample(d, -3, -40, n)
        h, q = measure([(x + y, w * v) for x, w in a for y, v in b], 1)
        expected = measure(a, 1)[0] * measure(b, 1)[0]
        if abs(h - expected) > 1e-11 or h > 10 * q:
            raise AssertionError((d, n, h, expected, q))
        print("pair d=%d n=%d H=%.7f sampled_Q=%.7f" % (d, n, h, q))

# A common centered interval works for every conditional scale.
for k in (1, 8, 64):
    mixture = [(s * (2 * (i + .5) / 4096 - 1), 1)
               for s in range(1, k + 1) for i in range(4096)]
    h, q = measure(mixture, 1)
    if h > 2 * q:
        raise AssertionError(k)
    print("symmetric mixture k=%d H=%.6f sampled_Q=%.6f" % (k, h, q))

# Equal boxes of width one at multiples of 2 pi.
# Q(r) <= min(1, 2r/k), so C=(2/k)^0.7 works.
for k in (64, 1024):
    comb = [(2 * pi * j + (i + .5) / 64, 1)
            for j in range(k) for i in range(64)]
    h, q = measure(comb, 1)
    if abs(q - 1/k) > 1e-12 or abs(h - 2*sin(.5)) > 0.00002:
        raise AssertionError(k)
    require_violation("arbitrary density k=%d K=6" % k, h, 6 * (2/k)**.7)

# Integrate the polygonal example directly in the uniform variable exp(X).
# On its left tail use y = 1+log(N*exp(X)), with exact tail integral.
for n in (32, 256, 4096, 65536):
    parts = 48
    imag = -2*pi/(1+4*pi*pi)
    for j in range(1, n):
        width = log(1 + 1/j)
        imag += fsum(sin(2*pi*log(1 + (i+.5)/(parts*j))/width)
                     for i in range(parts)) / parts
    t = 10*pi*n/7
    print("convex N=%d t*abs(Im)=%.6f" % (n, t*abs(imag)/n))
    if n == 65536:
        require_violation("convex endpoint K=3 C=2", t*abs(imag)/n, 6)
