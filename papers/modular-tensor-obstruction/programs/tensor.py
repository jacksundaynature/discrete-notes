"""Sum elementary inequalities and cancel all unknown ranks."""
from collections import Counter
from itertools import combinations

if not __debug__:
    raise SystemExit("Run without optimization.")

def certificate(uniform):
    # Each symbol abbreviates both points of one block. All sets used
    # here are unions of blocks in each column.
    names = 'A1 A2 B1 B2 C1 C2 D1 D2 E1 E2 F1 F2 R S'.split()
    blocks = {s: frozenset([s]) for s in names}
    ground = frozenset(names)
    zero = frozenset()
    rows = ['A1 A2 D1 D2', 'B1 B2 S', 'C1 C2 R', 'E1 E2 S', 'F1 F2 R']
    h, k, t, u, v = [frozenset(row.split()) for row in rows]
    groups = [tuple(blocks[c + i] for c in word)
              for word in ('ABC', 'DEF') for i in '12']
    planes = [h, k, t, u, v]
    for group in groups:
        planes.extend(x | y for x, y in combinations(group, 2))
    assert len(set(planes)) == 17
    assert all(len(p & q) <= 1 for p, q in combinations(planes, 2))

    def rank(x):
        if len(x) < 2:
            return 2 * len(x)
        return 3 if not uniform and any(x <= p for p in planes) else 4

    terms = Counter()
    rules = Counter()

    def sub(x, y):
        # Add f(x)+f(y)-f(meet)-f(join) >= 0.
        rules['submodular'] += 1
        terms[x] += 1
        terms[y] += 1
        terms[tuple(a & b for a, b in zip(x, y))] -= 1
        terms[tuple(a | b for a, b in zip(x, y))] -= 1

    def mono(x, y):
        assert all(a <= b for a, b in zip(x, y))
        rules['monotone'] += 1
        terms[y] += 1
        terms[x] -= 1

    def col(i, x):
        return tuple(x if j == i else zero for j in range(3))

    def fill(x, i, s):
        assert x[i] <= s
        sub(x, col(i, s))
        y = list(x)
        y[i] = s
        return tuple(y)

    def copy(x, i, j, s):
        # Charge the extra copies to the difference between two rectangles.
        assert s <= x[i] and s <= x[j]
        sub(x, (s, s, s))
        return tuple(a | s for a in x)

    def lower(x, i, j, k):
        # Positive occurrence of f(x), paid for by rectangles at the end.
        y = fill(x, k, ground)
        y = copy(y, i, k, x[i])
        y = fill(y, j, ground)
        pair = tuple(zero if a == i else ground for a in range(3))
        mono(pair, y)

    def cap(a, b, c):
        # Negative occurrence of f(a,b,c).
        p, q = a | c, b | c
        sub((a, b, p), (a, b, q))
        lower((a, b, p | q), 0, 1, 2)
        for i, s in [(0, a), (1, b)]:
            base = (zero, a | b, p) if i == 0 else (a | b, zero, q)
            sub(col(1 - i, a | b), col(2, base[2]))
            enlarged = copy(base, 1 - i, 2, s)
            mono((a, b, base[2]), enlarged)

    r, s = blocks['R'], blocks['S']
    for offset, middle, right in [(0, k, t), (2, u, v)]:
        (a, b, c), (d, e, g) = groups[offset:offset + 2]
        cap(a, b, c)
        cap(d, e, g)
        fill(fill((a, b, c), 1, middle), 2, right)
        fill(fill((d, e, g), 0, h), 1, middle)
        sub((a, middle, right), (h, middle, g))
        lower((a, middle, g), 0, 2, 1)
        mono((h, middle, r), (h, middle, right))
    sub((h, k, r), (h, u, r))
    lower((h, k | u, r), 0, 2, 1)
    lower((h, s, r), 1, 2, 0)

    total = 0
    for x, weight in terms.items():
        if weight:
            sides = set(x) - {zero}
            assert len(sides) <= 1, (x, weight)
            total += weight * rank(next(iter(sides), zero)) * min(2, sum(bool(a) for a in x))
    print('Uniform control' if uniform else 'Example')
    print('Submodularity:', rules['submodular'], 'monotonicity:', rules['monotone'])
    print('Nonrectangle coefficients all zero. Sum of slacks:', total)
    return total


def main():
    assert certificate(False) == -1
    assert certificate(True) >= 0

main()
