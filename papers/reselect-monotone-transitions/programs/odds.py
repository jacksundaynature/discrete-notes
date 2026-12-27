"""Exact harmonic formulas, adjacent-row products, and negative controls."""
from fractions import Fraction
from math import comb, factorial
import sys


def coefficients(n, i, k, j):
    # Scale each mass by n! (k-1)! and suppress the homogeneous monomials.
    base = max(i, k)
    stop, take = [], []
    for h in range(j):
        if h == base:
            stop.append(0)
            take.append(factorial(n) // (i * (n-i)))
            continue
        a = comb(base-1, h) * (factorial(n) // (n-h))
        t = sum(a // r for r in range(k, i))
        t += sum(a // r for r in range(base-h, n-h))
        stop.append(a)
        take.append(t)
    return stop, take


def evaluate(n, i, k, j, x):
    a, b = x.numerator, x.denominator
    powers = [a**h * (b-a)**(i-h) for h in range(i+1)]
    values = []
    for poly in coefficients(n, i, k, j):
        total = sum(w*v for w, v in zip(powers, poly))
        value, rem = divmod(total, factorial(k-1))
        assert rem == 0
        values.append(value)
    return values


def compare(path):
    rows = set()
    with open(path) as source:
        for line in source:
            n, i, x, k, j, a, t, c = line.split()
            n, i, k, j = map(int, (n, i, k, j))
            key = n, i, Fraction(x), k, j or i+1
            assert key not in rows
            rows.add(key)
            assert evaluate(n, i, k, j or i+1, Fraction(x)) == [int(a), int(t)]
    grid = [Fraction(t, 5) for t in range(6)] + [Fraction(1, 2), Fraction(3, 7)]
    expected = {(n, i, x, k, j)
                for n in range(2, 9) for i in range(n) for x in grid
                for k in range(1, n+1)
                for j in ([i+1] if k <= i+1 else range(1, i+2))}
    assert rows == expected
    print("exact tree comparisons", len(rows))


def check_rows(limit):
    comparisons = terms = 0
    for n in range(2, limit+1):
        for k in range(1, n):
            # At the cut use the full child column. Beyond it, the
            # polynomial depends on i only through the allowed cap.
            for j in range(1, k+2):
                i = j-1
                a, t = coefficients(n, i, k, j)
                b, u = coefficients(n, i, k+1, j)
                cross = [0] * (2*j-1)
                for h in range(j):
                    for g in range(j):
                        cross[h+g] += t[h]*b[g] - a[h]*u[g]
                assert min(cross) > 0, (n, k, j, cross)
                comparisons += 1
                terms += len(cross)
    print("N up to", limit, "row pairs", comparisons, "positive coefficients", terms)


def controls():
    a, t = evaluate(5, 2, 3, 3, Fraction(3, 5))
    b, u = evaluate(5, 2, 3, 3, Fraction(2, 5))
    assert a < t and b > u
    print("reverse filtering", a-t, b-u)
    a, t = evaluate(5, 3, 3, 4, Fraction(3, 7))
    omitted = factorial(5) * 3**3 // (factorial(2)*3*2)
    assert a < t and a > t-omitted
    print("drop boundary term", a-t, a-t+omitted)
    # Reweight by a non-geometric increment vector as in Remark 5.16.
    for k in (8, 9):
        a, t = coefficients(16, 6, k, 7)
        gap = (a[0]-t[0]) + 224*(a[6]-t[6]) // comb(16, 6)
        assert gap % factorial(k-1) == 0
        gap //= factorial(k-1)
        assert (gap > 0) == (k == 8)
        print("artificial rank weights", k, gap)


if __name__ == "__main__":
    compare(sys.argv[1])
    check_rows(40)
    controls()
