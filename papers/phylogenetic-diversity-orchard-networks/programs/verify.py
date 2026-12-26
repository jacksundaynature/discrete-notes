"""Exact checks for average-tree phylogenetic diversity (APD) on orchard and normal networks.
Standard library only, exact rational arithmetic."""
import itertools, random, sys
from fractions import Fraction as F

class Net:
    """arcs: list of (tail, head, probability, length); leaves are the vertices of out-degree 0."""
    def __init__(s, arcs):
        s.arcs = arcs; s.O = {}; s.I = {}
        for i, (u, v, p, w) in enumerate(arcs):
            s.O.setdefault(u, []).append(i); s.I.setdefault(v, []).append(i)
        s.V = set(s.O) | set(s.I); s.leaves = {v for v in s.V if v not in s.O}
        s.ret = [v for v in s.I if len(s.I[v]) == 2]
        s.root, = [v for v in s.V if v not in s.I]
    def check_binary(s):
        for v in s.V:
            d = (len(s.I.get(v, [])), len(s.O.get(v, [])))
            assert d in {(0, 2), (1, 0), (1, 2), (2, 1)}, (v, d)
        assert len({(a[0], a[1]) for a in s.arcs}) == len(s.arcs)
        for v in s.V: assert sum(s.arcs[i][2] for i in s.I.get(v, [])) == (0 if v == s.root else 1)
    def order(s):
        deg = {v: len(s.I.get(v, [])) for v in s.V}; q = [s.root]; out = []
        while q:
            u = q.pop(); out.append(u)
            for i in s.O.get(u, []):
                v = s.arcs[i][1]; deg[v] -= 1
                if not deg[v]: q.append(v)
        assert len(out) == len(s.V); return out

def apd_switchings(N, Z):
    """definition: sum over all switchings"""
    tot = F(0); base = {v: N.I[v][0] for v in N.I if len(N.I[v]) == 1}
    for ch in itertools.product((0, 1), repeat=len(N.ret)):
        up = dict(base); P = F(1)
        for v, c in zip(N.ret, ch): up[v] = N.I[v][c]; P *= N.arcs[up[v]][2]
        used = set()
        for z in Z:
            v = z
            while v != N.root and up[v] not in used: used.add(up[v]); v = N.arcs[up[v]][0]
        tot += P * sum(N.arcs[i][3] for i in used)
    return tot

def apd_states(N, Z, order=None):
    """same number by a sweep from the leaves to the root over the random set of vertices that currently have a selected descendant"""
    dist = {frozenset(Z): F(1)}; tot = F(0)
    for v in (order or list(reversed(N.order()))):
        if v == N.root: continue
        new = {}
        for S, p in dist.items():
            if v not in S: new[S] = new.get(S, 0) + p; continue
            for i in N.I[v]:
                u, _, q, w = N.arcs[i]
                if q == 0: continue
                tot += p * q * w; T = (S - {v}) | {u}; new[T] = new.get(T, 0) + p * q
        dist = new
    return tot

def is_orchard(N):
    """cherry-picking until one leaf is left; greedy choice is enough (order does not matter for orchard networks)"""
    ch = {v: [N.arcs[i][1] for i in N.O.get(v, [])] for v in N.V}; pa = {v: [N.arcs[i][0] for i in N.I.get(v, [])] for v in N.V}
    root = N.root
    def suppress(v):
        nonlocal root
        if v == root and len(ch[v]) == 1:
            if ch[ch[v][0]] : root = ch[v][0]; pa[root].remove(v); ch[v] = []; ch.pop(v); pa.pop(v); suppress(root) if len(ch[root]) == 1 else None
        elif len(pa[v]) == 1 and len(ch[v]) == 1:
            u, w = pa[v][0], ch[v][0]; ch[u][ch[u].index(v)] = w; pa[w][pa[w].index(v)] = u; ch.pop(v); pa.pop(v)
    while True:
        L = [v for v in ch if not ch[v]]
        if len(L) == 1 and all(len(pa[v]) < 2 for v in pa): return True
        for x in L:
            p = pa[x][0]
            if len(ch[p]) == 2 and all(not ch[c] for c in ch[p]) and ch[p][0] != ch[p][1]:
                ch[p].remove(x); ch.pop(x); pa.pop(x); suppress(p); break
            if len(pa[p]) == 2:
                y = [(u, c) for u in pa[p] for c in ch[u] if c != p and not ch[c]]
                if y:
                    u = y[0][0]; ch[u].remove(p); pa[p].remove(u); suppress(p); suppress(u); break
        else: return False

def is_tree_child(N): return all(any(len(N.I[N.arcs[i][1]]) == 1 for i in N.O[v]) for v in N.O)
def is_normal(N):
    if not is_tree_child(N): return False
    def reach(a, b, skip):
        st = [a]; seen = set()
        while st:
            x = st.pop()
            for i in N.O.get(x, []):
                if i == skip: continue
                y = N.arcs[i][1]
                if y == b: return True
                if y not in seen: seen.add(y); st.append(y)
        return False
    return not any(reach(a[0], a[1], i) for i, a in enumerate(N.arcs))

