"""Exact checks for the rotational polynomial and the contact inequality."""
from fractions import Fraction as Q


def laplacian(terms, d):
    # Each key (i,j) denotes s^i y^j in the original, unscaled metric.
    result = {}
    for (i, j), value in terms.items():
        if i:
            key = i - 1, j
            factor = 2 * a * i * (d + 2 * i - 2)
            result[key] = result.get(key, 0) + factor * value
        if j >= 2:
            key = i, j - 2
            result[key] = result.get(key, 0) + j * (j - 1) * value
    return {key: v for key, v in result.items() if v}


def check(condition):
    if not condition:
        raise AssertionError("identity failed")


def reject(condition):
    if condition:
        raise AssertionError("bad control passed")


for d in range(1, 33):
    a = Q(1, 100 * (d + 2))
    torsion = {(0, 1): 1, (0, 2): -Q(1, 2), (1, 1): -1,
               (2, 0): -Q(1, 2), (0, 3): a * d / 3,
               (1, 2): a * (d + 2), (0, 4): -a**2 * d * (d + 2) / 6}
    check(laplacian(torsion, d) == {(0, 0): -1})
    damaged = torsion.copy()
    del damaged[0, 4]
    reject(laplacian(damaged, d) == {(0, 0): -1})
    # On one coordinate line s=a*x^2, y starts in degree four.
    check(torsion[2, 0] * a**2 + torsion[0, 1] * a**2 / 2 == 0)
    gxx = 2 * a * torsion[1, 1]
    for support in (-2, -1, 0, 1, 2):
        # Second derivative of support/g^2 at the bottom (g=1, g'=0).
        rate = -2 * support * gxx
        check(rate == 4 * a * support)
        if support:
            reject(-rate == 4 * a * support)
print("n = 2..33: Laplacian, bottom jet and five support values passed")
print("missing quartic and reversed nonzero speed controls rejected")

# Compare the chain-rule expression with the simplified contact bound.
count = 0
for s in (Q(1, 3), Q(1), Q(3)):
    for B in (Q(0), Q(1), Q(17), Q(200)):
        A = B + Q(1, 2)
        F = A / s
        for q in (Q(0), B / 2, B):  # q = (p dot e)^2
            for b in (F / 100, F / 4):
                for r in (Q(-3), Q(0), Q(2)):
                    # At contact grad f_e = b e, grad b = r p.
                    second = (A * b / s**2 + 2 * r * B / s + 2 * A * q / s**3
                              + 4 * b * q / s**2 + 2 * b**2 / s)
                    n = 3
                    linear = -4*q/s * (A/s**2 + 2*b/s - r)
                    quadratic = 2*q/s**2 * (F-n*b)
                    bound = second + linear + quadratic
                    reduced = ((2*B+4*q)*r/s + (A-(4+2*n)*q)*b/s**2
                               + 2*b**2/s)
                    check(bound == reduced)
                    if q:
                        reject(second + linear == reduced)
                    count += 1
print(count, "rational contact substitutions passed, nonzero square omissions rejected")
