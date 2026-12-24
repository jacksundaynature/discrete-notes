# Checks of the lemmas of Section 7 on all connected graphs with 3 <= n <= NM vertices.  Needs exact_graphs.py in this directory.
# Rational arithmetic:
#   L1   E_S t_w <= beta(w) for all w and all S that meet R_w                                   (Lemma 7.2)
#   L2a  mean time from v to N(w) <= min over shortest paths of  sum d(x_i) + d(x_j)/k           (proof of Lemma 7.3)
#   L2b  that minimum <= 3 m_w            L2c  E_v t_w <= that minimum + beta(w)                 (Lemma 7.3)
#   L3   E_S exp(lam t_w) <= 1/(1-lam beta(w)),  lam = 0.3/beta, 0.7/beta                        (Lemmas 7.2 and 7.4)
#   L4B  E_S t_y <= D/k + beta(y) for S containing h, dist(h,y)=2, k common neighbours           (Lemma 7.5, case (B))
#   L6   residue classes modulo 3 of a shortest path have degree sums <= N                       (Lemma 7.6)
# Floating point, n <= 6, times s = N/2, N, 2N, 4N, 8N (uniformization):
#   T    P(t_z>s) <= C exp(-s/D) from h, for shortest paths h,x_1,..,x_j=z with j>=2, where C is the product of
#        D/(D-d(x_1)) or 1/(1-beta(x_1)/D) and of D/(D-d(x_i)), 2<=i<j  (Lemma 7.5).  The first form needs d(x_1)<D,
#        the second beta(x_1)<D and d(x_1)<=D.  TX is a control: the second form where d(x_1)>D; violations are expected.
#   HF   P(tau_h<=s) >= prod_y P(t_y<=s)                                                          (inequality (7.1))
# Every line also reports the violations when the right side is multiplied by 0.99 and 0.8 (control).
# Usage: python3 large_n_lemmas.py 6
import sys, io, contextlib
from fractions import Fraction as F
from math import exp
NM = int(sys.argv[1]) if len(sys.argv) > 1 else 6
sys.argv = ['exact_graphs.py', '2']
with contextlib.redirect_stdout(io.StringIO()):
    import exact_graphs as eg
H = lambda k: sum((F(1, i) for i in range(1, k + 1)), F(0))
SCALES = (F(1), F(99, 100), F(4, 5))
stats = {k: [0, [0]*3, 0.0] for k in ('L1', 'L2a', 'L2b', 'L2c', 'L3', 'L4B', 'L6', 'T', 'TX', 'HF')}
def check(key, left, right, tol=0):
    s = stats[key]; s[0] += 1; s[2] = max(s[2], float(left)/float(right))
    for i, c in enumerate(SCALES): s[1][i] += left > c*right + tol
