"""Expand products on disjoint legs and test the original equations over Z."""
from itertools import combinations, product
from collections import Counter
from math import prod


def add(dest, src, scale=1):
    for mask, value in src.items():
        dest[mask] += scale * value


def times(factors):
    result = {0: 1}
    for factor in factors:
        assert not any(u & v for u in result for v in factor)
        result = {u | v: a*b for u, a in result.items() for v, b in factor.items()}
    return result


def leg(i):
    return 3 << (2*i)


def lift(r, edges):
    factors = []
    used = set()
    for i, j in edges:
        used.update([i, j])
        block = {leg(i): -2, leg(j): -2}
        for a, b in product(range(2), repeat=2):
            block[(1 << (2*i+a)) | (1 << (2*j+b))] = 1
        factors.append(block)
    for i in range(r):
        if i not in used:
            factors.append({1 << (2*i): 1, 2 << (2*i): -1})
    return times(factors)


def triangle(r, triple):
    local = {}
    for i, j, k in (triple, triple[1:]+triple[:1], triple[2:]+triple[:2]):
        for a in range(2):
            local[leg(i) | (1 << (2*j+a))] = 1
            local[leg(i) | (1 << (2*k+a))] = -1
    return times([local] + [{1 << (2*i): 1, 2 << (2*i): -1}
                            for i in range(r) if i not in triple])


def check(r, d, rule):
    g = Counter()
    if rule == 'paired':
        add(g, lift(r, []), 4-r//2)
        for i in range(0, r, 2):
            add(g, lift(r, [(i, i+1)]))
    elif rule == 'layers':
        add(g, lift(r, []), r-(r-4)**2)
        for edge in combinations(range(r), 2):
            add(g, lift(r, [edge]), 2)
    elif r % 2 == 0:
        cut = r - 2*d
        add(g, lift(r, [(i, i+1) for i in range(0, cut, 2)]))
        add(g, lift(r, [(i, i+1) for i in range(cut, r, 2)]), -1)

    if d == 2:
        for a, b, c, e in combinations(range(r), 4):
            for first, second in [([(a,b),(c,e)], [(a,c),(b,e)]),
                                  ([(a,b),(c,e)], [(a,e),(b,c)])]:
                delta = Counter(lift(r, first))
                add(delta, lift(r, second), -1)
                add(g, delta, 1 + max(map(abs, g.values())))
    for triple in combinations(range(r), 3):
        add(g, triangle(r, triple), 1 + max(map(abs, g.values()), default=0))

    rows = Counter()
    counts = Counter()
    for subset in combinations(range(2*r), r):
        mask = sum(1 << e for e in subset)
        h = sum((mask & leg(i)) == leg(i) for i in range(r))
        allowed = 1 <= h <= d
        if not h:
            signs = [1 if 2*i in subset else -1 for i in range(r)]
            if rule == 'paired':
                allowed = sum(signs[i] != signs[i+1] for i in range(0, r, 2)) != 2
            elif rule == 'layers':
                allowed = signs.count(-1) not in (2, r-2)
            else:
                allowed = r % 2 == 0 and prod(signs) == -1
        assert bool(g[mask]) == allowed
        counts[h] += int(allowed)
        for e in subset:
            rows[mask ^ (1 << e)] += g[mask]
    assert all(value == 0 for value in rows.values())
    print(r, d, rule, counts[0], counts[1], counts[2], len(rows))

    # Changing one nonzero coefficient must break exactly r row equations.
    target = next(s for s in g if g[s])
    for e in range(2*r):
        if target & (1 << e):
            rows[target ^ (1 << e)] -= g[target]
    assert sum(value != 0 for value in rows.values()) == r


print("r d rule transversals one-double two-double equations")
for rank in (8, 10):
    check(rank, 1, 'paired')
check(6, 1, 'layers')
for rank in (3, 4, 5):
    check(rank, 1, 'parity')
for rank in (6, 8):
    check(rank, 2, 'parity')
print("Deleting a nonzero coefficient broke exactly r equations in every case.")
