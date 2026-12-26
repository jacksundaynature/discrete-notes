"""Exact tools for resistance curvature of Cartesian products.
Every linear program is solved in floating point and then ACCEPTED only if a rational primal
solution and a rational dual solution are feasible and have equal objective value (exact arithmetic)."""
from fractions import Fraction as F
from itertools import permutations, combinations
from math import lcm
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix

def graphs(n):
    """connected simple graphs on n vertices, one per isomorphism class"""
    E = list(combinations(range(n), 2)); ix = {e: i for i, e in enumerate(E)}
    P = [[ix[tuple(sorted((p[a], p[b])))] for a, b in E] for p in permutations(range(n))]
    seen = bytearray(1 << len(E)); out = []
    for m in range(1 << len(E)):
        if seen[m]: continue
        bits = [i for i in range(len(E)) if m >> i & 1]
        for p in P: seen[sum(1 << p[i] for i in bits)] = 1
        ed = [E[i] for i in bits]
        if ncomp(n, ed) == 1: out.append(ed)
    return out

def ncomp(n, ed):
    p = list(range(n))
    def f(x):
        while p[x] != x: x = p[x]
        return x
    c = n
    for a, b in ed:
        a, b = f(a), f(b)
        if a != b: p[a] = b; c -= 1
    return c

def product(n, eg, m, eh):
    """vertex (v,h) -> v*m+h ; returns the edges"""
    return [(u*m+h, v*m+h) for u, v in eg for h in range(m)] + [(v*m+a, v*m+b) for v in range(n) for a, b in eh]

def cert(c, A, b, den=20000):
    """min c.x, A x >= b, x >= 0.  returns (value, x, y) exactly certified. A: list of dicts"""
    n = len(c); R = [i for i, r in enumerate(A) for _ in r]; C = [j for r in A for j in r]
    V = [float(v) for r in A for v in r.values()]
    M = csr_matrix((V, (R, C)), shape=(len(A), n))
    s = linprog([float(t) for t in c], A_ub=-M, b_ub=[-float(t) for t in b], bounds=(0, None), method='highs-ds')
    assert s.status == 0, s.message
    for d in (60, 1000, den, 10**6):
        x = [F(float(t)).limit_denominator(d) for t in s.x]
        y = [F(float(-t)).limit_denominator(d) for t in s.ineqlin.marginals]
        if min(x) < 0 or min(y) < 0: continue
        if any(sum(v*x[j] for j, v in r.items()) < bb for r, bb in zip(A, b)): continue
        col = [F(0)]*n
        for r, t in zip(A, y):
            if t:
                for j, v in r.items(): col[j] += v*t
        if any(p > q for p, q in zip(col, c)): continue
        val = sum(p*q for p, q in zip(c, x))
        if val == sum(p*q for p, q in zip(b, y)): return val, x, y
    raise ArithmeticError('no exact certificate')

def inner(N, ed, w):
    """for every vertex subset, the sum of the integer weights w of its internal edges"""
    M = np.arange(1 << N, dtype=np.int64); t = np.zeros(1 << N, dtype=np.int64)
    for (a, b), x in zip(ed, w):
        if x: t += np.int64(x)*((M >> a) & (M >> b) & 1)
    return t
_sz = {}
def size(N):
    if N not in _sz:
        M = np.arange(1 << N, dtype=np.int64); _sz[N] = sum((M >> i) & 1 for i in range(N))
    return _sz[N]

def ints(z):
    D = lcm(*[t.denominator for t in z]); w = [int(t*D) for t in z]
    assert D*64 < 2**55 and sum(abs(t) for t in w) < 2**60
    return D, w

def in_tree_polytope(N, ed, z):
    """exact test of  z>=0, z(E)=N-1, z(E[S])<=|S|-1 for every nonempty S"""
    if min(z) < 0 or sum(z) != N-1: return False
    D, w = ints(z); t = inner(N, ed, w)
    return bool(np.all(t[1:] <= D*(size(N)[1:]-1)))

def degrees(N, ed, z):
    d = [F(0)]*N
    for (a, b), t in zip(ed, z): d[a] += t; d[b] += t
    return d

def _cuts(N, ed, z, lim, slack=0.0):
    t = np.zeros(1 << N); M = np.arange(1 << N, dtype=np.int64)
    for (a, b), x in zip(ed, z):
        if x > 1e-12: t += x*((M >> a) & (M >> b) & 1)
    v = t-(size(N)-1)+slack; v[0] = -1; v[size(N) < 2] = -1; v[-1] = -1
    ix = np.argsort(-v)[:lim]
    return [int(i) for i in ix if v[i] > 1e-7]

