"""Exact tests for path replacements. The first edge is the root."""
from fractions import Fraction
from itertools import combinations, product
from check import verify, rooted_graphs


def dimension(masks, m):
    rows = [(1,) + tuple((x >> j) & 1 for j in range(m)) for x in masks]
    pivots = {}
    for row in rows:
        vec = list(map(Fraction, row))
        for j in range(len(vec)):
            value = vec[j]
            if value:
                if j not in pivots:
                    pivots[j] = [a / value for a in vec]
                    break
                vec = [a - value * b for a, b in zip(vec, pivots[j])]
    return len(pivots) - 1


def expand(n, edges, counts, omit, report=True):
    n_old = n
    old = verify(n, edges)
    kept = [i for i in range(len(edges)) if i not in omit]
    new = [edges[i] for i in kept]
    owners = []
    for i, count in enumerate(counts):
        for _ in range(count):
            u, v = edges[i]
            new.extend([(u, n), (n, v)])
            n += 1
            owners.append(i)
    m = len(kept)
    base = set()
    for bond in old:
        copy = sum(((bond >> i) & 1) << j for j, i in enumerate(kept))
        choices = [(1, 2) if bond & (1 << i) else (0,) for i in owners]
        for digits in product(*choices):
            base.add(copy + sum(d << (m + 2*j) for j, d in enumerate(digits)))
    apices = {3 << (m + 2*j) for j in range(len(owners))}
    actual = verify(n, new)
    assert base.isdisjoint(apices) and actual == base | apices
    if omit:
        # All examples omit the first root. Replace its first path by
        # the direct edge in the slot of the surviving second coordinate.
        assert 0 in omit and owners[0] == 0
        reduced = new[:m] + [edges[0]] + [
            tuple(v - 1 if v > n_old else v for v in edge)
            for edge in new[m + 2:]
        ]
        # Fix the first path's first coordinate to zero.
        face = {x for x in actual if not x & (1 << m)}
        low = (1 << m) - 1
        mapped = {(x & low) | ((x >> 1) & ~low) for x in face}
        assert len(mapped) == len(face) and mapped == verify(n - 1, reduced)
        if not report:
            return
    dims = [dimension(s, len(new)) for s in (base, actual)]
    print(n, len(new), len(actual), *dims)
    return len(actual), dims[1] - dims[0]


assert dimension([3, 5, 6, 9, 10, 12], 4) == 3
print("vertices of graph, edges, bonds, base dimension, output dimension")
for k in (3, 4, 5, 6, 7):
    cycle = [(i, (i + 1) % k) for i in range(k)]
    for r in (3, 4):
        size, gain = expand(k, cycle, [r], {0})
        assert gain == r and size == r + (k-1)*2**r + (k-1)*(k-2)//2
    if k == 3:
        assert expand(k, cycle, [3, 3], {0})[1] == 6
clique = list(combinations(range(4), 2))
assert expand(4, clique, [3], set())[1] == 3
assert expand(4, clique, [3], {0})[1] == 2
print("control: K4 with omitted root fails the three-apex dimension test")

cases = 0
for order, graphs in rooted_graphs().items():
    for edges, _ in graphs:
        for paths in (2, 3, 4):
            expand(order, [(0, 1)] + edges, [paths], {0}, report=False)
            cases += 1
assert cases == 1326
print("additional rooted list and face comparisons:", cases)
