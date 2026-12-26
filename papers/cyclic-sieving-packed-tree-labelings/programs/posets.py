"""Theorem 7: posets built from points by disjoint unions and by adding a minimum or a maximum, tested from the definitions.
  posets.py N   all such constructions with at most N elements and all numbers m of labels
A connected poset is () for a point, ("-", P) for P with a new minimum, ("+", P) for P with a new maximum; P is a tuple of connected posets."""
import sys
from collections import Counter
from functools import lru_cache
import sieve

def element(X, m): return ((1, (1,)) if m == 1 else None) if X == () else sieve.forest(X[1], m - 1) if m >= 2 else None
sieve.tree = element                                      # the recursion of Theorem 2, with these posets in place of trees

def build(P):
    """(number of elements, set of cover pairs) of the union"""
    n = 0; cov = set()
    for X in P:
        if X == (): n += 1; continue
        k, c = build(X[1]); cov |= {(a + n, b + n) for a, b in c}; low = {a for a, _ in c}; high = {b for _, b in c}
        if X[0] == "-": cov |= {(n + k, n + v) for v in range(k) if v not in high}
        else: cov |= {(n + v, n + k) for v in range(k) if v not in low}
        n += k + 1
    return n, cov
def order(n, cov):
    left = set(range(n)); out = []
    while left: M = [v for v in sorted(left) if not any(b == v and a in left for a, b in cov)]; out += M; left -= set(M)
    return out
def orbits(n, cov, m):
    seq = order(n, cov); below = {v: [a for a, b in cov if b == v] for v in range(n)}; f = [0] * n; X = []
    def rec(i, used):
        if m - len(used) > n - i: return
        if i == n: X.append(tuple(f)); return
        v = seq[i]
        for x in range(max([f[a] for a in below[v]], default=0) + 1, m + 1): f[v] = x; rec(i + 1, used | {x})
    rec(0, frozenset())
    def promote(f):
        g = [None if x == 1 else x for x in f]
        for j in range(2, m + 1):
            S = [(a, b) for a, b in cov if g[a] is None and g[b] == j]
            for a, b in S: g[a] = j
            for a, b in S: g[b] = None
        assert all(g[v] is not None or all(a != v for a, _ in cov) for v in range(n))
        return tuple(m if x is None else x - 1 for x in g)
    seen = set(); c = Counter()
    for x in X:
        if x in seen: continue
        y = x; k = 0
        while True:
            seen.add(y); y = promote(y); k += 1
            if y == x: break
        c[k] += 1
    assert len(seen) == len(X); return c
@lru_cache(None)
def connected(n): return ((),) if n == 1 else tuple((s, P) for P in unions(n - 1) for s in "-+")
@lru_cache(None)
def unions(n):
    out = []
    def rec(left, k, i, cur):
        if left == 0: out.append(tuple(cur)); return
        for size in range(min(left, k), 0, -1):
            C = connected(size)
            for j in range(i if size == k else 0, len(C)): rec(left - size, size, j, cur + [C[j]])
    rec(n, n, 0, []); return tuple(out)

if __name__ == "__main__":
    for n in range(1, int(sys.argv[1]) + 1):
        pairs = labs = 0
        for P in unions(n):
            size, cov = build(P); assert size == n
            for m in range(1, n + 1):
                c = orbits(n, cov, m); z = sieve.forest(P, m); assert (z is None) == (not c)
                if c: assert z[0] == sieve.lcm(*c) and min(z[1]) >= 0 and sieve.sieves(z[1], z[0], c); pairs += 1; labs += sum(z[1])
        print("n = %d: %d constructions, %d pairs (poset, m), %d labelings: order and sieving correct" % (n, len(unions(n)), pairs, labs), flush=True)
    diamond = ("+", (("-", ((), ())),)); n, cov = build((diamond,)); d, p = element(diamond, 4)
    print("four-element diamond, m = 4: order %d, polynomial %s" % (d, p)); assert len(cov) == 4 and p == (1, 1)
    print("control, a constant polynomial is rejected:", not sieve.sieves((2,), 2, orbits(n, cov, 4)))
