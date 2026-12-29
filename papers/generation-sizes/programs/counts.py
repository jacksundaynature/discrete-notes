"""Exact coefficients of depth-two Poisson probabilities, by child counts."""
from fractions import Fraction as F
from math import factorial
from collections import defaultdict
from itertools import product


def moment(order, power):
    # Integrate the polynomial derivative coefficient by coefficient.
    total = F()
    for degree, coeff in [(2, 1), (3, -2), (4, 1)]:
        factor = factorial(degree) // factorial(degree - order)
        total += F(coeff * factor, power + degree - order + 1)
    return total


def signed(powers, cross=-1):
    a, b, c = powers
    return (moment(0, a) * moment(2, b) * moment(0, c)
            + cross * moment(1, a) * moment(0, b) * moment(1, c))


def linear(constant, *coeffs):
    row = {(0, 0, 0): constant}
    for i, v in enumerate(coeffs):
        if v:
            row[tuple(int(i == j) for j in range(3))] = v
    return row


def multiply(p, q):
    out = defaultdict(int)
    for u, x in p.items():
        for v, y in q.items():
            out[tuple(i+j for i, j in zip(u, v))] += x*y
    return {k: v for k, v in out.items() if v}


def enumerate_counts(rows, degrees, limit, cross=-1):
    # Key the product by the power of r=exp(-lambda) from all children.
    # The degree list is in units of lambda. Ordered lists give a common n!.
    states = {0: {(0, 0, 0): 1}}
    for n in range(limit+1):
        yield {d: sum(v*signed(key, cross) for key, v in poly.items())
               for d, poly in states.items()}
        nxt = defaultdict(lambda: defaultdict(int))
        for d, poly in states.items():
            for row, h in zip(rows, degrees):
                for key, coeff in multiply(poly, row).items():
                    nxt[d+h][key] += coeff
        states = nxt


def fork(rows, degrees):
    # Require each of two children to have one child, ignoring level three.
    total = defaultdict(F)
    for i, j in product(range(len(rows)), repeat=2):
        poly = multiply(rows[i], rows[j])
        integral = sum(v*signed(key) for key, v in poly.items())
        total[degrees[i]+degrees[j]] += integral*degrees[i]*degrees[j]/2
    return {k: v for k, v in sorted(total.items()) if v}


cube = [linear(0, 1, 0, 0), linear(0, 0, 1, 0), linear(0, 0, 0, 1)]
shifted = [linear(1, *p) for p in [(1, 0, 0), (0, 1, 0), (0, 0, 1)]]
positive = [linear(2, -1, 0, 0), linear(2, 1, -1, 0),
            linear(2, 0, 1, -1), linear(2, 0, 0, 1), linear(2, 0, 0, 0)]
mass = F(1, 30**3)
for name, rows, degrees, expected in [
        ("terminal", cube, [0, 1, 2], {2: mass}),
        ("shifted", shifted, [1, 2, 3], {4: mass}),
        ("positive", positive, [1, 2, 3, 4, 2], {4: mass, 5: -2*mass, 6: mass})]:
    records = list(enumerate_counts(rows, degrees, 12))
    assert all(v == 0 for record in records for v in record.values())
    witness = fork(rows, degrees)
    assert witness == expected
    print(name, "n=0..12, zero coefficients:", sum(map(len, records)))
    print("fork coefficients by exponent:", {i: str(v) for i, v in witness.items()})

for label, degrees, sign in [("changed degree", [1, 2, 3, 5, 2], -1),
                             ("changed sign", [1, 2, 3, 4, 2], 1)]:
    bad = list(enumerate_counts(positive, degrees, 2, sign))[2]
    nonzero = {i: str(v) for i, v in sorted(bad.items()) if v}
    assert nonzero
    print("equality rejected at n=2:", label, nonzero)
