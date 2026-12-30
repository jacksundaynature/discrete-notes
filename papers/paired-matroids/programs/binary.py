"""Compare the two binary matrices by elimination on all r-subsets."""
from itertools import combinations


def independent(columns):
    pivots = {}
    for column in columns:
        while column:
            top = column.bit_length() - 1
            if top not in pivots:
                pivots[top] = column
                break
            column ^= pivots[top]
        else:
            return False
    return True


def check(r, source):
    ones = (1 << r) - 1
    columns = [ones if source else ones ^ 1, 1]
    for i in range(1, r):
        columns.extend([1 << i, ones ^ (1 << i)])
    ground = frozenset(range(2*r))

    def free(subset):
        return independent(columns[e] for e in subset)

    triangles = sum(not free(s) for s in combinations(ground, 3))
    assert triangles == (r-1 if source else 0)
    bases = set()
    for subset in combinations(ground, r):
        if free(subset):
            bases.add(frozenset(subset))

    transversals = others = 0
    for subset in combinations(ground, r):
        full = [i for i in range(r) if 2*i in subset and 2*i+1 in subset]
        weight = sum(e % 2 for e in subset)
        s = frozenset(subset)
        common = s in bases and ground - s in bases
        if not full:
            assert common == (weight % 2 == 1)
            transversals += int(common)
        else:
            expected = len(full) == 1 and (not source or (0 in s) == (1 in s))
            assert common == expected
            others += int(common)
        if not source:
            assert (s in bases) == (len(full) == 1 or (not full and weight % 2 == 1))
    print(r, 'source' if source else 'parity', triangles, len(bases), transversals, others)


print("r matrix triangles bases complementary_transversals complementary_others")
for rank in (4, 6, 8):
    check(rank, False)
    check(rank, True)
