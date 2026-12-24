# Complete graphs K_m with c_1 >= c_2 >= ... >= c_m pendant leaves (Theorem 6.4, Corollaries 6.5 and 6.6).  Rational arithmetic.
# W = largest value of sum 1/A_k over all admissible orders, by dynamic programming.  M = m-1, D = M+c_1, N = M+c_1+...+c_m.
# (0) W, computed from core starts only, agrees with exact_graphs.py, which treats the graph as a general graph and allows all starts
# (1) inequality (6.3) for all shapes with c_2 >= 1 and a bounded number of leaves; control: without the last two terms
# (2) all shapes with 1 <= c_2 <= m-1 that violate (6.1): W <= N H_N;  control: W <= D H_D
# (3) condition (6.1) for c_1 = c_2 = M, 4 <= M <= 200, and for M = 3, c_1 = c_2 = 1
# (4) statement (I) for two such graphs (m = 3 or 4, at most 4 leaves each) joined by a bridge between core vertices, n <= 10
#     (Corollary 6.6)
# Usage: python3 pendant_complete.py          (needs exact_graphs.py in this directory)
import sys, io, contextlib
from functools import lru_cache
from fractions import Fraction as F
sys.setrecursionlimit(100000)
H = lru_cache(None)(lambda k: sum((F(1, i) for i in range(1, k + 1)), F(0)))
def solver(m):
    # act: occupied core vertices as sorted pairs (leaves, unoccupied leaves); out: leaf numbers of the unoccupied ones
    @lru_cache(None)
    def V(act, out):
        b = len(out); A = sum(F(b + r, m - 1 + c) for c, r in act)
        if A == 0: return F(0)
        nxt = [V(tuple(sorted(act[:i] + ((c, r - 1),) + act[i+1:])), out)
               for i, (c, r) in enumerate(act) if r and (i == 0 or act[i-1] != act[i])]
        nxt += [V(tuple(sorted(act + ((c, c),))), out[:i] + out[i+1:]) for i, c in enumerate(out) if i == 0 or out[i-1] != c]
        return 1/A + max(nxt)
    return V
def worst(V, cs):
    cs = tuple(sorted(cs)); return max(V(((c, c),), cs[:i] + cs[i+1:]) for i, c in enumerate(cs))
def shapes(total, k, largest):                  # non-increasing k-tuples with the given sum
    if k == 0:
        if total == 0: yield ()
        return
    for a in range(min(total, largest), -1, -1):
        for rest in shapes(total - a, k - 1, a): yield (a,) + rest
def cond(M, c1, c2): return F(M + c2, M - 1) + 2*H(M)/(M + 1) <= H(M + c1) + 1

if __name__ == '__main__':
    sys.argv = ['exact_graphs.py', '2']
    with contextlib.redirect_stdout(io.StringIO()): import exact_graphs as eg
    n = bad = 0
    for m in (3, 4, 5):
        V = solver(m)
        for t in range(0, 9 - m):
            for cs in shapes(t, m, t):
                size = m + t; b = [0]*size; new = m
                for i in range(m):
                    b[i] |= ((1 << m) - 1) ^ (1 << i)
                    for _ in range(cs[i]): b[i] |= 1 << new; b[new] |= 1 << i; new += 1
                X = eg.run(b, size, False)[1]; n += 1; bad += max(X[1 << v] for v in range(size)) != worst(V, cs)
    print('(0) shapes with at most 8 vertices', n, 'disagreements', bad)
    n = bad = ctrl = 0; top = F(0)
    for m, T in ((3, 16), (4, 10), (5, 8), (6, 7), (7, 6)):
        V = solver(m); M = m - 1
        for t in range(2, T + 1):
            for cs in shapes(t, m, t):
                if cs[1] == 0: continue
                D = M + cs[0]; extra = (t - cs[0])*F(M + cs[1], M - 1) + 2*cs[1]*H(M)/m; d = worst(V, cs) - D*H(D)
                n += 1; bad += d > extra; ctrl += d > 0; top = max(top, d/extra)
    print('(1) shapes %d violations %d; control without the last two terms: %d; largest used fraction %s = %.4f' % (n, bad, ctrl, top, top))
    for M in (2, 3):
        V = solver(M + 1)
        for c2 in range(1, M + 1):
            n = bad = ctrl = 0; c1 = c2
            while not cond(M, c1, c2):
                for s in range(c2*(M - 1) + 1):
                    for rest in shapes(s, M - 1, c2):
                        cs = (c1, c2) + rest; N = M + sum(cs); D = M + c1; w = worst(V, cs)
                        n += 1; bad += w > N*H(N); ctrl += w > D*H(D)
                c1 += 1
            print('(2) M=%d c_2=%d: (6.1) fails for c_1 = %s; shapes %d violations %d; control %d'
                  % (M, c2, '%d..%d' % (c2, c1 - 1) if c1 > c2 else 'none', n, bad, ctrl))
    print('(3) failures', [M for M in range(4, 201) if not cond(M, M, M)] + ([] if cond(3, 1, 1) else [3]))
    def graph(m, cs):
        e = [(i, j) for i in range(m) for j in range(i)]; k = m
        for i, c in enumerate(cs):
            for _ in range(c): e.append((k, i)); k += 1
        return k, e
    parts = [(m, cs) for m in (3, 4) for t in range(5) for cs in shapes(t, m, t)]; n = bad = 0; top = F(0)
    for i, (m1, c1) in enumerate(parts):
        for m2, c2 in parts[:i+1]:
            (k1, e1), (k2, e2) = graph(m1, c1), graph(m2, c2); size = k1 + k2
            if size > 10: continue
            for x in range(m1):
                for y in range(m2):             # the bridge counts as a leaf on both sides; the second largest number must be <= m-1
                    for m, cs, z in ((m1, c1, x), (m2, c2, y)):
                        assert sorted(c + (j == z) for j, c in enumerate(cs))[-2] <= m - 1
                    b = [0]*size
                    for u, v in e1 + [(u + k1, v + k1) for u, v in e2] + [(x, y + k1)]: b[u] |= 1 << v; b[v] |= 1 << u
                    X = eg.run(b, size, False)[1]; q = max(X[1 << v] for v in range(size))/((size - 1)*H(size - 1))
                    n += 1; bad += q > 1; top = max(top, q)
    print('(4) cases %d violations %d largest ratio %.4f' % (n, bad, top))
