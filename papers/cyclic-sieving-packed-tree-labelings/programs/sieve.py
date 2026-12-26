"""Cyclic sieving for K-promotion on packed labelings of rooted forests, tested from the definitions. Standard library only.
  sieve.py N S  all rooted forests with at most N vertices and all numbers m of labels; one label per vertex up to S vertices.
  Trees with n + 1 vertices are forests with n vertices plus a root, so trees with at most S + 1 vertices are covered."""
import sys
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import gcd

lcm = lambda *a: a[0] if len(a) == 1 else lcm(a[0] * a[1] // gcd(a[0], a[1]), *a[2:]) if len(a) else 1

# ---- polynomials as coefficient tuples, and the recursion of the theorem ----
def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b): c[i + j] += x * y
    return tuple(c)
def add(a, b): n = max(len(a), len(b)); return tuple((a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n))
def sub(a, k):
    c = [0] * ((len(a) - 1) * k + 1)
    for i, x in enumerate(a): c[i * k] = x
    return tuple(c)
@lru_cache(None)
def binom(n, k):
    """Gaussian binomial coefficient by the q-Pascal rule"""
    if k < 0 or k > n: return (0,)
    return (1,) if k in (0, n) else add(binom(n - 1, k - 1), mul((0,) * k + (1,), binom(n - 1, k)))
def multinom(c):
    p = (1,); s = 0
    for x in c: s += x; p = mul(p, binom(s, x))
    return p
@lru_cache(None)
def words(M, m):
    """sum of the Gaussian multinomials over the letter counts of words of length M; letters: nonempty subsets of the children"""
    r = len(m); A = range(1, 1 << r); tot = (0,)
    def rec(a, left, need, c):
        nonlocal tot
        if a == 1 << r:
            if left == 0 and not any(need): tot = add(tot, multinom(c))
            return
        for x in range(min([left] + [need[i] for i in range(r) if a >> i & 1]) + 1):
            rec(a + 1, left - x, tuple(need[i] - x * (a >> i & 1) for i in range(r)), c + (x,))
    rec(1, M, m, ()); return tot