def construction(n, edges, q, eps, clean=True, light=0):
    """the orchard network N(G; q, eps), described from the leaves upwards. Every line is a lineage ending in its own leaf."""
    low = {}; arcs = []; k = itertools.count()
    def leaf(x): low[x] = ('leaf', x)
    def horiz(a, b, p):            # arc from line a to line b, chosen with probability p
        t, r = ('t', next(k)), ('r', next(k))
        arcs.append([t, low[a], None, light]); arcs.append([r, low[b], None, light]); arcs.append([t, r, p, light]); low[a] = t; low[b] = r
    def merge(a, b, w=0):          # line b branches off line a; w = extra length on the top arc of b
        t = ('m', next(k)); arcs.append([t, low[a], None, light]); arcs.append([t, low[b], None, light + w]); low[a] = t; del low[b]
    leaf('g'); leaf('h')
    for e in edges: leaf(e)
    for v in range(n): leaf(v)
    if clean:
        horiz('g', 'h', q)
        for e in edges: horiz('g', e, q)
    for v in range(n):
        inc = [e for e in edges if v in e]; d = len(inc)
        for j, e in enumerate(inc[:-1]): horiz(e, v, F(1, d - j))
        merge(inc[-1], v)
    for e in edges: horiz('h', e, eps); merge('g', e)
    merge('g', 'h', 1)
    # an arc into a reticulation from its own line gets the complementary probability
    side = {b: p for a, b, p, w in arcs if p is not None}
    return Net([(a, b, p if p is not None else (1 - side[b] if b in side else F(1)), F(w)) for a, b, p, w in arcs])

def pad(N):
    """a new unselected leaf on every arc (Theorem 2)"""
    A = []
    for i, (u, v, p, w) in enumerate(N.arcs):
        s = ('s', i); A += [(u, s, F(1), w), (s, v, p, F(0)), (s, ('a', i), F(1), F(0))]
    return Net(A)

def random_network(rng, leaves, r):
    """a binary tree with leaves + 1 taxa, then r further arcs between subdivided arcs; random lengths and probabilities"""
    while True:
        k = itertools.count(1); E = [(0, 'x0'), (0, 'x1')]
        for i in range(2, leaves + 1):
            u, v = E.pop(rng.randrange(len(E))); c = next(k); E += [(u, c), (c, v), (c, 'x%d' % i)]
        for _ in range(r):
            i, j = rng.randrange(len(E)), rng.randrange(len(E)); a, b = E[i], E[j]; E = [e for h, e in enumerate(E) if h not in (i, j)]
            p, q = next(k), next(k)
            E += [(a[0], p), (p, q), (p, q), (q, a[1])] if i == j else [(a[0], p), (p, a[1]), (b[0], q), (q, b[1]), (p, q)]
        O = {}
        for u, v in E: O.setdefault(u, []).append(v)
        def cyc():
            col = {}
            def d(x):
                col[x] = 1
                for y in O.get(x, []):
                    if col.get(y) == 1 or (y not in col and d(y)): return True
                col[x] = 2; return False
            return d(0)
        if len(set(E)) < len(E) or cyc(): continue
        ind = {}; A = []
        for u, v in E: ind.setdefault(v, []).append(u)
        pr = {v: F(rng.randint(1, 6), 7) for v in ind if len(ind[v]) == 2}
        for u, v in E: A.append((u, v, F(1) if v not in pr else pr[v] if ind[v][0] == u else 1 - pr[v], F(rng.randint(0, 5))))
        return Net(A)

def image_counts(n, edges):
    """a[k] = number of maps f: V -> E, f(v) incident with v, with |image| = k"""
    a = [0] * (len(edges) + 1)
    for f in itertools.product(*[[e for e in edges if v in e] for v in range(n)]): a[len(set(f))] += 1
    return a
