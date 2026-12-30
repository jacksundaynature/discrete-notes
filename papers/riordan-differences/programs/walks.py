"""Count weighted peakless prefixes and test conjugation and false rules."""
from math import comb

N = 20


def walks(j):
    states = {(0, False): 1}
    rows = []
    for n in range(N + 1):
        row = [0] * (N + 1)
        following = {}
        for (height, north), count in states.items():
            row[height] += count
            for step, weight in [(1, 1), (0, 1), (-1, j)]:
                if step == -1 and (north or height == 0):
                    continue
                key = height + step, step == 1
                following[key] = following.get(key, 0) + weight * count
        rows.append(row)
        states = following
    return rows


def product(a, b):
    return [[sum(a[n][i] * b[i][k] for i in range(k, n + 1))
             for k in range(N + 1)] for n in range(N + 1)]


def inverse(a):
    result = [[0] * (N + 1) for _ in range(N + 1)]
    for n in range(N + 1):
        assert a[n][n] == 1
        result[n][n] = 1
        for k in range(n):
            result[n][k] = -sum(a[n][i] * result[i][k] for i in range(k, n))
    return result


def change(j):
    return [[0 if n < k or (n - k) % 2 else
             (-j)**((n-k)//2) * comb((n+k)//2, k)
             for k in range(N + 1)] for n in range(N + 1)]


def triangle(b):
    rows = [[1] + [0] * N]
    for n in range(N):
        row = [0] * (N + 1)
        for k in range(n + 2):
            row[k] = (rows[n][k-1] if k else 0) + sum(
                value * rows[n-i][k+i] for i, value in enumerate(b) if 2*i <= n-k)
        rows.append(row)
    return rows


def column(matrix, size):
    return [row[0] for row in matrix[:size]]


rna = walks(1)
for j in range(-4, 6):
    c = product(change(j), inverse(change(1)))
    target = walks(j)
    assert product(product(c, rna), inverse(c)) == target
    assert target == triangle([j**i for i in range(N//2)])
    if j == 3:
        print("S(1,1,3) first column:", column(target, 8))
        assert product(product(inverse(c), rna), c) != target
        print("reversed conjugation rejected")
print("walks, recurrence and conjugation agree for rows 0..20 and j=-4..5")

m = triangle([1, 1])
square = column(product(m, m), 8)
twice = column(triangle([2, 2]), 8)
assert square[:7] == twice[:7] and square[7] - twice[7] == -2
print("square:", square)
print("twice B:", twice)
scaled = [2**n * m[n][0] for n in range(4)]
wanted = column(triangle([1, 4]), 4)
assert scaled != wanted
print("diagonal scaling:", scaled)
print("argument scaling:", wanted)
