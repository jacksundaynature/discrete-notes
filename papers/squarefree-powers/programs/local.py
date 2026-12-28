"""Check the two-extension obstruction and count the graph classes."""
from itertools import combinations, product
from math import comb, factorial, gcd


def perfect(vertices, edges):
    if not vertices:
        return True
    a = min(vertices)
    return any((a, b) in edges and perfect(vertices - {a, b}, edges)
               for b in vertices - {a})


def local():
    # v=0, support 1..4 with fixed matching 12,34, extensions 5 and 6.
    support = set(range(1, 5))
    fixed = {(1, 2), (3, 4)}
    optional = sorted(set(combinations(range(1, 7), 2)) - fixed)
    count = good = blocked = 0
    for mask in range(1 << len(optional)):
        edges = fixed.union(e for i, e in enumerate(optional) if mask >> i & 1)
        if not perfect(set(range(1, 7)), edges):
            continue
        essential = {a for a in support
                     if all(not perfect((support - {a}) | {x}, edges)
                            for x in (5, 6))}
        for k in range(2, len(essential)+1):
            for part in combinations(essential, k):
                count += 1
                # The neighbors of 0 are exactly "part".
                b = set(range(1, 7)) - set(part)
                multipartite = all(sum(e in edges for e in combinations(triple, 2)) != 1
                                   for triple in combinations(sorted(b), 3))
                low_common = all(sum(tuple(sorted((u, z))) not in edges and
                                     tuple(sorted((w, z))) not in edges
                                     for z in set(range(1, 7)) - {u, w}) <= 1
                                 for u, w in combinations(b, 2))
                if multipartite or low_common:
                    good += 1
                    seen = {1}
                    for _ in range(5):
                        for u, w in edges:
                            if u in seen or w in seen:
                                seen.update((u, w))
                    if len(seen) < 6:
                        blocked += 1
    assert good > 0 and good == blocked and count > good
    print("Augmenting pairs with essential neighbors:", count)
    print("Meet a local condition:", good, "disconnected among them:", blocked)


def partitions(n, first=1):
    if n == 0:
        yield ()
    for j in range(first, n+1):
        for rest in partitions(n-j, j):
            yield (j,) + rest


def burnside():
    connected = {}
    for n in range(1, 11):
        numerator = 0
        split = 0
        for parts in partitions(n):
            orbits = sum(j//2 for j in parts) + sum(gcd(i, j) for i, j in combinations(parts, 2))
            centralizer = 1
            ways = 1
            for j in set(parts):
                m = parts.count(j)
                centralizer *= j**m * factorial(m)
                if j < n:
                    ways *= comb(connected[j]+m-1, m)
            numerator += (factorial(n)//centralizer) * 2**orbits
            if len(parts)>1:
                split += ways
        assert numerator % factorial(n) == 0
        total = numerator//factorial(n)
        connected[n] = total-split
        if n >= 9:
            print("Order, all, connected:", n, total, connected[n])


def joins():
    tested = 0
    for a, b, r in product(range(1, 5), range(1, 5), range(3, 9)):
        m = a+b
        if 2*m+r>12:
            continue
        vertices = range(2*m+r)
        edges = {(i, j) for i, j in combinations(vertices, 2)
                 if j<2*a or 2*a<=i<j<2*m or i<2*m<=j}
        for q in range(m, len(vertices)//2+1):
            for support in combinations(vertices, 2*q):
                tested += 1
                assert perfect(set(support), edges) == (sum(i>=2*m for i in support)<=q)
    print("Join supports at or above threshold through order 12:", tested)


if __name__ == "__main__":
    local()
    burnside()
    joins()
