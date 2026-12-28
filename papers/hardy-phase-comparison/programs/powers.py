"""Integer arithmetic for the general example at p=4 and the odd cubic."""
from math import comb


def times(coeffs, shifts):
    out = [0]*(len(coeffs)+max(shifts))
    for offset, multiplier in shifts.items():
        for j, value in enumerate(coeffs):
            out[j+offset] += multiplier*value
    return out


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def fourth(residual):
    square = times(residual, dict(enumerate(residual)))
    return dot(square, square)


assert __debug__
for m in (1, 2, 3):
    for scale in (1, 392):
        unit = 1 if scale == 392 else 2
        phase = [0, -unit*scale]+[0]*m+[-(unit*scale//2)]
        inner = [unit]+[0]*(m-1)+[-unit]+phase[1:]
        gap = fourth(phase)-fourth(inner)
        if scale == 392:
            assert gap == [118937498, 118935930, 118935930][m-1]
            assert gap >= scale**3
        else:
            assert gap < 0
        print("m =", m, "R =", scale, "phase gap =", gap, "denominator", unit**4)

# Propagate the polynomial and its t derivative together, using
# P(t,z) = z^2 + z^4 + t(z - sign).
for sign in (1, -1):
    power, derivative = [1], [0]
    for k in range(1, 33):
        new = times(derivative, {2: 1, 4: 1})
        for i, val in enumerate(times(power, {1: 1, 0: -sign})):
            new[i] += val
        power = times(power, {2: 1, 4: 1})
        derivative = new
        slope = 2*dot(power, derivative)
        p = 2*k
        assert dot(power, power) == comb(p, k)
        assert 2*(p+2)*slope == -sign*p*(p-2)*comb(p, k)
        assert (slope == 0) == (p == 2)
        if p > 2:
            assert (slope < 0) == (sign == 1)
print("Even p from 2 to 64: both signs checked, only p=2 has zero slope.")