def minmaxdeg(N, ed):
    """exact minimum over the spanning-tree polytope of the largest expected degree.
    returns (M, z, a): a = price vector of the vertices (dual of the degree constraints)"""
    k = len(ed); c = [F(0)]*k+[F(1)]
    base = [{**{e: F(-1) for e, p in enumerate(ed) if v in p}, k: F(1)} for v in range(N)]
    base += [{e: F(1) for e in range(k)}, {e: F(-1) for e in range(k)}]
    bb = [F(0)]*N+[F(N-1), F(1-N)]; S = [(1 << a) | (1 << b) for a, b in ed]
    while True:
        A = base+[{e: F(-1) for e, (a, b) in enumerate(ed) if s >> a & 1 and s >> b & 1} for s in S]
        b = bb+[F(1-bin(s).count('1')) for s in S]
        val, x, y = cert(c, A, b)
        new = [s for s in _cuts(N, ed, [float(t) for t in x[:k]], 40) if s not in S]
        if not new: break
        S += new
    assert in_tree_polytope(N, ed, x[:k]) and max(degrees(N, ed, x[:k])) == val
    return val, x[:k], y[:N]

def interior_margin(N, ed):
    """2-connected graph: largest eps with z_e>=eps, z(E[S])<=|S|-1-eps for proper S, |S|>=2, degrees<=2"""
    k = len(ed); c = [F(0)]*k+[F(-1)]
    base = [{e: F(-1) for e, p in enumerate(ed) if v in p} for v in range(N)]
    base += [{e: F(1) for e in range(k)}, {e: F(-1) for e in range(k)}]+[{e: F(1), k: F(-1)} for e in range(k)]
    bb = [F(-2)]*N+[F(N-1), F(1-N)]+[F(0)]*k; S = [(1 << a) | (1 << b) for a, b in ed]
    # eps >= 0 is imposed, so infeasibility means: no point with degrees <= 2 at all
    while True:
        A = base+[{**{e: F(-1) for e, (a, b) in enumerate(ed) if s >> a & 1 and s >> b & 1}, k: F(-1)} for s in S]
        b = bb+[F(1-bin(s).count('1')) for s in S]
        val, x, y = cert(c, A, b); eps = x[k]
        new = [s for s in _cuts(N, ed, [float(t) for t in x[:k]], 40, float(eps)) if s not in S]
        if not new: break
        S += new
    z = x[:k]; D, w = ints(z+[eps]); t = inner(N, ed, w[:k]); s = size(N); P = (s >= 2) & (s < N)
    assert np.all(t[P] <= D*(s[P]-1)-w[k]) and min(z) >= eps and sum(z) == N-1 and max(degrees(N, ed, z)) <= 2
    return eps

def classify(N, ed):
    """'RP', 'SRN' (nonnegative, not positive) or 'no', directly from the definition by polytopes"""
    M, z, a = minmaxdeg(N, ed)
    if M < 2: return 'RP', M, a
    if M > 2: return 'no', M, a
    return ('SRN' if interior_margin(N, ed) > 0 else 'no'), M, a

def lam(n, eg):
    """lambda(G): exact, with r and x.  variables r_0..r_{n-1}, x_e, L"""
    k = len(eg); L = n+k; h = F(1, 2)
    A = [{**{v: F(-1)}, **{n+e: -h for e, p in enumerate(eg) if v in p}, L: F(1)} for v in range(n)]; b = [F(0)]*n
    A += [{v: F(1) for v in range(n)}, {v: F(-1) for v in range(n)}]; b += [F(1), F(-1)]
    for s in range(1, (1 << n)-1):
        A.append({**{v: F(1) for v in range(n) if s >> v & 1}, **{n+e: h for e, (p, q) in enumerate(eg) if (s >> p ^ s >> q) & 1}}); b.append(F(1))
    val, x, _ = cert([F(0)]*L+[F(1)], A, b)
    return val, x[:n], x[n:L]

def kruskal(N, ed, a):
    """minimum over spanning trees of sum a_v deg(v)"""
    p = list(range(N)); tot = 0
    def f(x):
        while p[x] != x: x = p[x]
        return x
    for u, v in sorted(ed, key=lambda e: a[e[0]]+a[e[1]]):
        x, y = f(u), f(v)
        if x != y: p[x] = y; tot += a[u]+a[v]
    return tot

def Bform(n, eg, m, eh, a):
    """sum over thresholds of (b_t - 1), b_t from the block incidence graph (Theorem 2)"""
    tot = 0
    for t in range(2*max(a)):
        lab = {}; col = {}
        def blocks(k, ed):  # component label of each vertex
            q = list(range(k))
            for _ in range(k):
                for u, v in ed:
                    w = min(q[u], q[v]); q[u] = q[v] = w
            return q
        inc = []
        C = [blocks(n, [(u, v) for u, v in eg if a[u*m+h]+a[v*m+h] <= t]) for h in range(m)]
        R = [blocks(m, [(i, j) for i, j in eh if a[v*m+i]+a[v*m+j] <= t]) for v in range(n)]
        for v in range(n):
            for h in range(m): inc.append((('c', h, C[h][v]), ('r', v, R[v][h])))
        ids = {}
        for p, q in inc: ids.setdefault(p, len(ids)); ids.setdefault(q, len(ids))
        tot += ncomp(len(ids), [(ids[p], ids[q]) for p, q in inc])-1
    return tot
