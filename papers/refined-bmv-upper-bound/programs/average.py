"""Exact 3 x 3 counterexamples to  average of tr W <= tr(A^n B^m)  for (n-2)(m-2) > 4.
A = diag(1, a, 0), B = b1 b1^T + b b2 b2^T, b1 = (x, 1, 1), b2 = (1, 1, -1-x),
x = 2^-k, a = 2^-round(2k/n), b = 2^-round(2k/m). All arithmetic is in rational numbers."""
from fractions import Fraction as F
from itertools import combinations
from math import comb
from common import matmul, matpow, trace, word_sum


def pair(k, n, m):
    s, t = (4 * k + n) // (2 * n), (4 * k + m) // (2 * m)
    x, a, b = F(1, 2 ** k), F(1, 2 ** s), F(1, 2 ** t)
    v1, v2 = (x, F(1), F(1)), (F(1), F(1), -1 - x)
    assert sum(p * q for p, q in zip(v1, v2)) == 0
    A = [[F(1), 0, 0], [0, a, 0], [0, 0, 0]]
    B = [[v1[i] * v1[j] + b * v2[i] * v2[j] for j in range(3)] for i in range(3)]
    return A, B, s, t


def ratio(k, n, m):
    A, B, s, t = pair(k, n, m)
    top = word_sum(A, B, n, m) / comb(n + m, n)
    return top / trace(matmul(matpow(A, n), matpow(B, m))), s, t


def by_enumeration(k, n, m):
    """The same ratio, multiplying out every word separately."""
    A, B, _, _ = pair(k, n, m)
    total = F(0)
    for places in combinations(range(n + m), n):
        chosen, prod = set(places), [[F(int(i == j)) for j in range(3)] for i in range(3)]
        for i in range(n + m):
            prod = matmul(prod, A if i in chosen else B)
        value = trace(prod)
        assert value > 0                      # every word has positive trace in this family
        total += value
    return total / comb(n + m, n) / trace(matmul(matpow(A, n), matpow(B, m)))


def floor_log2(r):
    e = r.numerator.bit_length() - r.denominator.bit_length()
    return e if F(2) ** e <= r else e - 1


print("n m | least multiple k of 10 with ratio > 1 | s t | floor(log2 ratio) there | and at 4k")
for n in range(3, 9):
    for m in range(n, 13):
        if (n - 2) * (m - 2) <= 4:
            continue
        k = 10
        while ratio(k, n, m)[0] <= 1:
            k += 10
        r, s, t = ratio(k, n, m)
        big = ratio(4 * k, n, m)[0]
        assert big > r > 1
        note = ""
        if comb(n + m, n) <= 500:
            assert by_enumeration(k, n, m) == r
            note = " (also word by word)"
        print(n, m, "|", k, "|", s, t, "|", floor_log2(r), "|", floor_log2(big), note)
print("Pairs with (n-2)(m-2) <= 4, same family, largest ratio over k = 1..400 (must be at most 1):")
for n, m in [(3, 3), (3, 4), (3, 5), (3, 6), (4, 4)]:
    best = max(ratio(k, n, m)[0] for k in range(1, 401))
    assert best <= 1
    print(n, m, "%.6f" % float(best))
