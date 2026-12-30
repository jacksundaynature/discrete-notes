"""Enclose the probability of a unique heaviest atom using rational arithmetic."""
from fractions import Fraction as F
from math import factorial


def exp_bounds(x):
    term = total = F(1)
    for k in range(1, 101):
        term *= x/k
        total += term
    assert x/102 < 1
    return total, total + term*x/101/(1-x/102)


def interval(t):
    lower = upper = F(0)
    for j in range(-16, 3):
        intensity = F(11, 10*t) * F(10)**j
        lo, hi = exp_bounds(10*intensity/90)
        scale = 10**25
        lower += F((scale*intensity/hi**10) // 1, scale)
        upper += F(1 + (scale*intensity/lo**10) // 1, scale)
    upper += F(11, 10*t) * F(10)**-17 * F(10, 9)
    first = F(1100, t)
    upper += factorial(100)*first/(10*first/9)**100/(1-F(10)**-99)
    assert 0 < upper-lower < F(2, 10**17)
    return lower, upper


for phase, digits in [(1, 4335183548703), (3, 3455945000215)]:
    left, right = interval(phase)
    assert F(digits, 10**13) < left < right < F(digits+1, 10**13)
    print(f"t={phase}: 0.{digits} < U(t) < 0.{digits+1}")


def overlap(first, second):
    return max(first[0], second[0]) <= min(first[1], second[1])


assert overlap(interval(1), interval(10))
assert not overlap(interval(1), interval(3))
print("shift by one level accepted; equal phases for 1 and 3 rejected")
