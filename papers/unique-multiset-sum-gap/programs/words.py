"""Direct tests of the multiplicity definition and of the cut count."""
from itertools import combinations, combinations_with_replacement, product
from fractions import Fraction
from collections import defaultdict
from math import comb


def add(x, y, mod):
    return tuple((a + b) % m for a, b, m in zip(x, y, mod))


def value(word, mod):
    return tuple(sum(col) % m for col, m in zip(zip(*word), mod))


def count(labels, mod):
    n = len(labels)
    target = value(labels, mod)
    return sum(value(w, mod) == target for w in combinations_with_replacement(labels, n))


def check_cuts(labels, mod):
    n = len(labels)
    full = frozenset(labels)
    total = 0
    exchanges = 0
    for k in range(1, n):
        words = defaultdict(list)
        for w in combinations_with_replacement(labels, k+1):
            words[value(w, mod)].append(w)
        for part in combinations(labels, k):
            other = full.difference(part)
            edges = set()
            for b in part:
                z = value(part + (b,), mod)
                for w in words[z]:
                    if len(set(w)) == k:
                        a, = (x for x in set(w) if w.count(x) == 2)
                        if a != b:
                            assert a in other
                            edges.add((b, a))
            exchanges += len(edges)
            for b, a in product(part, other):
                if (b, a) not in edges:
                    db = sum(i == b for i, j in edges)
                    da = sum(j == a for i, j in edges)
                    total += Fraction(1, 1 + max(db, da))
    order = 1
    for m in mod:
        order *= m
    assert total <= 2*n*(order - 2**(n-1))
    assert exchanges * 4 < n*(n-1)*2**(n-2)


for n in range(3, 6):
    # All invariant-factor groups in the indicated small intervals.
    groups = {3: [(4,), (2,2), (5,), (6,), (7,)],
              4: [(8,), (2,4), (2,2,2), (9,), (3,3), (10,), (11,), (12,), (2,6), (15,)],
              5: [(16,), (2,8), (4,4), (2,2,4), (2,2,2,2), (17,), (18,),
                  (3,6), (19,), (20,), (2,10), (21,), (22,), (23,), (24,),
                  (2,12), (2,2,6)]}
    for mod in groups[n]:
        group = list(product(*(range(m) for m in mod)))
        found = simple = 0
        for rest in combinations(group[1:], n-1):
            labels = (group[0],) + rest
            if count(labels, mod) == 1:
                found += 1
                if len({add(x, x, mod) for x in labels}) == n:
                    simple += 1
                    check_cuts(labels, mod)
        print(n, mod, found, simple)
        if len(group) < 3*2**(n-2):
            assert bool(found) == (mod == (2,)*(n-1))
        if mod in [(6,), (2,6), (2,2,6)]:
            assert found
        if mod in [(7,), (15,)]:
            assert simple

for m, c, expected in [(6, 3, 1), (5, 3, 2), (6, 2, 2)]:
    labels = [(0, i) for i in (0, 1, c)] + [(1 << j, 0) for j in range(5)]
    hits = []
    for w in combinations_with_replacement(labels, 8):
        bits = cyclic = 0
        for x, y in w:
            bits ^= x
            cyclic += y
        if bits == 31 and (cyclic - 1 - c) % m == 0:
            hits.append(w)
    print("n=8 modulus", m, "last cyclic label", c, "hits", len(hits), "of", comb(15, 8))
    assert len(hits) == expected
    assert (len(hits) == 1) == (m == 6 and c == 3)