def matchings(n, edges):
    return sum(1 for M in itertools.combinations(edges, n // 2) if len({x for e in M for x in e}) == n) if n % 2 == 0 else 0
def predicted(n, edges, q, eps):
    a = image_counts(n, edges); m = len(edges); tot = sum(a)
    return 1 - q * sum(F(c, tot) * (1 - eps) ** k * (1 - eps + eps * q) ** (m - k) for k, c in enumerate(a))

def solve(M, b):
    n = len(M); A = [r[:] + [y] for r, y in zip(M, b)]
    for c in range(n):
        p = next(i for i in range(c, n) if A[i][c] != 0); A[c], A[p] = A[p], A[c]; A[c] = [x / A[c][c] for x in A[c]]
        for i in range(n):
            if i != c and A[i][c] != 0: A[i] = [x - A[i][c] * y for x, y in zip(A[i], A[c])]
    return [r[-1] for r in A]

GR = {'triangle': (3, [(0, 1), (0, 2), (1, 2)]), 'path4': (4, [(0, 1), (1, 2), (2, 3)]), 'C4': (4, [(0, 1), (1, 2), (2, 3), (0, 3)]),
      'K4': (4, list(itertools.combinations(range(4), 2))), 'K3,3': (6, [(i, j) for i in range(3) for j in range(3, 6)]),
      'prism': (6, [(0, 1), (0, 2), (1, 2), (3, 4), (3, 5), (4, 5), (0, 3), (1, 4), (2, 5)])}
if __name__ == '__main__':
    q = F(1, 2)
    for name in ('triangle', 'path4', 'C4', 'K4'):
        n, E = GR[name]; eps = F(1, 3); N = construction(n, E, q, eps); N.check_binary()
        assert is_orchard(N) and not is_tree_child(N)
        a = apd_states(N, N.leaves); assert a == predicted(n, E, q, eps)
        if len(N.ret) <= 14: assert a == apd_switchings(N, N.leaves); how = 'switchings and sweep'
        else: how = 'sweep'
        L = construction(n, E, q, eps, light=1)   # all lengths positive: 1, and 2 on the heavy arc
        U = Net([(u, v, p, F(1)) for u, v, p, w in N.arcs])
        assert apd_states(L, L.leaves) - apd_states(U, U.leaves) == a
        B = construction(n, E, q, eps, clean=False)     # control: without the clearing arcs the count is lost
        assert apd_states(B, B.leaves) == 1
        print(name, 'reticulations', len(N.ret), 'taxa', len(N.leaves), 'APD', a, how)
    for name in ('C4', 'K4', 'K3,3', 'prism'):
        n, E = GR[name]; m = len(E); pts = [F(1, j + 2) for j in range(m + 1)]; vals = []
        for eps in pts:
            N = construction(n, E, q, eps); vals.append((1 - apd_states(N, N.leaves)) / q)
        a = solve([[(1 - x) ** k * (1 - x + x * q) ** (m - k) for k in range(m + 1)] for x in pts], vals)
        d = 1
        for v in range(n): d *= sum(v in e for e in E)
        got = a[n // 2] * d; assert [x * d for x in a] == image_counts(n, E) and got == matchings(n, E)
        print(name, 'perfect matchings from', m + 1, 'APD values:', got)
    # Corollary 3: APD(X) from yes/no questions with integer lengths and integer thresholds
    for name in ('triangle', 'path4'):
        n, E = GR[name]; N = construction(n, E, q, F(1, 3)); B = 1
        for arc in N.arcs: B *= F(arc[2]).denominator * F(arc[3]).denominator
        M = Net([(u, v, p, w * B) for u, v, p, w in N.arcs]); assert all(F(arc[3]).denominator == 1 for arc in M.arcs)
        value = apd_states(M, M.leaves); lo, hi, asked = 0, int(sum(arc[3] for arc in M.arcs)) + 1, 0
        while hi - lo > 1:
            D = (lo + hi) // 2; asked += 1
            if value >= D: lo = D
            else: hi = D
        assert F(lo, B) == apd_states(N, N.leaves)
        assert F(lo, B) != apd_states(N, N.leaves) - F(1, B)      # one step lower is not the value
        print(name, 'APD from', asked, 'integer thresholds:', F(lo, B))
    # the padding, on random binary networks of any class, for every nonempty set of taxa
    rng = random.Random(1); nets = done = classes = 0
    while nets < 60:
        N = random_network(rng, rng.randint(1, 3), rng.randint(1, 3)); N.check_binary(); P = pad(N); P.check_binary(); nets += 1
        assert is_normal(P) and is_orchard(P); classes += not is_orchard(N)
        if len(N.ret) == 1 or nets % 3 == 0: L = [Z for k in range(1, len(N.leaves) + 1) for Z in itertools.combinations(sorted(N.leaves), k)]
        else: L = [tuple(N.leaves)]
        for Z in L:
            x = apd_switchings(N, Z); assert x == apd_switchings(P, Z) == apd_states(N, Z) == apd_states(P, Z); done += 1
    assert classes > 0
    print('padding:', nets, 'random networks,', classes, 'of them not orchard,', done, 'values compared')
    # the hard instances of Theorem 2, and the control that the new taxa must not be selected
    for name in ('triangle', 'path4'):
        n, E = GR[name]; N = construction(n, E, F(1, 3), F(2, 5)); P = pad(N); P.check_binary()
        assert is_normal(P) and is_orchard(P) and not is_normal(N)
        assert apd_states(P, N.leaves) == apd_states(N, N.leaves) != apd_states(P, P.leaves)
    print('ALL ASSERTIONS HOLD')
