"""For every word with n, m <= 7 that is not admissible: the matrices of Section 4 and the exact
value of tr W / tr(A^n B^m), which must exceed 1. With g_j / sqrt(2K) orthonormal and U_ij = <e_i, g_j>,
tr(A^n1 B^m1 ...) is the trace of a product of K x K matrices D_a^n1 U D_b^m1 U^T / (2K)."""
from fractions import Fraction as F
from common import admissible, block_words, matmul, trace, violated_arc


def value(ns, ms, a, b, u):
    k = len(a)
    prod = [[F(int(i == j)) for j in range(k)] for i in range(k)]
    for x, y in zip(ns, ms):
        left = [[a[i] ** x * u[i][j] * b[j] ** y for j in range(k)] for i in range(k)]
        prod = matmul(matmul(prod, left), [list(c) for c in zip(*u)])
        prod = [[z / (2 * k) for z in r] for r in prod]
    return trace(prod)


count = 0
for n in range(3, 8):
    for m in range(n, 8):
        tested = 0
        for ns, ms in block_words(n, m):
            if admissible(ns, ms):
                continue
            k = len(ns)
            phi, special, delta = violated_arc(ns, ms)
            # eps = 2^(-2 n m r); letters A, B have eigenvalues eps^(-phi/n), eps^(-phi/m)
            r = 1
            while F(2) ** (2 * n * m * r * delta) <= 2 * (2 * k) ** k:
                r += 1
            a = [F(2) ** (2 * m * r * phi[2 * i]) for i in range(k)]
            b = [F(2) ** (2 * n * r * phi[2 * i + 1]) for i in range(k)]
            u = [[F(0)] * k for _ in range(k)]
            for e in range(2 * k):                      # edge e joins vertices e and e+1
                v, w = e, (e + 1) % (2 * k)
                i, j = (v // 2, w // 2) if v % 2 == 0 else (w // 2, v // 2)
                u[i][j] = F(1, 2 ** (n * m * r)) if e == special else F(1)
            base = value((n,), (m,), a, b, u)
            word = value(ns, ms, a, b, u)
            assert base <= 1 and word > 1
            tested += 1
        count += tested
        print(n, m, "words not admissible, all with exact ratio > 1:", tested)
print("total", count)
