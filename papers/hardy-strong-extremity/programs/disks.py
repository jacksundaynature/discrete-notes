"""Schwarz reduction on integer numerator-denominator pairs."""
from fractions import Fraction
from math import gcd


def possible(pairs):
    # Each triple (q,a,b) means input 1-1/q, prescribed output a/b.
    while pairs:
        q, a, b = pairs.pop(0)
        if abs(a) >= b:
            return abs(a) == b and all(c*b == a*d for _, c, d in pairs)
        new_pairs = []
        for h, c, d in pairs:
            num = (c*b - a*d) * (q+h-1)
            den = (b*d - a*c) * (h-q)
            divisor = gcd(num, den)
            if den < 0:
                divisor = -divisor
            new_pairs.append((h, num//divisor, den//divisor))
        pairs = new_pairs
    return True


def test(m):
    # Alternate the smallest and largest remaining arguments.
    order = list(range(m+1))
    indices = []
    while order:
        indices.append(order.pop(0))
        if order:
            indices.append(order.pop())
    points = [1 - Fraction(1, 2**k) for k in indices]
    r = max(points)
    cap = 1 + (1-r)/2
    values = []
    steps = []
    for z in points:
        value = 1
        for t in points:
            if t:
                value *= (t-z)/(1-t*z)
        values.append(value)
        p = (1 + (r-z)/(1-r*z))/2
        steps.append((1-p)**2/2)
    late = steps[points.index(r)]
    assert late == Fraction(1, 8)

    def outcomes(limit, perturbation):
        result = ''
        for sign in [-1, 1]:
            data = []
            for k, v, d in zip(indices, values, perturbation):
                u = (v+sign*d)/limit
                data.append((2**k, u.numerator, u.denominator))
            result += 'Y' if possible(data) else 'N'
        return result

    regular = outcomes(cap, steps)
    tight = outcomes(Fraction(1), steps)
    constant = outcomes(cap, [1]*len(points))
    assert regular == 'YY' and 'N' in tight and constant == 'NN'
    print(m, cap-1, late, regular, tight, constant)


# Known singular case and an inconsistent perturbation at a saturated node.
assert possible([(1, 0, 1), (2, 1, 2), (4, 3, 4)])
assert not possible([(1, 0, 1), (2, 1, 2), (4, 2, 3)])
print("m excess last_step allowed unit constant")
for size in range(2, 19):
    test(size)
