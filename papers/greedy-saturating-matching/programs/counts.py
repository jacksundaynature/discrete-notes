"""Finite bounds via sets of vertices and sets of coordinates."""
from itertools import combinations, product
from math import ceil, factorial, prod


def require(test):
    if not test:
        raise ValueError("failed numerical comparison")


def subsets(n, size):
    return [frozenset(t) for t in combinations(range(n), size)]


def bound(n, k, extras=True):
    levels = [subsets(n, i) for i in range(k+1)]
    v = len(levels[k]).bit_length()
    terms = [sum(len(s & set(range(v))) for s in level) for level in levels[1:k]]
    base = 1 + sum(map(len, levels))
    return base + (sum(ceil(t/i) for i, t in enumerate(terms, 1)) if extras else 0)


for n in range(1, 6):
    possible = [t for t in range(2, n+1) if n+2-t <= 2**(n-t)]
    require(possible == {4: [2], 5: [2, 3]}.get(n, []))

for n, deleted in [(4, 1), (5, 10)]:
    cube = set().union(*(subsets(n, i) for i in range(n+1)))
    pairs = subsets(n, 2)
    families = [set()]
    for pair in pairs:
        hit = {x for x in cube if pair <= x}
        families += [u | hit for u in families]
    # Index p by the number of pair masks in the family.
    minima = [min(len(u) for i, u in enumerate(families) if bin(i).count("1") == p)
              for p in range(len(pairs)+1)]
    print("pair unions", n, minima)
    for p, singles in product(range(len(pairs)+1), range(n+1)):
        if not p + singles:
            continue
        signed = len([x for x in cube if x & set(range(singles))])
        supporters = max(minima[p]-deleted, signed-deleted, 3 if p else 0)
        require(supporters >= p + singles + 1)

sizes = {1: [2], 2: [3, 4], 3: [4, 8, 8], 4: [5, 14, 16, 16], 5: [6, 21, 32, 32, 32]}
entries = [(n, i, size) for n, row in sizes.items() for i, size in enumerate(row, 1)]
for k in range(3, 8):
    for n in range(k+1, 11):
        maximum = max(u*v for (x, a, u), (y, b, v) in product(entries, repeat=2)
                      if x+y == n and a+b == k)
        lower = bound(n, k)
        print("k n maximum required", k, n, maximum, lower)
        require(maximum < lower)
        if k == 7:
            require(2**n < lower)

require(bound(10, 4, False) <= 21**2 < bound(10, 4))
print("Without the disagreement terms the size test fails at 5+5, costs 2+2.")


def volume(n, r):
    return sum(prod(range(n-i+1, n+1)) // factorial(i) for i in range(r+1))


def group_rows(n, d):
    size = volume(n-1, d-1)
    return n - (size-1).bit_length(), size


for d, e, power, k in [(1, 2, 1, 2), (2, 2, 1, 3), (1, 4, 1, 2), (3, 4, 1, 4)]:
    # M = N^(1/e) exactly. Compare the two target counts at level k.
    require(k == d + power)
    m = 10000
    n = m**e
    a, u = group_rows(n, d)
    b, v = group_rows(m, e)
    first = u*b*v > volume(n+m-1, k-1)
    total = a*u*b*v > volume(n+m, k)
    print("d e k, group and global spare capacity", d, e, k, first, total)
    require(first == (factorial(k-1) > factorial(d-1)*factorial(e-1)))
    if (d, e) == (1, 2):
        require(total and not first)

# At fixed selector identities the preceding one-selector count in the
# whole product must include the number of first selectors.
for n in [100, 10000, 1000000]:
    a, u = group_rows(n, 2)
    first_only = a * volume(a-1, 2)
    print("N, first-positive samples with only first-block selectors", n, first_only)
    require(3*first_only > n**3)
