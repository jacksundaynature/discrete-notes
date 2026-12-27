"""Exact lower bounds for complementary cuts. No graph realizability test."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, factorial


def lists(k, l, limit):
    groups = [[] for _ in range(limit + 1)]
    for x in combinations_with_replacement(range(l + 1), k):
        e = sum(x)
        if e <= limit:
            groups[e].append(x)
    return groups


def side(x, y, unit):
    return sum(unit[max(d, y[j])] for d in x for j in range(d, len(y)))


def minimum(k, l, weight):
    scale = factorial(l + 1)
    unit = [scale // (d + 1) for d in range(l + 1)]
    penalty = int(weight * scale)
    assert penalty == weight * scale
    best = k * l * scale
    # A matching on the smaller side supplies an initial upper bound
    # on the minimum of the relaxed objective.
    best = min(best, k * penalty + k * (l - 1) * unit[1])
    limit = (best - 1) // penalty
    left = lists(k, l, limit)
    if k + l <= 10:
        right = lists(l, k, limit)
    for e in range(limit + 1):
        if e * penalty >= best:
            break
        for x in left[e]:
            if k + l > 10:
                # Minimize the average column cost at fixed mean degree.
                f = [sum(unit[max(j, d)] for d in x[j:]) for j in range(k+1)]
                for a in range(e//l + 1):
                    for b in range(e//l + 1, k+1):
                        cost = ((b*l-e)*f[a] + (e-a*l)*f[b]) // (b-a)
                        best = min(best, e * penalty + cost)
                continue
            for y in right[e]:
                a = side(x, y, unit)
                if a + e * penalty < best:
                    b = side(y, x, unit)
                    best = min(best, e * penalty + max(a, b))
    return F(best, scale)


def margin(n, weight, rate):
    values = [minimum(k, n-k, weight) for k in range(1, n//2 + 1)]
    total = sum(comb(n, k) * values[min(k, n-k)-1] for k in range(1, n))
    return total - n * (n-1) * 2**(n-2) * weight * rate - 2*n*(2**(n-2)-1), values


for n in range(3, 18):
    weight = {3: F(3, 2), 4: 2, 5: F(3, 2), 6: F(7, 6)}.get(n, 1)
    rate = F(1, 4) if n <= 7 else F(9, 32)
    delta, values = margin(n, weight, rate)
    print(n, delta, *values, flush=True)
    assert delta > 0 or (n in (4, 5) and delta == 0)

bad, _ = margin(4, 1, F(1, 4))
assert bad < 0
print("Control: weight 1 at n=4 fails with margin", bad)
