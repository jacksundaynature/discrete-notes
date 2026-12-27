"""Integer path recurrence. All weights at a given length have a common divisor."""
from fractions import Fraction as F
from itertools import combinations
from math import gcd


def build(d, tuned, reverse, shortcut=False, unit_untuned=False):
    b = d - 3
    u = F(1, d)
    v = 1 / (6 + u)
    unit = tuned or unit_untuned
    w = [1] * b + [1 if unit else 2] * 3
    cap = d + 2 + u if unit else 100 * d
    a = [[F(1) for j in range(d)] for i in range(d)]
    for i in range(2, b - 1):
        a[i][i+1] += 1
        a[i+1][i] += 1
    for j in range(b):
        for k in range(b, d):
            a[j][k] = a[k][j] = (1 + u * (k == b) + 2 * v * (j == b-1)
                                  + u * v * (tuned and j == b-1 and k == b))

    def cycle(i, edge01, edge12, direction):
        for j, k, weight in [(i, i+1, edge01), (i+1, (2 if i == 0 else b), edge12), ((2 if i == 0 else b), i, edge12)]:
            a[j][k] += weight + F(direction, 4)
            a[k][j] += weight - F(direction, 4)

    cycle(0, F(3, 2), F(1, 2), -1 if reverse else 1)
    r = 2 + u - b*u - (2 + u)*v
    cycle(b+1, 2 + u - 2*v - r/2, r/2, 1)
    if shortcut:
        a[2][b] += 1
        a[b][2] += 1
    for i in range(d):
        a[i][i] = (cap - sum(a[i][j]*w[j] for j in range(d) if i != j))/w[i]
    if not shortcut:
        if unit_untuned:
            assert all(0 < a[i][i] < 2*min(a[i][j] for j in range(d) if j != i)
                       for i in range(d))
        elif tuned:
            assert all(a[i][i] == 1 and min(a[i]) >= 1 for i in range(d))
        else:
            assert min(a[i][i] for i in range(b)) > 90*d
            assert all(45*d < a[i][i] < 50*d for i in range(b, d))
            assert all(0 < a[i][j] < 5 for i in range(d) for j in range(d) if i != j)
    return [[a[i][j]*w[j]/cap for j in range(d)] for i in range(d)], w


def minor(a, indices):
    rows = [[F(a[i][j]) for j in indices] for i in indices]
    result = F(1)
    while rows:
        h = next((k for k, row in enumerate(rows) if row[0]), None)
        if h is None:
            return 0
        rows[0], rows[h] = rows[h], rows[0]
        first = rows.pop(0)
        result *= first[0] if h == 0 else -first[0]
        rows = [[x - row[0]*y/first[0] for x, y in zip(row[1:], first[1:])]
                for row in rows]
    return result


def law(p, w, limit):
    d = len(w)
    den = 1
    for row in p:
        for x in row:
            den = den*x.denominator // gcd(den, x.denominator)
    a = [[int(x*den) for x in row] for row in p]
    assert all(min(row) >= 0 and sum(row) == den for row in a)
    assert all(sum(w[i]*a[i][j] for i in range(d)) == den*w[j] for j in range(d))
    freq = {}
    for j in range(d):
        vec = tuple(int(i == j) for i in range(d))
        freq[vec] = [w[i]*vec[i] for i in range(d)]
    for n in range(1, limit+1):
        total = sum(w)*den**(n-1)
        assert sum(map(sum, freq.values())) == total
        yield {v: F(sum(row), total) for v, row in freq.items() if sum(row)}
        if n == limit:
            break
        new = {}
        for vec, ends in freq.items():
            for j in range(d):
                next_vec = vec[:j] + (vec[j]+1,) + vec[j+1:]
                new.setdefault(next_vec, [0]*d)[j] = sum(x*row[j] for x, row in zip(ends, a))
        freq = new


def compare(p, q, w, limit):
    return [sum(x.get(k, 0) != y.get(k, 0) for k in x.keys() | y.keys())
            for x, y in zip(law(p, w, limit), law(q, w, limit))]


for d in range(6, 10):
    for tuned in [False, True]:
        p, w = build(d, tuned, False)
        q, _ = build(d, tuned, True)
        assert min(map(min, p)) > 0 and min(map(min, q)) > 0
        changes = [s for k in range(1, d+1) for s in combinations(range(d), k)
                   if minor(p, s) != minor(q, s)]
        assert len(changes) == 4 and all(len(s) == d-2 for s in changes)
        counts = compare(p, q, w, d)
        assert counts[:d-3] == [0]*(d-3) and counts[-1] > 0
        assert (counts[-3] > 0 and counts[-2] == 0) if tuned else (counts[-3] == 0 and counts[-2] > 0)
        print(d, 'tuned' if tuned else 'untuned', 'different minors', len(changes), 'counts', counts)
    p, w = build(d, False, False, unit_untuned=True)
    q, _ = build(d, False, True, unit_untuned=True)
    counts = compare(p, q, w, d-1)
    assert counts[:-1] == [0]*(d-2) and counts[-1] > 0
    assert minor(p, range(1, d-1)) != minor(q, range(1, d-1))
    print(d, 'unit-weight untuned differences through d-1:', counts)
    p, w = build(d, True, False, True)
    q, _ = build(d, True, True, True)
    counts = compare(p, q, w, d-1)
    assert counts[3] > 0 and counts[-1] > 0
    print(d, 'shortcut rejects equality at 4 and d-1:', counts[3], counts[-1])

for side in [0, 1]:
    a = ([[0,162,95,23], [98,0,63,119], [119,23,0,18], [63,95,2,0]],
         [[0,126,85,69], [126,0,69,85], [133,21,0,6], [21,133,6,0]])[side]
    weights = list(map(sum, a))
    p4 = [[F(x, t) for x in row] for row, t in zip(a, weights)]
    assert minor(a, range(3)) == [1428644, 1381212][side]
    if side == 0:
        first = p4
    else:
        counts = compare(first, p4, weights, 6)
        assert counts[2] == 0 and counts[1] > 0 and counts[3] > 0
        print('four states:', counts)
