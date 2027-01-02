"""Shared exact routines. Standard library only."""
from fractions import Fraction as F
from itertools import product


def compositions(n, k):
    """All k-tuples of positive integers with sum n."""
    if k == 1:
        yield (n,)
        return
    for first in range(1, n - k + 2):
        for rest in compositions(n - first, k - 1):
            yield (first,) + rest


def block_words(n, m):
    """All (ns, ms): the words A^n1 B^m1 ... A^nK B^mK. Every cyclic class of words
    with n letters A and m letters B, n, m >= 1, occurs."""
    for k in range(1, min(n, m) + 1):
        for ns, ms in product(compositions(n, k), compositions(m, k)):
            yield ns, ms


def weight_interval(ns, ms):
    """Edge weights of the cycle A1 B1 A2 B2 ... AK BK (K >= 2) with the prescribed vertex sums
    ns[i]/n and ms[i]/m: c(A_i B_i) = s + u[i], c(B_i A_{i+1}) = w[i] - s.
    Returns u, w and the interval of s in which all weights lie in [0, 1/2]."""
    n, m = sum(ns), sum(ms)
    p = [F(a, n) for a in ns]
    q = [F(b, m) for b in ms]
    k = len(p)
    u, w, left = [], [], F(0)
    for i in range(k):
        u.append(left)
        w.append(q[i] - left)          # c(B_i A_{i+1}) = q_i - c(A_i B_i)
        left = p[(i + 1) % k] - w[i]   # c(A_{i+1} B_{i+1}) = p_{i+1} - c(B_i A_{i+1})
    assert left == 0                   # consistent around the cycle
    half = F(1, 2)
    low = max([-x for x in u] + [x - half for x in w])
    high = min([half - x for x in u] + list(w))
    return u, w, low, high


def admissible(ns, ms):
    if len(ns) == 1:
        return True
    _, _, low, high = weight_interval(ns, ms)
    return low <= high


def violated_arc(ns, ms):
    """For a word that is not admissible: a labelling phi of the 2K vertices by -1, 0, 1, the set of
    edges with overlap eps^(1/2), and the gain delta > 0 (Section 4 of the paper)."""
    n, m = sum(ns), sum(ms)
    k = len(ns)
    value = []
    for a, b in zip(ns, ms):
        value += [F(a, n), F(b, m)]
    size = 2 * k
    for start in range(size):
        total, sign = F(0), 1
        for length in range(1, size):
            total += sign * value[(start + length - 1) % size]
            sign = -sign
            arc = [(start + i) % size for i in range(length)]
            phi = [0] * size
            if length % 2 == 1 and total < 0:
                for i, v in enumerate(arc):
                    phi[v] = -1 if i % 2 == 0 else 1
                return phi, None, -total
            if length % 2 == 0 and total > F(1, 2):
                for i, v in enumerate(arc):
                    phi[v] = 1 if i % 2 == 0 else -1
                return phi, (start - 1) % size, total - F(1, 2)   # edge (start-1, start)
    return None


def matmul(x, y):
    cols = list(zip(*y))
    return [[sum(a * b for a, b in zip(r, c) if a and b) for c in cols] for r in x]


def trace(x):
    return sum(x[i][i] for i in range(len(x)))


def matpow(x, e):
    size = len(x)
    out = [[1 if i == j else 0 for j in range(size)] for i in range(size)]
    for _ in range(e):
        out = matmul(out, x)
    return out


def word_sum(a, b, n, m):
    """Sum of tr W over all words with n letters A and m letters B, by the recursion on the last letter."""
    size = len(a)
    zero = [[0] * size for _ in range(size)]
    one = [[int(i == j) for j in range(size)] for i in range(size)]
    row = [one] + [None] * m
    for j in range(1, m + 1):
        row[j] = matmul(row[j - 1], b)
    for _ in range(n):
        new = [matmul(row[0], a)]
        for j in range(1, m + 1):
            x, y = matmul(row[j], a), matmul(new[j - 1], b)
            new.append([[p + q for p, q in zip(r, s)] for r, s in zip(x, y)])
        row = new
    return trace(row[m])
