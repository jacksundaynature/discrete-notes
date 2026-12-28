"""Enumerate matrices by row prefixes and test the degree argument."""
from itertools import combinations


def candidates(n, k):
    choices = list(combinations(range(n), k))
    patterns = []
    for rows in choices:
        for cols in choices:
            mask = sum(1 << j for j in cols)
            patterns.append({i: (mask, 1 << j) for i, j in zip(rows, cols)})
    return patterns


def count(n, k):
    patterns = candidates(n, k)
    t = n - k
    options = []
    compatible = {}
    cover = {}
    for i in range(n):
        band = range(max(0, i - t), min(n, i + t + 1))
        values = [sum(1 << c for c in selected)
                  for d in range(t + 2) for selected in combinations(band, d)]
        options.append(values)
        for row in values:
            compatible[i, row] = sum(1 << p for p, w in enumerate(patterns)
                                     if i not in w or row & w[i][0] == w[i][1])
        for c in band:
            cover[i, c] = sum(1 << p for p, w in enumerate(patterns)
                              if i in w and w[i][1] == 1 << c)

    def visit(i, possible, needs, size):
        nonlocal best, number, valid
        if i == n:
            valid += 1
            if size > best:
                best = size
                number = 0
            if size == best:
                number += 1
            return
        for row in options[i]:
            remaining = possible & compatible[i, row]
            required = needs + [cover[i, c] for c in range(n) if row >> c & 1]
            if all(mask & remaining for mask in required):
                visit(i + 1, remaining, required, size + bin(row).count("1"))

    best = number = valid = 0
    visit(0, (1 << len(patterns)) - 1, [], 0)
    return valid, best, number


def witnessed(rows, k):
    n = len(rows)
    covered = [0] * n
    for w in candidates(n, k):
        if all(rows[i] & mask == bit for i, (mask, bit) in w.items()):
            for i, (_, bit) in w.items():
                covered[i] |= bit
    return rows == covered


def construction(n, k):
    return [1 << i if i < k - 2 else sum(1 << j for j in range(k - 2, n)
                                       if i + j != n + k - 3) for i in range(n)]


def require(condition):
    if not condition:
        raise ValueError("check failed")


print("n k valid maximum maximizers")
for n in range(3, 8):
    for k in range(max(3, n - 2), n + 1):
        valid, best, number = count(n, k)
        print(n, k, valid, best, number)
        t = n - k
        require(best == k + t*t + 3*t)
        matrix = construction(n, k)
        require(witnessed(matrix, k))
        require(sum(bin(row).count("1") for row in matrix) == best)
        require(not witnessed([3] + matrix[1:], k))
        require(not witnessed([(1 << n) - 1]*n, k))
        require(not witnessed([1 << i for i in reversed(range(n))], k))
print("12 constructions accepted and 36 negative controls rejected")

# Test two proposed inequalities on genuine strongly forcing matrices.
matrix = construction(8, 4)
require(witnessed(matrix, 4))
d = max(bin(row).count("1") for row in matrix)
zeros = 64 - sum(bin(row).count("1") for row in matrix)
require(zeros < (8-d)*(d+1) + 3*d)
print("Failed zero estimate:", zeros, "<", (8-d)*(d+1) + 3*d)

matrix = construction(6, 4)
require(witnessed(matrix, 4))
for indices in [(0, 1, 2, 5), (0, 1, 3, 4)]:
    for i in indices:
        require([j for j in indices if matrix[i] >> j & 1] == [i])
require(bin(matrix[2]).count("1") > 2-2+2)
print("Failed omitted-row estimate: 3 > 2")

# Check necessary integer conditions in the theorem ranges.
tested = 0
exceptions = []
for k in range(3, 101):
    b = k - 2
    for t in range(301):
        if k > 5 and t > 3 and 2*t < k*b:
            continue
        for u in range(1, min(t, b-1) + 1):
            tested += 1
            d = t + 1 - u
            budget = b*u - 1
            if u*(t+k) >= b*t or d < u+3:
                continue
            if u*d <= budget + b*(budget//(u+1)):
                exceptions.append((k, t, u))
require(exceptions == [(5, 4, 1), (5, 5, 1)])
print("Parameter triples checked:", tested)
print("Cases requiring the row pairing argument (k,t,u):", exceptions)
