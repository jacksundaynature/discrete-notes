"""Checks of the steps of the proofs: the two matchings of Lemma 5, the dualities, the complexes X_n and Y_n,
the numbers a_n <= b_n, the Euler characteristic, the corollary, and the complex of all Morse matchings."""
import sys
from common import *
ok = True
def check(c):
    global ok
    ok &= bool(c); return "ok" if c else "FAIL"

def path_critical(S, m, r):
    """S subset of {1..m} without r consecutive elements: is it critical for the matching of the text?"""
    off = 0
    while m > 0:
        if (m < r or any(off + i not in S for i in range(2, r + 1)) or off + 1 in S): return False
        off += r + 1; m -= r + 1
    return True

def members(s): return {i + 1 for i in verts(s)}

def first(n, r):
    c = {}
    for s in no_run(n, r):
        S = members(s); a = b = 0
        while a + 1 in S: a += 1
        while n - b in S: b += 1
        m = n - 2 - a - b
        T = {x - a - 1 for x in S if a + 2 <= x <= n - b - 1}
        if path_critical(T, m, r): c[len(S)] = c.get(len(S), 0) + 1
    return c

def second(n, r):
    c = {}
    N = no_run(n, r)
    for s in N:
        if s & 1 or (s | 1) in N: continue
        S = members(s); a = b = 0
        while a + 2 in S: a += 1
        while n - b in S: b += 1
        m = n - 3 - a - b
        T = {x - a - 2 for x in S if a + 3 <= x <= n - b - 1}
        if m == -1 or path_critical(T, m, r): c[len(S)] = c.get(len(S), 0) + 1
    return c

print("1. Lemma 5: numbers of critical sets by size, both matchings, 2 <= r <= 6, 2r <= n <= 16")
good = True
for r in range(2, 7):
    for n in range(2 * r, 17):
        k, j = divmod(n, r + 1)
        if j == 0:
            good &= first(n, r) == {(r - 1) * k: r}
        else:
            D = (r - 1) * k + j - 1
            want1 = {D: j, D - 1: j - 1}; want2 = {D: r + 1 - j, D + 1: r - j}
            good &= first(n, r) == {k: v for k, v in want1.items() if v}
            good &= second(n, r) == {k: v for k, v in want2.items() if v}
print("  ", check(good))

print("2. K_n and D_n are the Alexander duals of the sets without 2 and 3 consecutive elements, 4 <= n <= 14")
good = True
for n in range(4, 15):
    full = (1 << n) - 1
    for G, r in ((K(n), 2), (nondominating(n), 3)):
        N = no_run(n, r)
        good &= G == {s for s in range(1 << n) if full & ~s not in N}
print("  ", check(good))

print("3. SM and SM_pure with both full simplices added: X_n and Y_n; intersections with the simplices, 6 <= n <= 11")
good = True
for n in range(6, 12):
    full = (1 << n) - 1
    R = set(range(1 << n)); L = {s << n for s in R}
    A, P = sm(n), sm_pure(n)
    good &= A | R | L == words(n)
    for Z in (A, P):
        good &= Z & R == K(n) and {s >> n for s in Z & L} == K(n)
    good &= betti(P | R | L, 3) == betti(P | R | L, 2) == {2: 1}
print("  ", check(good))

print("4. Lemma 7 for 6 <= n <= 10000; a_5 > b_5")
a = lambda n: next(iter(block_A(n))); b = lambda n: next(iter(block_K(n)))
print("  ", check(all(2 <= a(n) <= b(n) and (n < 10 or a(n) < b(n)) for n in range(6, 10001)) and a(5) > b(5)),
      " n=6..13:", [(a(n), b(n)) for n in range(6, 14)])

print("5. reduced Euler characteristic by transfer matrices, 6 <= n <= 1000")
def trace_powers(M, N):
    k = len(M); P = [[int(i == j) for j in range(k)] for i in range(k)]; out = [k]
    for _ in range(N):
        P = [[sum(P[i][l] * M[l][j] for l in range(k)) for j in range(k)] for i in range(k)]
        out.append(sum(P[i][i] for i in range(k)))
    return out
X = trace_powers([[1, -1, -1], [1, -1, 0], [1, 0, -1]], 1000)
O = trace_powers([[0, -1], [1, -1]], 1000)
def chi(d): return sum(v * (-1) ** k for k, v in d.items())
good = all(-(X[n] - 2 * O[n]) == chi(add(block_A(n), block_K(n), block_K(n))) for n in range(6, 1001))
good &= all(-sum((-1) ** bin(f).count("1") for f in sm(n)) == -(X[n] - 2 * O[n]) for n in range(4, 11))
print("  ", check(good))

print("6. corollary: SM(C_{n+3}) has the homology of the double suspension of SM(C_n) iff n = 2, 3 mod 4, 6 <= n <= 2000")
T = lambda n: add(block_A(n), block_K(n), block_K(n))
print("  ", check(all((T(n + 3) == {k + 2: v for k, v in T(n).items()}) == (n % 4 in (2, 3)) for n in range(6, 2001))))

print("7. all Morse matchings on C_n: Ind(C_2n) and two spheres S^(n-2), 4 <= n <= 9")
good = True
for n in range(4, 10):
    full = (1 << n) - 1
    M = {r | l << n for r in range(1 << n) for l in range(1 << n)
         if not r & l and not (((r << 1) | (r >> (n - 1))) & full) & l and r != full and l != full}
    q, j = divmod(2 * n, 3)
    ind = {q - 1: 2} if j == 0 else {q - 1: 1} if j == 1 else {q: 1}
    good &= betti(M, 3) == add(ind, {n - 2: 2})
print("  ", check(good))
print("lemmas:", "ALL OK" if ok else "FAILED")
sys.exit(not ok)
