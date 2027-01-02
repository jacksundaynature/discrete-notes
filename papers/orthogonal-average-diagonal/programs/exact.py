"""Exact checks with integers and fractions (Python 3, standard library only).

A. no N x d sign matrix with orthogonal columns for N < 4*ceil(d/4), 3 <= d <= 8 (exhaustive);
B. for 1 <= d <= 24 a sign matrix with N = h(d) rows, built from Sylvester/Paley/Hall-type data,
   and the identity of Theorem 1 tested on random integer matrices X;
C. arbitrary weights, d = 5: no weighted family of at most 7 sign vectors with uncorrelated coordinates;
D. cyclic 3 x 3 permutation matrix: an explicit average of 4 rational rotations that is 0.
"""
import random
from fractions import Fraction as Fr
from itertools import combinations, product

def maxcols(N):
    """largest number of pairwise orthogonal vectors in {1,-1}^N (exhaustive; first column all ones, WLOG)"""
    if N % 2: return 1
    full = (1 << N) - 1
    # first row all ones as well (change column signs), so bit 0 is 0
    half = [v for v in range(0, 1 << N, 2) if bin(v).count("1") == N // 2]
    best = 1
    def rec(k, cand):
        nonlocal best
        best = max(best, k)
        for i, v in enumerate(cand):
            if k + len(cand) - i <= best: return
            rec(k + 1, [w for w in cand[i + 1:] if 2 * bin(v ^ w).count("1") == N])
    rec(1, half)
    return best

mc = {N: maxcols(N) for N in range(1, 9)}
print("A. max number of orthogonal sign vectors in R^N, N=1..8:", [mc[N] for N in range(1, 9)])
h = {d: min(N for N in mc if mc[N] >= d) for d in range(1, 9)}
print("   h(d), d=1..8:", [h[d] for d in range(1, 9)])
assert [h[d] for d in range(1, 9)] == [1, 2, 4, 4, 8, 8, 8, 8]

def paley(q):  # q = 3 mod 4 prime: Hadamard matrix of order q+1
    sq = {x * x % q for x in range(1, q)}
    chi = lambda x: 0 if x % q == 0 else (1 if x % q in sq else -1)
    M = [[1] * (q + 1)]
    for i in range(q): M.append([-1] + [1 if i == j else chi(j - i) for j in range(q)])
    return M
def double(H): return [r + r for r in H] + [r + [-x for x in r] for r in H]
had = {1: [[1]]}
had[2] = double(had[1]); had[4] = double(had[2]); had[8] = double(had[4]); had[16] = double(had[8])
for q in (11, 19, 23): had[q + 1] = paley(q)
for n, H in had.items():
    assert all(x in (1, -1) for r in H for x in r)
    assert all(sum(H[i][a] * H[i][b] for i in range(n)) == (n if a == b else 0) for a in range(n) for b in range(n))
rng = random.Random(1)
hh = []
for d in range(1, 25):
    N = d if d <= 2 else 4 * ((d + 3) // 4)
    hh.append(N)
    E = [r[:d] for r in had[N]]
    for _ in range(5):
        X = [[rng.randint(-9, 9) for _ in range(d)] for _ in range(d)]
        for j in range(d):
            for k in range(d):
                assert sum(e[j] * X[j][k] * e[k] for e in E) == (N * X[j][j] if j == k else 0)
print("B. h(d), d=1..24:", hh, "identity verified on 5 random integer matrices for each d")

d = 5
V = [(1,) + s for s in product((1, -1), repeat=d - 1)]
pairs = list(combinations(range(d), 2))
col = [[Fr(v[a] * v[b]) for a, b in pairs] for v in V]
def positive_circuit(S):
    """True if the columns S have a one-dimensional space of relations, spanned by a strictly positive one"""
    n = len(S); M = [[col[s][i] for s in S] for i in range(len(pairs))]; piv = []; r = 0
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c]), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]; x = M[r][c]; M[r] = [y / x for y in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c]:
                f = M[i][c]; M[i] = [y - f * z for y, z in zip(M[i], M[r])]
        piv.append(c); r += 1
    if r != n - 1: return None
    f = next(c for c in range(n) if c not in piv)
    w = [Fr(0)] * n; w[f] = Fr(1)
    for i, c in enumerate(piv): w[c] = -M[i][f]
    return w if min(w) > 0 else None
res = []
for n in range(1, 9):
    c = 0; eq = 0
    for S in combinations(range(1, len(V)), n - 1):   # column signs: the all-ones vector V[0] is in the support
        w = positive_circuit((0,) + S)
        if w: c += 1; eq += len(set(w)) == 1
    res.append((n, c, eq))
print("C. d=5: (support size, minimal supports containing (1,..,1), those with equal weights):", res)
assert all(c == 0 for n, c, e in res if n < 8) and res[7][1] > 0

P = [[0, 0, 1], [1, 0, 0], [0, 1, 0]]
S = [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]
assert all(sum(s[i] * P[i][j] * s[j] for s in S) == 0 for i in range(3) for j in range(3))
print("D. cyclic permutation matrix, d=3: the four sign matrices of h(3)=4 give average 0")
