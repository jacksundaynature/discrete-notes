"""Rational checks for the ternary example. Run with Python 3.9+."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product

r = F(8, 9)
s = F(3, 4)
d = 1 - r
b = r - s


def trial(prob):
    # Enumerate the three ordered slots of a branching root.
    masses = [s, 1 - prob, prob - s]
    result = [F(0)] * 4
    for slots in product(range(3), repeat=3):
        weight = prob
        for i in slots:
            weight *= masses[i]
        good = slots.count(0)
        leaves = slots.count(1)
        if good >= 2:
            result[0] += weight
            result[1 + leaves + (good == 3) * 2] += weight / s
    return tuple(result)


def remove(state, group, opened_leaf=False, opened=False):
    # A group stores the remaining size and the number of uninspected
    # original slots (including cuts). Zero in the latter means all good.
    rest = list(state)
    rest.remove(group)
    size, unknown = group
    if size > 1:
        if opened_leaf:
            unknown = 0
        elif opened and unknown:
            unknown -= 1
        rest.append((size - 1, unknown))
    return tuple(sorted(rest))


@lru_cache(None)
def cut(state, turns):
    if not state:
        return F(1)
    return max(game(remove(state, group), turns) for group in set(state))


@lru_cache(None)
def game(state, turns):
    if not state:
        return F(1)
    if not turns:
        return F(0)
    choices = []
    for group in set(state):
        _, unknown = group
        leaf = d / (s + unknown * d) if unknown else F(0)
        rest = remove(state, group, opened=True)
        good_value = c * cut(tuple(sorted(rest + ((2, 0),))), turns - 1)
        good_value += (e + j) * cut(tuple(sorted(rest + ((3, 3),))), turns - 1)
        dead_value = cut(remove(state, group, True, True), turns - 1)
        choices.append(leaf * dead_value + (1 - leaf) * good_value)
    return min(choices)


def cap(k, prob):
    # Exact mean by child type (below K-1, exactly K-1, at least K).
    u = F(1)
    for _ in range(k - 1):
        u = prob * u**2 * (3 - 2*u)
    v = prob * u**2 * (3 - 2*u)
    mass = (1-u, u-v, v)
    total = F(0)
    for slots in product(range(3), repeat=3):
        if slots.count(0) >= 2:
            continue
        weight = prob
        for i in slots:
            weight *= mass[i]
        total += weight * slots.count(2)
    return total / v


def sign(k, numerator):
    # Directed rounding for deep iterates, exploiting monotonicity.
    scale = 10**50
    den = 10**10
    lo = hi = scale
    divisor = den * scale**2
    for _ in range(k - 1):
        lo = numerator * lo**2 * (3*scale - 2*lo) // divisor
        hi = (numerator * hi**2 * (3*scale - 2*hi) + divisor - 1) // divisor
    target = 2 * divisor
    if 3*numerator * lo * (2*scale - lo) > target:
        return 1
    if 3*numerator * hi * (2*scale - hi) < target:
        return -1
    raise ArithmeticError("increase precision")


def checks():
    assert (s, c, e, j) == (F(3,4), F(5,18), F(2,9), F(1,2))
    assert d + r * (1 - s)**3 == F(1,8)
    h = s / (s+d)
    z = F(2,3)
    moment = h*(c + (e+j)*z) + (1-h)/z**2
    assert moment == F(59,62)
    assert s*e/3 == F(1,18) and s*e**2/9 == F(1,243)
    print("critical good, neutral, leaf:", s, b, d)
    print("conditional two clean, two plus leaf, three good:", c, e, j)
    print("posterior floor, exponential factor:", h, moment)
    print("gap lower bounds:", s*e/3, s*e**2/9)
    assert game(((2,3),), 1) == F(4,39)
    assert game(((2,0),), 1) == 0
    assert game(((1,0),), 2) == e/3
    for turns in range(1, 10):
        p = 1-s + s*(c*game(((1,0),), turns) + (e+j)*game(((2,3),), turns))
        bar = 1-s-3*r*s*(1-s)**2 + 3*r*s*(1-s)**2*game(((1,0),), turns)
        bar += s*(c*game(((2,0),), turns) + (e+j)*game(((3,3),), turns))
        assert p <= 1-s/3 and bar <= 1-s/3
        print("horizon", turns, "p, pbar lower bounds (rounded)", f"{float(p):.8f}", f"{float(bar):.8f}")
    for prob in [F(2,3), F(4,5), r]:
        u = F(1)
        for k in range(1, 6):
            assert cap(k, prob) == 3*prob*u*(2-u)
            u = prob*u**2*(3-2*u)
    for k in (1, 2, 3, 5, 10, 20, 40):
        low, high = 0, 10**10
        while high - low > 1:
            mid = (low + high)//2
            if sign(k, mid) > 0:
                high = mid
            else:
                low = mid
        assert sign(k, low) < 0 < sign(k, high)
        print("cap", k, "threshold in", low, high, "units of 1e-10")
    print("controls (each false equality must be rejected)")
    for name, actual, wrong in [
        ("cut reveals the deleted type", game(((2,3),), 1), 0),
        ("always two good in a triple", game(((2,3),), 1), F(1,3)),
        ("ignore the cap conditioning", cap(2,F(2,3)), 2),
        ("use stronger exponential decay", h*(c+(e+j)/2)+(1-h)*4, 1),
    ]:
        assert actual != wrong
        print(name, actual, "!=", wrong)


_, c, e, j = trial(r)
if __name__ == "__main__":
    checks()
