"""Rational enclosures for all constants in the occupancy proof."""
from fractions import Fraction as R
from math import factorial


def exp_bounds(x):
    term = low = R(1)
    for j in range(1, 33):
        term *= x / j
        low += term
    return low, low + term * x / (33 - x)


def negative(x):
    low, high = exp_bounds(R(x))
    return 1 / high, 1 / low


def q_lower(x):
    return R(3, 2) * (1 - negative(x)[1])


def check_split(s):
    assert q_lower(s) > 1 - negative('2.5')[0], "split"
    assert R(s) < R('.96')


def endpoint(w, log_bound, radius):
    # For an upper bound, use a lower bound on each exponential of a log bound.
    assert exp_bounds(R('2.252'))[0] > R(256, 27)
    assert exp_bounds(R('2.327'))[0] > 1 + exp_bounds(R(5))[1] * (exp_bounds(radius)[1] - 1), "occupancy"
    assert exp_bounds(log_bound)[0] > w / R('.06')
    result = R('.563') + R('2.327') + w * (log_bound - 1) - 5 * q_lower(w)
    assert result < -R('.01')
    return result


assert q_lower('.87') > max(R('.87'), 1 - negative(2)[0])
assert q_lower('1.10') > 1
check_split('.95')
for a, threshold in [(R(2), R('.96')), (R('2.5'), R('1.16'))]:
    low, high = negative(a)
    partial = sum(a**j / factorial(j) for j in range(3))
    assert 1 - low * (partial + a**3 / 6) < R(1, 4) < 1 - high * partial
    mass = R(3, 4) + a - 3 + low * (3 + 2*a + a*a/2)
    assert mass > threshold
    print("quarter mass at", a, "exceeds", threshold)
for w, cap in [(R('.87'), R('2.675')), (R('1.10'), R('2.909'))]:
    bound = endpoint(w, cap, R('.06'))
    print("w =", w, "upper bound rounded up to 1/1000000:", -((-bound*10**6)//1), "/ 1000000")

assert R(1, 2) - R(3, 2)*negative('.94')[0] + negative('2.5')[1] < 0
for label, test in [('split', lambda: check_split('.94')),
                    ('occupancy', lambda: endpoint(R('.87'), R('2.675'), R('.08')))]:
    try:
        test()
    except AssertionError as error:
        assert str(error) == label
        print("rejected control:", label)
    else:
        raise RuntimeError("control survived")
