"""Theorem 1 and Corollary 2 for all abelian groups of order 7..18, from the definition; Lemmas 5 and 6 for n<=16."""
import itertools
from math import isqrt
from common import *
def groups(n, least=2):
    if n == 1: yield ()
    for q in range(least, n + 1):
        if n % q == 0:
            for r in groups(n // q, q): yield (q,) + r
tot = 0
for n in range(7, 19):
    best = 0; cyc = 0
    for gr in groups(n):
        G = list(itertools.product(*map(range, gr))); ix = {g: i for i, g in enumerate(G)}
        add = lambda g, h: tuple((x + y) % m for x, y, m in zip(g, h, gr))
        neg = lambda g: tuple(-x % m for x, m in zip(g, gr))
        for A, B in itertools.combinations(G[1:], 2):
            D = [A, B, add(A, neg(B))]; D += [neg(g) for g in D]
            if len(set(D)) < 6: continue
            H = {G[0]}; todo = [G[0]]
            while todo:
                g = todo.pop()
                for s in (A, B):
                    if add(g, s) not in H: H.add(add(g, s)); todo.append(add(g, s))
            m = len(H); P = permanent([[ix[g], ix[add(g, A)], ix[add(g, B)]] for g in G]); tot += 1
            tri = lambda x: add(x, add(x, x))
            special = any(add(z, neg(x)) == tri(add(y, neg(x))) for x, y, z in itertools.permutations((G[0], A, B)))
            assert P <= p[m] ** (n // m) and (P == p[m] ** (n // m)) == special, (gr, A, B, P)
            best = max(best, P)
            if len(gr) == 1: cyc = max(cyc, P)
    m0 = min(m for m in range(7, n + 1) if n % m == 0)
    assert best == cyc == p[m0] ** (n // m0)
    print("n=%d maximum=%d m0=%d" % (n, best, m0))
print("groups: supports", tot, "all agree with Theorem 1 and Corollary 2")
cnt = 0
for n in range(7, 17):
    c = cosines(n)
    for L in lattices(n):
        a, b, d = L; red = lambda x, y: ((x - (y // d) * b) % a, y % d); N = min_norm(*L)
        D = [red(*q) for q in ((1, 0), (0, 1), (1, -1), (-1, 0), (0, -1), (-1, 1))]
        assert (len(set(D)) == 6 and (0, 0) not in D) == (N >= 7)
        if N < 7: continue
        ix = lambda x, y: red(x, y)[0] * d + red(x, y)[1]
        P = permanent([[ix(x, y), ix(x + 1, y), ix(x, y + 1)] for x in range(a) for y in range(d)])
        X = []
        for lo, hi in zip(det_bounds(L, c, True), det_bounds(L, c)):
            k = isqrt(hi >> W); assert k*k << W <= hi and lo <= k*k << W and hi < ((k + 1)**2 << W) and (k == 0 or lo > (k - 1)**2 << W); X.append(k)
        # D_eps is an integer, so the enclosure determines |D_eps| = k
        assert 2 * P == sum(X) and P <= 2 * max(X) and (P == p[n]) == (N == 7); cnt += 1
print("lattices:", cnt, "with n<=16; permanent = half the sum of the |D|, equality with p_n exactly for norm 7")