@lru_cache(None)
def forest(F, M):
    """(order, polynomial) for the M-packed labelings of the forest F, a tuple of trees; a tree is the tuple of its child trees"""
    if not F: return (1, (1,)) if M == 0 else None
    parts = []
    for m in product(range(1, M + 1), repeat=len(F)):
        if sum(m) < M: continue
        sub_ = [tree(T, k) for T, k in zip(F, m)]
        if None in sub_: continue
        if all(k == M for k in m):
            d = lcm(*[e for e, _ in sub_]); g = (1,)
            for e, f in sub_: g = mul(g, sub(f, d // e))
        else:
            w = words(M, m)
            if not any(w): continue
            L = lcm(*[e // gcd(e, k) for (e, _), k in zip(sub_, m)]); d = M * L; g = sub(w, L)
            for (e, f), k in zip(sub_, m): assert L * k % e == 0; g = mul(g, sub(f, L * k // e))
        parts.append((d, g))
    if not parts: return None
    D = lcm(*[d for d, _ in parts]); tot = (0,)
    for d, g in parts: tot = add(tot, sub(g, D // d))
    return D, tot
def tree(T, m): return forest(T, m - 1) if m >= 1 else None

# ---- the definitions: posets by parent lists, packed labelings, K-promotion ----
def poset(F):
    par = []
    def go(T, p): par.append(p); v = len(par) - 1; [go(U, v) for U in T]
    for T in F: go(T, -1)
    return par
def labelings(par, m, packed=True):
    n = len(par); f = [0] * n
    def rec(v, used):
        if packed and m - bin(used).count("1") > n - v: return
        if v == n: yield tuple(f); return
        for x in range((f[par[v]] if par[v] >= 0 else 0) + 1, m + 1): f[v] = x; yield from rec(v + 1, used | 1 << x)
    yield from rec(0, 0)
def kpromotion(par, m, f):
    g = [None if x == 1 else x for x in f]
    for j in range(2, m + 1):
        Y = [y for y in range(len(par)) if g[y] == j and par[y] >= 0 and g[par[y]] is None]
        for y in Y: g[par[y]] = j
        for y in Y: g[y] = None
    return tuple(m if x is None else x - 1 for x in g)
def orbits(par, m, packed=True):
    seen = set(); c = Counter()
    for f in labelings(par, m, packed):
        if f in seen: continue
        g = f; k = 0
        while True:
            seen.add(g); g = kpromotion(par, m, g); k += 1
            if g == f: break
        c[k] += 1
    return c
def residue(p, d):
    r = [0] * d
    for i, x in enumerate(p): r[i % d] += x
    return r
def sieves(p, d, c):
    s = [0] * d
    for k, mult in c.items():
        if d % k: return False
        for j in range(0, d, d // k): s[j] += mult
    return residue(p, d) == s

@lru_cache(None)
def trees(n): return tuple(forests(n - 1))
@lru_cache(None)
def forests(n):
    out = []
    def rec(left, big, cur):
        if left == 0: out.append(tuple(cur)); return
        for k in range(min(left, big[0]), 0, -1):
            T = trees(k); start = big[1] if k == big[0] else 0
            for i in range(start, len(T)): rec(left - k, (k, i), cur + [T[i]])
    rec(n, (n, 0), []); return tuple(out)
def hook(T):
    """the usual q-analogue [n]!/prod [h_x] of the hook length formula"""
    if not T: return (1,)
    size = lambda U: 1 + sum(map(size, U)); p = multinom([size(U) for U in T])
    for U in T: p = mul(p, hook(U))
    return p
def star(T):
    chain = lambda U: not U or len(U) == 1 and chain(U[0])
    return all(chain(U) for U in T) or len(T) == 1 and star(T[0])
def increasing(F, Q):
    """(order, polynomial) for all increasing labelings of F with labels in 1, ..., Q, not necessarily packed"""
    parts = []
    for m in range(1, Q + 1):
        z = forest(F, m)
        if z is None: continue
        d, f = z; L = d // gcd(d, m)
        parts.append((d, f) if m == Q else (Q * L, mul(sub(binom(Q, m), L), sub(f, L * m // d))))
    D = lcm(*[d for d, _ in parts]); tot = (0,)
    for d, g in parts: tot = add(tot, sub(g, D // d))
    return D, tot
def comb(n): return () if n == 0 else ((), comb(n - 1)) if n > 1 else ((),)

if __name__ == "__main__":
    N, S = int(sys.argv[1]), int(sys.argv[2]); assert [len(trees(n)) for n in range(1, 9)] == [1, 1, 2, 4, 9, 20, 48, 115]
    for n in range(1, S + 1):
        pairs = labs = orb = 0
        for F in forests(n):
            par = poset(F)
            for m in range(1 if n <= N else n, n + 1):
                c = orbits(par, m); z = forest(F, m); assert (z is None) == (not c)
                if not c: continue
                D, p = z; assert D == lcm(*c) and min(p) >= 0 and sum(p) == sum(k * x for k, x in c.items()) and sieves(p, D, c), (F, m)
                pairs += 1; labs += sum(p); orb += sum(c.values())
        print("n = %d: %d rooted forests, %d pairs (forest, m), %d labelings, %d orbits%s: order and sieving correct" % (n, len(forests(n)), pairs, labs, orb, "" if n <= N else " (only m = n)"), flush=True)
    # a tree with n + 1 vertices: the definition applied to the tree itself, with its root
    for n in range(1, N + 1):
        for T in trees(n):
            for m in range(1, n + 1):
                c = orbits(poset((T,)), m); z = tree(T, m); assert (z is None) == (not c)
                if c: assert z[0] == lcm(*c) and sieves(z[1], z[0], c)
    print("rooted trees with at most %d vertices, all m: correct" % N)
    k = 0
    for n in range(1, 5):
        for F in forests(n):
            for Q in range(max(1, n - 1), n + 4):
                c = orbits(poset(F), Q, False)
                if c: d, p = increasing(F, Q); assert d == lcm(*c) and sieves(p, d, c); k += 1
    print("increasing labelings that need not be packed, forests with at most 4 vertices: %d cases correct" % k)
    print("combs C_n, orders of K-promotion for m = n + 1, ..., 2n:")
    for n in range(3, 7): print("  n = %d:" % n, [tree(comb(n), m)[0] for m in range(n + 1, 2 * n + 1)])
    for n in range(1, 10):
        good = []
        for T in trees(n):
            d, p = tree(T, n)
            if residue(p, d) == residue(hook(T), d): good.append(T)
        print("n = %d: the usual q-hook formula sieves for %d of %d trees" % (n, len(good), len(trees(n))))
        assert all(T in good for T in trees(n) if star(T))
    d, p = tree(comb(3), 6); print("control: the usual formula for the comb C_3 is rejected:", not sieves(hook(comb(3)), d, orbits(poset((comb(3),)), 6)))
