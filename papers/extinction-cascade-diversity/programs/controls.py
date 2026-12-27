"""Exact checks for the first-carrier rule and two invalid generalizations."""
from fractions import Fraction as Q
from itertools import product
from math import comb


def alive(leaves, clocks, g):
    # Residual exponential thresholds divided by the current rates.
    residual = {i: clocks[i] for i in leaves}
    time = Q(0)
    while residual:
        x = min(residual, key=residual.get)
        step = residual.pop(x)
        time += step
        if time > 1:
            residual[x] = step
            break
        for y in residual:
            multiplier = g if x//2 == y//2 else Q(1)
            residual[y] = (residual[y] - step) / multiplier
    return set(residual)


def check_masks():
    # Four leaves, two cherries. Check every distinguished leaf and every
    # subset of its earlier leaves, with fixed marks.
    tips = range(4)
    clocks = (Q(1, 4), Q(3, 4), Q(5, 4), Q(7, 4))
    for g in (Q(2), Q(1), Q(1, 2)):
        failures = 0
        for marks in product(clocks, repeat=4):
            full = alive(tips, marks, g)
            for o in tips:
                for mask in range(1 << o):
                    small = [x for x in tips if not (mask >> x) & 1]
                    if o in full and o not in alive(small, marks, g):
                        failures += 1
        print('multiplier', g, 'deletion violations out of 3840:', failures)
        assert (failures > 0) == (g < 1)


def check_blocks():
    # Yule tree at log(2), feature age log(4/3), no losses.
    # Given n, each gap is independently shallow with probability 1/2.
    # Count clade starts in ordered trees directly, including both endpoints.
    for n in range(1, 13):
        direct = [Q(0)]*(n+1)
        for gaps in product((0, 1), repeat=n-1):
            i = 0
            for j, wall in enumerate(gaps + (1,), 1):
                if wall:
                    direct[j-i] += Q(1, 2**(2*n-1))
                    i = j
        # For a pointed leaf, independent geometric counts left and right.
        # The first gap on the left must be a boundary at feature age.
        for k in range(1, n+1):
            expect = Q(0)
            for left in range(n-k+1):
                right = n-1-left
                boundary = Q(1, 2) if left else 1
                end = Q(1, 2) if right > k-1 else 1
                expect += Q(1, 2**n) * boundary * Q(1, 2**(k-1)) * end
            assert direct[k] == expect
        assert sum(direct) == Q(n+1, 2**(n+1))
    # Deliberately credit every carrier instead of the first.
    assert sum(k*direct[k] for k in range(1, n+1)) > sum(direct)
    print('clade starts and sizes: 4095 gap words, 78 masses agree')
    print('counting every carrier rejected at n=12')


def fixed_tree():
    # H=2, h=1, response 2 inside the cherry, 1 outside.
    # t=log(16). Bound t using log(2) < 3/4.
    # After cancelling the common pendant weight the denominator is 5.
    # The difference is affine in t, so checking the endpoints suffices.
    for t in (Q(2), Q(3)):
        s, p, both = Q(1, 16), (1+t)/256, Q(1, 256)
        sr = (s+2*p)/3
        for q in (1, Q(1, 2)):
            fd = ((1+q)*s + 2*p + 2*p-q*both)/5
            assert (fd < sr) == (q == Q(1, 2))
    print('fixed three-tip tree: FD > SR at zero loss, FD < SR at loss log(2)')


if __name__ == '__main__':
    check_masks()
    check_blocks()
    fixed_tree()
