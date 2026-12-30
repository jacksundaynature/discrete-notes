"""Rank lower bounds modulo 101, with explicit rational null vectors."""
from itertools import product, combinations


def check(m):
    r = 2*m
    indices = list(combinations(range(r), 2))
    pivots = {}
    forbidden = allowed = 0
    for x in product((-1, 1), repeat=r):
        pairs = [x[i]*x[i+1] for i in range(0, r, 2)]
        q = 4-m + sum(pairs)
        if pairs.count(-1) != 2:
            assert q
            allowed += 1
            continue
        assert q == 0
        forbidden += 1
        row = [1] + [x[i]*x[j] for i, j in indices]
        for i in range(len(row)):
            if not row[i]:
                continue
            if i not in pivots:
                factor = pow(row[i], -1, 101)
                pivots[i] = [(v*factor) % 101 for v in row]
                break
            row = [(v-row[i]*w) % 101 for v, w in zip(row, pivots[i])]
    assert len(pivots) == len(indices)
    print(r, forbidden, allowed, len(pivots), 1+len(indices))


print("r forbidden allowed rank_mod_101 columns")
for m in range(4, 8):
    check(m)
