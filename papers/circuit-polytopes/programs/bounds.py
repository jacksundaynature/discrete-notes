"""Integer checks on the six groups and on the Ehrhart inequalities."""
from itertools import combinations, product
from math import comb


def score(width):
    result = 1
    for i, w in enumerate(width):
        result *= (w + 1) ** (3 if i < 3 else 5)
    return result


def masks(anchor):
    # A nonconstant tuple on each attachment is required.
    for bits in product((0, 1), repeat=7):
        s, *v = bits
        if anchor and s == 0:
            continue
        if any(s == v[i] == v[j] for i, j in combinations(range(3, 6), 2)):
            continue
        if any(s == v[i] == v[j] for i in range(3) for j in range(3, 6)
               if j != i + 3):
            continue
        yield v


def relaxation(anchor):
    active = list(masks(anchor))
    restrictions = []
    for i in range(3):
        subset = [i] + [j for j in range(3, 6) if j != i + 3]
        restrictions.append(subset)
    restrictions.append([3, 4, 5])
    caps = [2 * max(sum(row[i] for i in group) for row in active)
            for group in restrictions]
    return [w for w in product(range(3), repeat=6)
            if all(sum(w[i] for i in g) <= c for g, c in zip(restrictions, caps))]


widths = relaxation(True)
assert max(map(score, widths)) == 2**16
print("Feasible integer width bounds:", len(widths))
for u in [(0, 0, 0), (1, 0, 0), (2, 0, 0), (1, 1, 0)]:
    print("b floors", u, "maximum", max(score(w) for w in widths if w[3:] == u))
for t in (1, 2, 3):
    best = max(score(tuple(map(sum, zip(*rows)))) for rows in product(masks(True), repeat=t))
    assert best == 2**(9, 16, 24)[t - 1]
    print("Integral cut width maximum", t, best)

# For each fixed core value, all real widths with the same floor
# give nested sets. Test all centers by taking the largest allowed
# integer sets using the strict next integer as a cutoff.
for x in range(-2, 3):
    for k in range(3):
        allowed = [z for z in range(-2, 3) if abs(2*z - x) < k + 1]
        assert len(allowed) <= k + 1
assert max(map(score, relaxation(False))) == 3**24 > 2**16
print("Control: deleting the root path breaks the width bound")

# Enumerate the very small thresholds used in the uniform estimates.
assert 3**24 < 2**39
assert 3*5**7*21**19 < 2**102 < 2**160
assert 1 + 10*5*3**6*2**10 < 2**27
assert 2**(160-56) > 2**26 > 6**10
assert 2**(8*160) > 22*2**27*6**10
assert 2**(24*160) > 8 + 24*160
assert 3**7*21**10 < 2**56
assert 11*2**56 < 2**27 * 2**(24*160*7)
print("Uniform numerical comparisons passed")


def sufficient(n):
    m = 2**(24*n)
    D = 8 + 24*n + 10*m
    low = 3*5**7*(1+20*m)**19*3**(24*n)
    high = 5*3**6*(2*m*m)**10*sum(max(score(w) for w in widths if w[3:] == u)**n
                                     for u in {w[3:] for w in widths})
    # Also test the more generous count using arbitrary intervals.
    loose = 5**7 * 15**6 * (2*m*m)**10 * 2**(16*n) + low < 2**52 * 2**(16*n) * m**20
    A = 2**(9*n)*m**10
    B = 2**(27+16*n)*m**20
    C6 = 2**(24*n)*m**30  # C times 6^10
    upper1 = 3**(7+24*n)*(1+20*m)**10
    return (loose and D < 11*m and low + high <= B and upper1 < 2**56*m**12
            and D*upper1 < B and A > 2*D and C6 > 2*D*B*6**10
            and A*C6 > 4*B*B*6**10)


assert sufficient(160)
assert not sufficient(1)
print("Sufficient bounds: n=160 passed, n=1 rejected")


def numerator(L, D):
    result = list(L)
    for _ in range(D):
        for i in range(len(L)-1, 0, -1):
            result[i] -= result[i-1]
    return result


cube = numerator([1, 8, 27, 64], 4)
assert cube == [1, 4, 1, 0]
bad = numerator([1, 14, 52, 129], 4)
assert bad == [1, 10, 2, 1]
assert cube[2]**2 >= cube[1]*cube[3] and bad[2]**2 < bad[1]*bad[3]
print("Numerator controls: cube", cube, "synthetic failure", bad)