for n in range(3, NM + 1):
    N = n - 1; full = (1 << n) - 1; V = range(n)
    for b in eg.classes(n):
        d = [bin(x).count('1') for x in b]
        nb = [[y for y in V if b[x] >> y & 1] for x in V]
        rate = [[(y, sum((F(1, d[x]) for x in nb[y] if S >> x & 1), F(0))) for y in V if not S >> y & 1 and b[y] & S]
                for S in range(full + 1)]
        A = [sum((r for _, r in q), F(0)) for q in rate]
        def hit(T, lam=0):                      # E_S t_T, or E_S exp(lam t_T); T is a set of vertices
            f = [F(1 if lam else 0)]*(full + 1)
            for S in range(full - 1, 0, -1):
                if S & T: continue
                s = sum((r*f[S | 1 << y] for y, r in rate[S]), F(0))
                assert A[S] > lam
                f[S] = s/(A[S] - lam) if lam else (1 + s)/A[S]
            return f
        R = [sum(1 << x for x in nb[w] if d[x] > 1) for w in V]
        beta = []
        for w in V:
            a = bin(R[w]).count('1'); m = N - d[w]
            beta.append(1 + max(F(m), H(a - 1) + F(m, a)) if a else None)
        mean = [hit(1 << w) for w in V]
        dist = []
        for s in V:
            q = {s: 0}; o = [s]
            for x in o:
                for y in nb[x]:
                    if y not in q: q[y] = q[x] + 1; o.append(y)
            dist.append(q)
        for w in V:
            if not R[w]: continue
            states = [S for S in range(1, full) if S & R[w] and not S >> w & 1]
            for S in states: check('L1', mean[w][S], beta[w])
            for lb in (F(3, 10), F(7, 10)):
                e = hit(1 << w, lb/beta[w]) if all(A[S] > lb/beta[w] for S in range(1, full)) else None
                if e:
                    for S in states: check('L3', e[S], 1/(1 - lb))
            Z = [v for v in V if v != w and not b[w] >> v & 1]
            if Z: toM = hit(b[w])
            for v in Z:
                cur = {v: F(0)}; seen = {v}; best = None
                while best is None:
                    c = [s + F(d[x], bin(b[x] & b[w]).count('1')) for x, s in cur.items() if b[x] & b[w]]
                    if c: best = min(c); break
                    nx = {}
                    for x, s in cur.items():
                        for y in nb[x]:
                            if y not in seen: nx[y] = min(nx.get(y, s + d[x]), s + d[x])
                    seen |= set(nx); cur = nx
                check('L2a', toM[1 << v], best); check('L2b', best, F(3*len(Z))); check('L2c', mean[w][1 << v], best + beta[w])
                k = bin(b[w] & b[v]).count('1')
                if k:                           # here w plays the part of h, and v the part of the vertex at distance two
                    for S in range(1, full):
                        if S >> w & 1 and not S >> v & 1: check('L4B', mean[v][S], F(d[w], k) + beta[v])
        paths = []
        def extend(p):
            if len(p) > 1:
                paths.append(tuple(p))
                check('L6', max(sum(d[x] for x in p[:-1][r::3]) for r in range(3)), F(N))
            for y in nb[p[-1]]:
                if dist[p[0]][y] == len(p): extend(p + [y])
        for s in V: extend([s])
        if n > 6: continue
        q = float(max(A)); fr = [[(y, float(r)/q) for y, r in rate[S]] for S in range(full + 1)]; stay = [1 - float(a)/q for a in A]
        for s in (N/2, N, 2*N, 4*N, 8*N):
            law = []
            for h in V:                         # law of the occupied set at time s, started from {h}
                p = {1 << h: 1.0}; w = exp(-q*s); acc = {1 << h: w}; i = 0
                while i < q*s or w > 1e-18:
                    i += 1; new = {}
                    for S, x in p.items():
                        new[S] = new.get(S, 0) + x*stay[S]
                        for y, r in fr[S]: new[S | 1 << y] = new.get(S | 1 << y, 0) + x*r
                    p = new; w *= q*s/i
                    for S, x in p.items(): acc[S] = acc.get(S, 0) + w*x
                law.append(acc)
            late = [[sum(x for S, x in law[h].items() if not S >> y & 1) for y in V] for h in V]
            for h in V:
                pr = 1.0
                for y in V: pr *= 1 - late[h][y]
                check('HF', pr, law[h].get(full, 0.0), 1e-12)
            for p in paths:
                h = p[0]; D = d[h]
                if len(p) < 3 or any(d[x] >= D for x in p[2:-1]): continue
                rest = 1.0
                for x in p[2:-1]: rest *= D/(D - d[x])
                first = [D/(D - d[p[1]])] if d[p[1]] < D else []
                if D > 1 and d[p[1]] <= D and beta[p[1]] < D: first.append(1/(1 - float(beta[p[1]])/D))
                if d[p[1]] > D > 1 and beta[p[1]] < D:
                    check('TX', late[h][p[-1]], rest/(1 - float(beta[p[1]])/D)*exp(-s/D), 1e-12)
                if first: check('T', late[h][p[-1]], min(first)*rest*exp(-s/D), 1e-12)
print('n <= %d; violations with the right side times 1, 0.99, 0.8' % NM)
for k, s in stats.items(): print('%-4s checked %7d  violations %s  largest ratio %.4f' % (k, s[0], s[1], s[2]))
