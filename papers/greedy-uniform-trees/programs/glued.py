#!/usr/bin/env python3
"""Bias of mixed spiders glued at one common leaf, from the clock formulas (floating point); Table 2 of the paper.
usage: glued.py check | table"""
import sys, math
from itertools import product, combinations, combinations_with_replacement
from fractions import Fraction as F

def single(k, l):
    N = 2 ** k; u = 1 / (N + 1); pc = b = 0.0; c = 1
    for j in range(k + 1):
        q = 1 / (l + 2 * j + 1); pc += c / N * q; b += c / N * abs(q - u); c = c * (k - j) // (j + 1)
    return (b + abs(pc - u)) / 2

def glued(sp, one=1.0):
    M = len(sp); u = one
    for k, l in sp: u /= 2 ** k + 1
    tot = 0 * one; mass = 0 * one
    for mask in range(1 << M):
        A = [i for i in range(M) if mask >> i & 1]; B = [i for i in range(M) if not mask >> i & 1]
        if A:                                  # the common leaf y is out
            pa = one; 
            lists = [[(math.comb(sp[i][0], j) * one / 2 ** sp[i][0] / (sp[i][1] + 2 * j), sp[i][1] + 2 * j) for j in range(sp[i][0] + 1)] for i in A]
            for L in lists: pa *= sum(x for x, _ in L)
            pa -= sum(math.prod((x for x, _ in t), start=one) / (sum(e for _, e in t) + 1) for t in product(*lists))
        for js in product(*[range(sp[i][0] + 1) for i in B]):
            cnt = 1; p = one
            for i, j in zip(B, js): cnt *= math.comb(sp[i][0], j); p /= 2 ** sp[i][0]
            Ns = [sp[i][1] + 2 * j for i, j in zip(B, js)]        # exponent N_i + 1
            if A:
                p *= pa
                for e in Ns: p *= 1 - one / e
            else:                              # y in: every centre has an earlier neighbour
                s = 0 * one
                for sub in range(1 << M):
                    c = one; ex = 0
                    for i, e in enumerate(Ns):
                        if sub >> i & 1: c *= one / e; ex += e
                        else: c *= 1 - one / e
                    s += c / (ex + 1)
                p *= s
            tot += cnt * abs(p - u); mass += cnt * p
    assert abs(mass - 1) < 1e-9
    return tot / 2

def best_single(n): return min((single(k, n - 1 - 2 * k), k, n - 1 - 2 * k) for k in range(1, n // 2) if 1 <= n - 1 - 2 * k)

def best_glued(n, M, K):
    best = (9,)
    for ks in combinations(range(K, 1, -1), M):
        # n = 1 + sum (l_i - 1 + 2 k_i + 1)
        base = [2 ** k - k for k in ks]; r = n - 1 - sum(b + 2 * k for b, k in zip(base, ks))
        if r < -base[0] // 2 or r > 2 * base[0]: continue
        for d in product(range(-2, 3), repeat=M - 1):
            l = [base[0] + r - sum(d)] + [b + x for b, x in zip(base[1:], d)]
            if min(l) < 2: continue
            b = glued(list(zip(ks, l)))
            if b < best[0]: best = (b, list(zip(ks, l)))
    return best

if __name__ == '__main__':
    if sys.argv[1] == 'check':
        sys.path.insert(0, __file__.rsplit('/', 1)[0] if '/' in __file__ else '.')
        import exact
        for sp in [((2, 2), (2, 2)), ((2, 3), (1, 2)), ((2, 2), (3, 3)), ((1, 2), (1, 3), (2, 2)), ((3, 5), (2, 2))]:
            assert glued(sp, F(1)) == exact.bias(exact.glued(sp)); print('clock formulas = recurrence for', sp)
    else:
        for q in (3, 4, 5, 6, 7):
            n = (4 ** q - 1) // 3; K = int(math.log2(n)) + 1
            s = best_single(n); r = (math.log2(n) ** (1 / 6)) * n ** (-4 / 3)
            print(f"n={n} spider T({s[1]},{s[2]}) {s[0]:.3e} ratio {s[0]/r:.2f}", end='')
            for M in ((2, 3) if n < 6000 else (2,)):
                b = best_glued(n, M, K)
                if len(b) > 1: print(f" | {M} glued {b[1]} {b[0]:.3e} ratio {b[0]/r:.2f}", end='')
            print(flush=True)
