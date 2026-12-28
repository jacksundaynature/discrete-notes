"""Cross-checks and deliberate failures. Run without -O."""
from fractions import Fraction
from math import isqrt
from itertools import combinations
from intervals import sums, propagate, initial
from bands import test


def tree_test(a, r, children):
    def reciprocal(branch):
        q = a-1-len(branch)-sum(map(reciprocal, branch), Fraction())
        if q <= 0 or len(branch) >= r:
            raise ValueError
        return 1/q
    try:
        return len(children) == r and sum(map(reciprocal, children), Fraction()) == a-r
    except ValueError:
        return False


def example():
    leaf = ()
    x = (leaf,)*2
    y = (leaf,)*3
    w, u = (y,y), (x,x,x)
    branches = (x,x,x,(w,u))
    assert tree_test(6, 4, branches)
    assert not tree_test(6, 4, branches[:-1])
    assert not tree_test(6, 4, (x,x,x,(w,w)))
    assert not tree_test(6, 4, (x,x,x,(leaf,)*4))
    print("example accepted; deletion, substitution, excessive degree rejected")


def direct():
    # The first row has only one possible parent label. Check the next
    # layer by exact rational addition with no modular filtering.
    for a in range(4, 18):
        for d in range(1, isqrt(4*a-1)-1):
            r = a-d
            assert (d+2)**2 < 4*a and 1 <= d <= r
            if (a-1)%d == 0 and d*d <= a-1:
                branch = ((),)*((a-1)-(a-1)//d)
                assert tree_test(a, r, (branch,)*r)
    print("uniform stars of branches accepted for all applicable pairs through 17")


def sum_test():
    checks = 0
    for length in range(2, 7):
        for values in combinations(range(1, 11), length):
            possible = {0}
            for n in range(1, 9):
                possible = {u+v for u in possible for v in values}
                for b in (0, 1):
                    result = sums(values, n, b)
                    if result:
                        l, u, step = result
                        assert l <= u and (u-l)%step == 0
                        assert set(range(l, u+1, step)) <= possible
                        checks += 1
    assert sums({2,4,6}, 8, 1) is None
    assert 17 not in {2*i+4*j+6*(8-i-j) for i in range(9) for j in range(9-i)}
    print("progressions checked by enumeration:", checks, "; wrong parity rejected")


def negative():
    assert not test(351, 35, 37, 35, 6, 35, 39)
    assert not initial(18, 6, 10000000)
    assert 7 - Fraction(10, 1) / Fraction(3, 2) < 1
    try:
        propagate(18, 6, 100, [(100, 150)])
    except ValueError as error:
        assert error.args[0][0] == 18
    else:
        raise AssertionError("unreachable targets accepted")
    print("invalid block, empty seed and incomplete propagation rejected")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("assertions required")
    example()
    direct()
    sum_test()
    negative()
