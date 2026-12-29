"""Independent exact checks in the original simplex variables."""
from fractions import Fraction as F
from itertools import combinations
from math import comb


def xu_coefficients(limit):
    # Coefficients of e_k, k >= 3, in (-1)^n T_n, from Definition 4.1.
    coefficients = {3: -72}
    for n in range(4, limit + 1):
        lower = 3 - F(4, n)
        lower += sum(F(a * comb(n, k), n**k) for k, a in coefficients.items())
        coefficients[n] = n**n * ((-1)**n - lower)
    return coefficients


def diagonal(n, coefficients):
    # Power basis of (-1)^d T_d at n equal nonzero entries of total mass s.
    power = [F(-1), F(4), F(-4) + F(8 * comb(n, 2), n*n)]
    power.extend(F(coefficients[k] * comb(n, k), n**k) for k in range(3, n+1))
    return power


def certify(power):
    degree = len(power) - 1
    b = [sum(power[k] * comb(i, k) / comb(degree, k) for k in range(i+1))
         for i in range(degree+1)]

    def visit(row, depth):
        if min(row) >= -1 and max(row) <= 1:
            return 1
        if abs(row[0]) > 1 or abs(row[-1]) > 1 or depth == 0:
            raise ValueError("uncertified interval")
        left, right = [row[0]], [row[-1]]
        while len(row) > 1:
            row = [(a+b)/2 for a, b in zip(row, row[1:])]
            left.append(row[0])
            right.append(row[-1])
        return visit(left, depth-1) + visit(right[::-1], depth-1)

    return visit(b, 10)


def check_correction(n, coefficients):
    # Compare the true Bernstein coefficients with the old expression.
    weights = [F(2*(n-j)*(2*j-n+1), n*(n-1)) for j in range(n+1)]
    for j, weight in enumerate(weights):
        # Convert -2 + 6s - 4s^2 by factorial moments.
        assert weight == -2 + F(6*j, n) - F(4*j*(j-1), n*(n-1))
        old = F(2*(n-j)*(2*j-n), n*(n-1))
        assert weight - old == F(2*(n-j), n*(n-1))
    if n == 3:
        power = diagonal(2, coefficients)
        a = F(2, 3)
        correction = 2*(1-a)*(2*a-1)
        deficit = 1 + correction - sum(b*a**k for k, b in enumerate(power))
        assert deficit == F(4, 9) < weights[2] == F(2, 3)
    if n % 2 == 0:
        v = F(n-1, n)
        surplus = F(1, n*n) + (2-F(n, 2*(n-1))) * v**(n-1)
        assert surplus >= F(n+1, 2*n)
        for s in (F(n, n+1), F(1)):
            assert n*(1-(n-1)*(1-s)) >= 2*(2*s-1)


def moment_check(d, flip=False):
    # Aggregate over signs, enumerate each subset and each weak composition.
    def powers(n, total):
        if n == 1:
            yield (total,)
            return
        for first in range(total+1):
            for tail in powers(n-1, total-first):
                yield (first,) + tail

    nodes = []
    for j in range(1, d+1):
        for subset in combinations(range(d), j):
            weight = (-1)**(d-j) * j**(d-1)
            if flip and subset == (0,):
                weight *= -1
            nodes.append((set(subset), j, weight))
    count = 0
    for total in range(d):
        for exponent in powers(d, total):
            support = {i for i, power in enumerate(exponent) if power}
            value = sum(F(weight, j**total) for subset, j, weight in nodes
                        if support <= subset)
            if value:
                raise ValueError((exponent, value))
            count += 1
    full = sum(F(weight, j**d) for subset, j, weight in nodes if j == d)
    assert full == F(1, d)
    return count


def must_fail(test):
    try:
        test()
    except ValueError:
        return
    raise AssertionError("defective certificate accepted")


coeff = xu_coefficients(32)
for n in range(2, 33):
    check_correction(n, coeff)
print("Correction coefficients n=2..32, n=3 obstruction, even surplus and tail endpoints: OK")
for n in range(3, 33):
    expected = n * sum(comb(n, j)*j**(n-1) for j in range(1, n+1))
    assert coeff[n] == (-1)**n * expected
print("Xu recursion versus sum, n=3..32: OK")
print("Bernstein leaf counts, support sizes 1..24:",
      [certify(diagonal(n, coeff)) for n in range(1, 25)])
print("Lower moments, d=2..8:", [moment_check(d) for d in range(2, 9)])
print("r6 =", coeff[6], "  error =", F(1, coeff[6]))
must_fail(lambda: moment_check(5, True))
must_fail(lambda: certify(diagonal(6, {**coeff, 6: coeff[6]+1})))
print("Rejected flipped atom and increased sixth coefficient")
