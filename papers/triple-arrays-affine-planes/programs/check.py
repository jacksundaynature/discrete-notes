"""Checks for AMR-2026-183. Python 3, standard library only. The proofs do not use it.
Elements of F_q, q = p^k, are the integers 0..q-1 read as polynomials in base p; the direction infinity is q."""
import sys
from itertools import product, combinations

class Field:
    def __init__(s, p, k):
        s.p, s.k, s.q = p, k, p**k
        dig = [tuple(n // p**i % p for i in range(k)) for n in range(s.q)]
        num = {d: n for n, d in enumerate(dig)}
        s.add = [[num[tuple((a+b) % p for a, b in zip(x, y))] for y in dig] for x in dig]
        s.neg = [num[tuple(-a % p for a in x)] for x in dig]
        def mul(x, y, f):                      # product modulo the monic polynomial with low coefficients f
            r = [0]*(2*k-1)
            for i, a in enumerate(x):
                for j, b in enumerate(y): r[i+j] += a*b
            for i in range(2*k-2, k-1, -1):
                c = r[i]
                for j in range(k): r[i-k+j] -= c*f[j]
            return num[tuple(a % p for a in r[:k])]
        for f in product(range(p), repeat=k):  # first modulus that makes every nonzero multiplication a bijection
            M = [[mul(x, y, f) for y in dig] for x in dig]
            if all(len(set(M[x])) == s.q for x in range(1, s.q)): break
        else: raise ValueError
        s.mod, s.mul = f, M
        s.inv = [None] + [M[x].index(1) for x in range(1, s.q)]

def even(F, a, exchange=True):
    """Section 2. Returns sigma as a dict (x,y) -> list of images of 0..q-1, infinity."""
    q, A, M, I = F.q, F.add, F.mul, F.q
    d = A[A[M[a][a]][a]][1]; c = A[1][F.inv[a]]
    assert a > 1 and d
    root = [0]*q
    for z in range(q): root[M[z][z]] = z
    S = {}
    for x in range(q):
        t = []
        for i in range(q):
            if i == x: t.append(I)
            elif x == 0: t.append(M[A[a][1]][i])
            elif i == 0: t.append(M[c][x])
            elif x == M[a][i]: t.append(0)
            else: t.append(A[x][i])
        t.append(x)
        for y in range(q):
            if x == 0: m = root[M[y][F.inv[d]]] if y else None
            elif y == 0: m = 0
            elif y == M[x][x]: m = None
            else: m = A[x][root[y]]
            s = t[:]
            if m is not None and exchange: s[m], s[I] = s[I], s[m]
            S[x, y] = s
    return S

def odd(F, exchange=True):
    """Section 4."""
    q, A, M, N, I = F.q, F.add, F.mul, F.neg, F.q
    S = {}
    for x in range(q):
        for y in range(q):
            s = [A[A[m][x]][A[m][x]] for m in range(q)] + [None]
            u = N[A[x][x]]; w = N[A[M[x][x]][y]]
            al = s[w]
            if exchange: s[w] = u
            s[u] = I; s[I] = al if w != u else u
            S[x, y] = s
    return S

TABLE4 = """43120 43102 43021 40123
34102 24301 24013 24310
10423 32401 32410 30412
23041 12340 12043 10342"""

def verify(F, S):
    """(number of points without a derangement, number of lines on which condition (b) fails)"""
    q = F.q; full = list(range(q+1))
    badp = sum(sorted(s) != full or any(s[i] == i for i in full) for s in S.values())
    badl = 0
    for b in range(q):
        badl += len({S[b, y][q] for y in range(q)}) != q
        for i in range(q):
            badl += len({S[x, F.add[F.mul[i][x]][b]][i] for x in range(q)}) != q
    return badp, badl

def triple(F, S):
    """Build the array: the line of direction i through p goes into row sigma_p(i), column p; count everything."""
    q = F.q; T = [[None]*(q*q) for _ in range(q+1)]
    for (x, y), s in S.items():
        for i in range(q+1):
            T[s[i]][x*q+y] = (i, x) if i == q else (i, F.add[y][F.neg[F.mul[i][x]]])
    R = [frozenset(r) for r in T]; C = [frozenset(c) for c in zip(*T)]
    n = {}
    for r in T:
        for z in r: n[z] = n.get(z, 0) + 1
    assert all(len(r) == q*q for r in R) and all(len(c) == q+1 for c in C)
    return dict(symbols=len(n), replication=set(n.values()), RR={len(a & b) for a, b in combinations(R, 2)},
                CC={len(a & b) for a, b in combinations(C, 2)}, RC={len(a & b) for a in R for b in C})

def equivariant(F, S):
    q, M = F.q, F.mul
    act = lambda l, i: q if i == q else M[l][i]
    return all(S[M[l][x], M[M[l][l]][y]][act(l, i)] == act(l, s[i])
               for l in range(1, q) for (x, y), s in S.items() for i in range(q+1))

F = Field(2, 2); S = {(x, y): list(map(int, w)) for x, l in enumerate(TABLE4.split("\n")) for y, w in enumerate(l.split())}
print("q=4 table: modulus", F.mod, "bad points, bad lines", verify(F, S), "equivariant", equivariant(F, S), triple(F, S))
words = lambda i, b: "".join(str(S[(b, z) if i == 4 else (z, F.add[F.mul[i][z]][b])][i]) for z in range(4))
print("   values along the lines:", [" ".join(words(i, b) for b in range(4)) for i in range(5)])
T = {k: v[:] for k, v in S.items()}; T[0, 0][0], T[0, 0][1] = T[0, 0][1], T[0, 0][0]
print("   control, two images at the origin exchanged:", verify(F, T))
for k in range(3, 9):
    F = Field(2, k); q = F.q
    good = [a for a in range(2, q) if F.add[F.add[F.mul[a][a]][a]][1]]
    use = good if k <= 6 else good[:2]
    res = {verify(F, even(F, a)) for a in use}
    print(f"q={q}: modulus {F.mod}, admissible a: {len(good)}, tested: {len(use)}, (bad points, bad lines): {res}, "
          f"control without the exchange: {verify(F, even(F, good[0], False))}", flush=True)
    if q <= 16: print("   equivariant for all lambda:", all(equivariant(F, even(F, a)) for a in use))
    if q <= 32: print("   triple array:", triple(F, even(F, good[0])))
def bagchi(F):
    """The explicit array of [BB] (end of their Section 2), read as permutations as in Section 4."""
    q, A, M, N, I = F.q, F.add, F.mul, F.neg, F.q
    row = lambda i: I if i == I else N[A[i][i]]
    S = {}
    for t in range(q):
        for j in range(q):
            s = [None]*(q+1); t2 = M[t][t]
            for i in range(q+1):
                if i == I: s[N[A[t][t]]] = I                              # symbol (2t, *), direction -2t
                elif A[j][N[i]] == A[t][N[t2]]: s[I] = row(i)             # symbol t, the line x = t
                elif i == t: s[N[A[t2][j]]] = row(i)                      # symbol (t^2+j, *)
                else: s[N[A[t][i]]] = row(i)                              # symbol (t+i, *)
            S[t, j] = s
    return S

for p, k in [(3,1),(5,1),(7,1),(3,2),(11,1),(13,1),(5,2),(3,3),(7,2)]:
    F = Field(p, k); S = odd(F)
    print(f"odd q={F.q}: (bad points, bad lines): {verify(F, S)}, control: {verify(F, odd(F, False))}, equal to the array of [BB]: {S == bagchi(F)}", triple(F, S) if F.q <= 13 else "", flush=True)
