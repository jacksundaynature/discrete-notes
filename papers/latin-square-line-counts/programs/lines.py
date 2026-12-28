"""Test restriction of symmetric forms to pairs sharing a line."""
from itertools import combinations_with_replacement, permutations, product


def reduced(n):
    labels = tuple(range(n))
    rows = [labels]
    choices = [[r for r in permutations(labels) if r[0] == i] for i in labels]

    def extend():
        if len(rows) == n:
            yield tuple(rows)
            return
        for row in choices[len(rows)]:
            if all(a != b for old in rows for a, b in zip(row, old)):
                rows.append(row)
                yield from extend()
                rows.pop()

    yield from extend()


def rank(rows, p=101):
    pivots = {}
    for row in rows:
        for j, entry in enumerate(row):
            if not entry:
                continue
            if j not in pivots:
                inv = pow(entry, -1, p)
                pivots[j] = [(k, x * inv % p) for k, x in enumerate(row) if x]
                break
            for k, coefficient in pivots[j]:
                row[k] = (row[k] - coefficient * entry) % p
    return len(pivots)


def test(square):
    n = len(square)
    cells = [(i, j, square[i][j]) for i, j in product(range(n), repeat=2)]
    # A cell represents evaluation of three centered functions.
    values = [[int(x == a) - int(x == 0) for x in cell for a in range(1, n)]
              for cell in cells]
    indices = list(combinations_with_replacement(range(3 * (n - 1)), 2))

    def constraints():
        for i, j in combinations_with_replacement(range(n * n), 2):
            if any(x == y for x, y in zip(cells[i], cells[j])):
                u, v = values[i], values[j]
                yield [u[a] * v[b] + u[b] * v[a] for a, b in indices]

    assert rank(constraints()) == len(indices)
    return len(indices)


for n, expected in [(3, 1), (4, 4), (5, 56)]:
    sizes = [test(square) for square in reduced(n)]
    assert len(sizes) == expected
    print(f"n={n}: {len(sizes)} reduced squares, rank {sizes[0]} on all (mod 101)")

# Negative control: remove symmetry, retain the column and support conditions.
n = 5
weights = [0, 1, -1, 1, -1]
cells = list(product(range(n), repeat=2))
f = [weights[i] + weights[j] - weights[(i+j) % n] for i, j in cells]
D = [[v] + [0] * 24 for v in f]


def adjacent(x, y):
    return x != y and (x[0] == y[0] or x[1] == y[1] or (sum(x) - sum(y)) % n == 0)


A = [[int(adjacent(x, y)) for y in cells] for x in cells]
for i, j in product(range(25), repeat=2):
    assert not ((i == j or A[i][j]) and D[i][j])
    assert sum(A[i][k] * D[k][j] for k in range(25)) == 2 * D[i][j]
assert D[6][0] == 3 and D[0][6] == 0
print("Control: without symmetry, nonzero matrix passes support and column tests, D[6,0]=3")
