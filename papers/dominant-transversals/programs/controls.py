"""Small checks by direct entry selection, independent of the two enumerators."""
from itertools import product


def validate(L):
    n = len(L)
    assert all(sorted(line) == list(range(n)) for line in [*L, *zip(*L)])


def transversals(L, avoid=False):
    validate(L)
    n = len(L)

    def rec(path, used):
        i = len(path)
        if i == n:
            yield path
            return
        for j, k in enumerate(L[i]):
            if j not in path and k not in used and (not avoid or i != j):
                yield from rec(path + (j,), used | {k})

    return list(rec((), set()))


def blocks(m):
    n = 2*m+1
    def cell(i, j):
        if max(i, j) < m:
            if m == 4:
                return (0, 2, 3, 1)[i] ^ (0, 3, 1, 2)[j]
            return (i+j) % m
        if min(i, j) < m:
            return m + (i+j-m+1) % (m+1)
        return i if i == j else (j-i-1) % (m+1)

    return [[cell(i, j) for j in range(n)] for i in range(n)]


def double(d, signs):
    n = 2**(d+1)-1
    def cell(a, b):
        if a == b:
            return a
        if not a or not b:
            return 1 + ((a+b-1) ^ 1)
        x, i = divmod(a-1, 2)
        y, j = divmod(b-1, 2)
        if x == y:
            return 0
        return 1 + 2*(((x+1) ^ (y+1))-1) + (i ^ j ^ signs[x, y])

    return [[cell(i, j) for j in range(n)] for i in range(n)]


def lift(L):
    # GF(8), polynomial X^3 + X + 1. Check actual entries by row search.
    def times2(x):
        return (x << 1) ^ (11 if x & 4 else 0)

    def label(a):
        return (a+1)//2

    for a in range(1, 8):
        u, v = times2(a), a ^ times2(a)
        required = {(v, 0), (0, u), (a, a)}
        for b in range(1, 8):
            if b != a:
                required.add((b, times2(b)))
                required.add((b ^ times2(b), b))
        assert len(required) == 15
        def count(i, cols, syms, left):
            if i == 15:
                return int(not left)
            value = 0
            for j in cols:
                pair = (label(i), label(j))
                k = L[i][j]
                if i != j and pair in left and k in syms:
                    value += count(i+1, cols-{j}, syms-{k}, left-{pair})
            return value
        yield count(0, set(range(15)), set(range(15)), required)


source = [[int(x) for x in row] for row in
          '1026543 0214365 2105634 6453120 5361402 4632051 3540216'.split()]
ts = transversals(source)
assert len(ts) == 3 and all(any(i == j for i, j in zip(a, b)) for a in ts for b in ts)
print("Source (17), left: 3 transversals, all dominant")
for m in (4, 5):
    square = blocks(m)
    assert sorted(square[i][i] for i in range(2*m+1)) == list(range(2*m+1))
    hits = transversals(square, True)
    assert bool(hits) == (m == 5)
    print("subsquare", m, "disjoint from diagonal", len(hits))

failures = 0
for bits in product(range(2), repeat=6):
    table = double(2, dict(zip(((i,j) for i in range(3) for j in range(3) if i != j), bits)))
    if not transversals(table, True):
        failures += 1
print("binary order 7: dominant diagonals among 64", failures)
assert failures > 0
for mode in range(3):
    signs = {(i,j): (0, 1, int(i == 0 and j == 1))[mode]
             for i in range(7) for j in range(7)}
    table = double(3, signs)
    validate(table)
    counts = list(lift(table))
    print("binary order 15, lift counts", *counts)
    assert set(counts) <= {0,128} and counts.count(128) % 2 == 1
    if mode == 2:
        assert 0 in counts

