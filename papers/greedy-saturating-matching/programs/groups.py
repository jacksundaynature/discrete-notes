"""Actual restrictions and row loads on small selector products."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product


def require(x):
    if not x:
        raise ValueError("control or calculation failed")


def make(n, d, exact=False):
    levels = [d-1] if exact else range(d)
    size = sum(1 for j in levels for _ in combinations(range(n-1), j))
    width = (size-1).bit_length()
    words = sorted(product((0, 1), repeat=width), key=lambda z: (sum(z) % 2, z))[:size]
    return [(tuple(int(i == j) for i in range(n-width)) + z)
            for j in range(n-width) for z in words], n-width, size


def restrictions(row, k):
    for j in range(k+1):
        for coords in combinations(range(len(row)), j):
            yield tuple((i, row[i]) for i in coords)


def inspect(rows, k):
    counts = Counter(s for x in rows for s in restrictions(x, k))
    loads = [sum(Fraction(1, counts[s]) for s in restrictions(x, k)) for x in rows]
    require(sum(loads) == len(counts))
    return max(loads)


def closed(rows, d, limit):
    # Count all cheap labels supported entirely inside the first group.
    inside = set(s for x in rows[:limit] for s in restrictions(x, d) if len(s) == d)
    for x in rows[limit:]:
        inside.difference_update(restrictions(x, d))
    return min(sum(s in inside for s in restrictions(x, d)) for x in rows[:limit])


for n, d in [(4, 1), (8, 2), (9, 2), (11, 3)]:
    rows, groups, size = make(n, d)
    require(len(set(rows)) == groups*size and groups >= d+2)
    exact, number, r = make(n, d, exact=True)
    require(number >= d+2)
    hits = closed(exact, d, r)
    require(hits == r)
    require(closed(exact, d-1, r) < r)
    load = inspect(rows, d-1)
    print("n d exact group hits original max load", n, d, hits, load)
    require(load < 1)
    if d == 2:
        require(all(sum(all(y[i] == b for i, b in s) for y in rows) >= 2
                    for x in rows for s in restrictions(x, d)))

for n, d, m, e, expected in [(4, 1, 4, 1, Fraction(17, 16)), (6, 1, 6, 1, Fraction(25, 36)),
                             (8, 2, 6, 1, Fraction(23, 15)), (8, 2, 8, 2, Fraction(4453, 1600))]:
    a = make(n, d)[0]
    b = make(m, e)[0]
    rows = [x+y for x, y in product(a, b)]
    load = inspect(rows, d+e-1)
    print("product n d m e max load", n, d, m, e, load)
    require(load == expected)
print("All lowered group thresholds rejected.")
