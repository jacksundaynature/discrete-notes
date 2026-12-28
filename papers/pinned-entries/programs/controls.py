"""Enumerate from the row, column and symbol definition."""
from collections import Counter


def check(square, outer_start=None):
    n = len(square)
    labels = set(range(n))
    assert all(set(row) == labels for row in square)
    assert all(set(col) == labels for col in zip(*square))
    totals = Counter()
    hits = Counter()

    def visit(path, cols, syms):
        row = len(path)
        if row == n:
            d = sum(r == c and outer_start is not None and r >= outer_start
                    for r, c in enumerate(path))
            totals[d] += 1
            hits.update(enumerate(path))
            return
        for c in cols:
            x = square[row][c]
            if x in syms:
                visit(path + [c], cols - {c}, syms - {x})

    visit([], labels, labels)
    total = sum(totals.values())
    pinned = sorted(cell for cell, count in hits.items() if count == total)
    print(n, sorted(totals.items()), pinned)
    return total, pinned, totals


def build(m, core, z):
    n = 2*m+1
    square = [[None]*n for _ in range(n)]
    for r in range(n):
        for c in range(n):
            if r < m and c < m:
                value = core(r, c)
            elif r < m:
                value = m+(c-m+r+1) % (m+1)
            elif c < m:
                value = m+(r-m-c-1) % (m+1)
            elif r == c:
                value = r
            else:
                i = (c-r) % (m+1)-1
                value = z(i)
            square[r][c] = value
    return square


positive = [[int(c) for c in s] for s in "01234 10342 23401 34120 42013".split()]
total, pins, _ = check(positive)
assert total == 3 and (1, 0) in pins
empty = [[(i+j) % 6 for j in range(6)] for i in range(6)]
assert check(empty)[0] == 0
# Aligned cyclic arrays with a transversal missing the whole outer diagonal.
aligned = build(5, lambda r, c: 3*(r+c) % 5, lambda i: i)
_, pins, hist = check(aligned, 5)
assert not pins and hist == {0: 3816, 2: 792, 4: 90, 6: 15}

for eps in (0, 1):
    square = build(6, lambda r, c: (r+c-3) % 6, lambda i: (2*i+i//3+eps) % 6)
    total, pins, hist = check(square, 6)
    assert not pins and total > 0
    assert (hist[5], hist[3], hist[1]) == [(168, 2212, 50421), (0, 3948, 50155)][eps]
