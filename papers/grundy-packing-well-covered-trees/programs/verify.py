"""Packing colorings of coronas of trees, tested from the definitions. Standard library only.
  verify.py N M   all trees H with at most N vertices: chi and Gamma of the corona, and the construction of the proof;
                  pseudorandom trees with 12 to M vertices and random sets R: the construction only."""
import random, sys
from functools import lru_cache

def dist(adj):
    n = len(adj); D = []
    for s in range(n):
        d = [None] * n; d[s] = 0; q = [s]
        for v in q:
            for w in adj[v]:
                if d[w] is None: d[w] = d[v] + 1; q.append(w)
        D.append([10**6 if z is None else z for z in d])
    return D
def corona(adj):
    n = len(adj); return [list(adj[v]) + [n + v] for v in range(n)] + [[v] for v in range(n)]
def greedy(D, order):
    c = {}
    for v in order:
        i = 1
        while any(c[u] == i and D[u][v] <= i for u in c): i += 1
        c[v] = i
    return c
def valid(D, c): return all(c[u] != c[v] or D[u][v] > c[u] for u in c for v in c if u < v)

def classes(D, R, i):
    """all maximal subsets of R with pairwise distances larger than i"""
    out = []
    def bk(X, P, Q):
        if not P:
            if not Q: out.append(frozenset(X))
            return
        piv = max(P | Q, key=lambda u: sum(D[u][v] > i for v in P))
        for v in [v for v in P if v == piv or D[piv][v] <= i]:
            ok = {u for u in range(len(D)) if u != v and D[u][v] > i}
            bk(X | {v}, P & ok, Q & ok); P = P - {v}; Q = Q | {v}
    bk(frozenset(), frozenset(R), frozenset()); return out
def extremes(adj):
    """(chi, Gamma): each greedy coloring is a sequence of maximal classes, and an optimal coloring can be taken greedy"""
    D = dist(adj)
    @lru_cache(None)
    def go(R, i):
        if not R: return (i - 1, i - 1)
        z = [go(R - X, i + 1) for X in classes(D, R, i)]
        return (min(a for a, _ in z), max(b for _, b in z))
    return go(frozenset(range(len(adj))), 1)

def pal(k): return [2] + list(range(4, k + 1))
def color(D, R, k):
    """coloring of R with colors 2, 4, 5, ..., k, or None"""
    R = sorted(R, key=lambda v: sum(D[v][u] for u in R)); c = {}
    def rec(t):
        if t == len(R): return True
        for i in pal(k):
            if all(c[u] != i or D[u][R[t]] > i for u in R[:t]):
                c[R[t]] = i
                if rec(t + 1): return True
                del c[R[t]]
        return False
    return dict(c) if rec(0) else None
def reduce(D, c, k):
    """greedy recoloring in the order of the colors; no color grows"""
    e = {}
    for v in sorted(c, key=lambda v: c[v]):
        e[v] = next(i for i in pal(k) if all(e[u] != i or D[u][v] > i for u in e))
    return e

def hull_of(D, R): return {v for v in range(len(D)) if any(D[r][v] + D[v][s] == D[r][s] for r in R for s in R)}
def step(adj, D, R, a, c, k, stat):
    """Cases 1 and 2 of Section 4: c colors R - a with 2, 4, 5, ..., k and is greedy, a conflicts with every color, a is an
    end of a longest path in the hull of R. Returns an order of vertices of H whose last vertex gets a color above k + 1."""
    hull = hull_of(D, R); hn = lambda v: [w for w in adj[v] if w in hull]
    b = hn(a)[0]; assert len(hn(a)) == 1
    inner = [w for w in hn(b) if len(hn(w)) > 1]; assert len(inner) <= 1
    x = next(y for y in c if c[y] == 2 and y in adj[b]); NY = lambda c: {w for y in c if c[y] == 2 for w in adj[y]}
    if len(adj[x]) > 1: case = "1"; first = next(w for w in adj[x] if w != b); last = b
    elif not inner: return None                            # only if H is a star or R is not critical
    else:
        c0 = inner[0]; near = [w for w in adj[c0] if w != b and w in NY(c)]
        if c0 not in R: case = "2a"; first = b; last = c0
        elif near: case = "2b"; first = near[0]; last = b
        else:
            case = "2c"; c = dict(c); c[x], c[c0] = c[c0], 2; assert valid(D, c)
            c = reduce(D, c, k); assert c[c0] == 2
            if any(all(D[a][y] > i for y in c if c[y] == i) for i in pal(k)): return None    # impossible if R is critical
            first = next(w for w in adj[c0] if w != b); last = b
    stat[case] = stat.get(case, 0) + 1
    P = [first]
    for w in sorted(NY(c)):
        if all(D[w][p] >= 4 for p in P): P.append(w)
    return [y for y in c if c[y] == 2] + P + sorted((y for y in c if c[y] != 2), key=lambda y: c[y]) + [a, last]

def proof(adj, stat, rnd=None):
    """follows Section 4; returns q, a coloring of the corona with at most q colors, and an order of vertices of H that
    forces color q + 1; rnd: make the free choices of the proof at random"""
    n = len(adj); D = dist(adj)
    A = {v for v in range(n) if D[0][v] % 2 == 0}
    if len(A) == n - 1 or (rnd and 1 < len(A) and rnd.random() < .5): A = set(range(n)) - A      # a star: A = {center}
    B = set(range(n)) - A; q = 2
    while (full := color(D, A, q)) is None: q = 4 if q == 2 else q + 1
    col = {}
    for v in A: col[v] = full[v]; col[n + v] = 1
    for v in B: col[v] = 1; col[n + v] = 3
    if q == 2:
        v = next(v for v in range(n) if len(adj[v]) >= 2); stat["q=2"] = stat.get("q=2", 0) + 1
        return 3, col, [v] + adj[v]
    k = q - 1 if q > 4 else 2
    R = set(A); pool = sorted(A)
    if rnd: rnd.shuffle(pool)
    for v in pool:
        if color(D, R - {v}, k) is None: R.remove(v)
    far = max(D[r][s] for r in R for s in R); ends = sorted({r for r in R for s in R if D[r][s] == far})
    a = rnd.choice(ends) if rnd else ends[-1]
    if far == 2:                                           # R is the set of neighbors of one vertex b
        b = next(w for w in adj[a] if R <= set(adj[w])); assert R == set(adj[b])
        x = next(r for r in sorted(R) if len(adj[r]) > 1); a = next(r for r in sorted(R) if r != x)
        c = {x: 2, **{r: 4 + t for t, r in enumerate(r for r in sorted(R) if r not in (a, x))}}
    else: c = reduce(D, color(D, R - {a}, k), k)
    return q, col, step(adj, D, R, a, c, k, stat)

def general(adj, rnd, stat):
    """the step for a random set R, not critical, with a random greedy coloring"""
    n = len(adj); D = dist(adj); side = rnd.randrange(2); A = [v for v in range(n) if D[0][v] % 2 == side]
    if len(A) < 3: return
    R = set(rnd.sample(A, rnd.randint(3, len(A)))); far = max(D[r][s] for r in R for s in R)
    a = rnd.choice(sorted({r for r in R for s in R if D[r][s] == far})); c = {}
    for v in rnd.sample(sorted(R - {a}), len(R) - 1): c[v] = next(i for i in pal(n + 5) if all(c[u] != i or D[u][v] > i for u in c))
    c = reduce(D, c, n + 5); k = max(c.values())
    if any(all(D[a][y] > i for y in c if c[y] == i) for i in pal(k)): return
    order = step(adj, D, R, a, c, k, stat)
    if order is None: return
    assert len(set(order)) == len(order)
    g = greedy(dist(corona(adj)), [n + v for v in range(n)] + order); assert g[order[-1]] == max(k + 2, 5), (g, k)

def trees(n):
    """rooted trees by level sequences (Beyer and Hedetniemi); every tree occurs"""
    L = list(range(n))
    while True:
        adj = [[] for _ in range(n)]
        for v in range(1, n):
            u = max(w for w in range(v) if L[w] == L[v] - 1); adj[u].append(v); adj[v].append(u)
        yield adj
        p = max((i for i in range(n) if L[i] > 1), default=None)
        if p is None: return
        s = max(i for i in range(p) if L[i] == L[p] - 1)
        for i in range(p, n): L[i] = L[i - (p - s)]

def check(adj, stat, rnd=None):
    n = len(adj); G = dist(corona(adj)); q, col, order = proof(adj, stat, rnd)
    assert len(col) == 2 * n and valid(G, col) and max(col.values()) <= q and len(set(order)) == len(order)
    full = [n + v for v in range(n)] + order; full += [v for v in range(n) if v not in set(order)]
    g = greedy(G, full); assert g[order[-1]] == q + 1 if q > 3 else max(g.values()) >= 4
    return q

if __name__ == "__main__":
    N, M = int(sys.argv[1]), int(sys.argv[2]); stat = {}
    for H, want in (([[1], [0]], (3, 3)), ([[]], (2, 2)), ([[1], [0, 2], [1]], (3, 4))): assert extremes(corona(H)) == want
    for m in range(2, 7):
        star = [list(range(1, m + 1))] + [[0]] * m; assert extremes(corona(star)) == (3, m + 2)
    print("K_1, K_2, P_3 and stars with 2 to 6 leaves: as stated")
    from itertools import permutations, product
    g5 = [[1, 2, 3], [0, 4], [0, 3], [0, 2], [1]]          # triangle with a path of length 2
    for adj, want in ((g5, (3, 4)), (corona([[1], [0, 2], [1]]), (3, 4)), ([[1, 5], [0, 2], [1, 3], [2, 4], [3, 5], [4, 0]], (4, 4))):
        m = len(adj); D = dist(adj); hi = max(max(greedy(D, o).values()) for o in permutations(range(m)))
        lo = next(k for k in range(1, m + 1) if any(valid(D, dict(enumerate(c))) for c in product(range(1, k + 1), repeat=m)))
        assert (lo, hi) == want == extremes(adj)
    print("5-vertex graph, corona of P_3, C_6 by all orders and all maps: (3, 4), (3, 4), (4, 4)")
    for n in range(2, N + 4):
        for adj in trees(n):
            D = dist(adj); z = {len(X) for X in classes(D, range(n), 1)}
            assert (len(z) == 1) == all(sum(len(adj[w]) == 1 for w in adj[v]) == 1 for v in range(n) if len(adj[v]) > 1 or n == 2)
    print("trees with 2 to %d vertices: well-covered exactly if each vertex that is not a leaf has exactly one leaf" % (N + 3))
    for n in range(3, N + 1):
        cnt = 0; diffs = {}
        for adj in trees(n):
            lo, hi = extremes(corona(adj)); q = check(adj, stat); assert lo <= q < hi
            cnt += 1; diffs[hi - lo] = diffs.get(hi - lo, 0) + 1
        print("n = %d: %d rooted trees, Gamma - chi:" % (n, cnt), dict(sorted(diffs.items())))
    rnd = random.Random(96)
    for n in range(3, N + 2):
        for adj in trees(n):
            check(adj, stat, rnd)
    print("all trees with at most %d vertices with random choices: construction correct" % (N + 1))
    for t in range(400):
        n = rnd.randint(12, M); w = rnd.choice((2, 4, n)); adj = [[] for _ in range(n)]
        for v in range(1, n): u = rnd.randrange(max(0, v - w), v); adj[u].append(v); adj[v].append(u)
        if t % 2:                                          # bunches of leaves at the ends of a path or subdivided star
            adj = [[]]
            def new(u): adj.append([u]); adj[u].append(len(adj) - 1); return len(adj) - 1
            for _ in range(rnd.randint(2, 3)):
                u = 0
                for _ in range(rnd.randint(1, 4)): u = new(u)
                for _ in range(rnd.randint(2, 4)): new(u)
        check(adj, stat, rnd)
    print("400 pseudorandom trees with random choices: construction correct")
    st = {}
    for _ in range(60000):
        n = rnd.randint(4, 16); w = rnd.choice((1, 2, 3, n)); adj = [[] for _ in range(n)]
        for v in range(1, n): u = rnd.randrange(max(0, v - w), v); adj[u].append(v); adj[v].append(u)
        for _ in range(rnd.randint(0, 3)): adj.append([adj[0][0]]); adj[adj[0][0]].append(len(adj) - 1)
        general(adj, rnd, st)
    print("the main step for random sets R that need not be critical, cases:", dict(sorted(st.items())))
    p11 = [(i, i + 1) for i in range(10)] + [(1, 11), (1, 12), (9, 13)]; t10 = [(0, 2), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (5, 8), (8, 9)]
    for name, E, R, c in (("2a", p11, {0, 4, 6, 8, 10, 11, 12, 13}, {6: 2, 11: 2, 13: 2, 8: 4, 12: 4, 4: 5, 10: 5}),
                          ("2c", t10, {0, 1, 3, 5, 7, 9}, {1: 2, 7: 2, 9: 2, 3: 4, 5: 5})):          # examples of ANS-809, a = 0, q = 6
        n = len(E) + 1; adj = [[] for _ in range(n)]
        for u, v in E: adj[u].append(v); adj[v].append(u)
        D = dist(adj); side = {v for v in range(n) if D[0][v] % 2 == 0}; assert R <= side and set(c) == R - {0} and valid(D, c)
        assert color(D, side, 5) is None and color(D, side, 6) and color(D, R, 5) is None and all(color(D, R - {r}, 5) for r in R)
        st = {}; order = step(adj, D, R, 0, c, 5, st); g = greedy(dist(corona(adj)), [n + v for v in range(n)] + order)
        assert st == {name: 1} and g[0] == 6 and g[order[-1]] == 7
    print("trees with 14 and 10 vertices that reach the cases 2a and 2c with critical sets: correct")
    print("cases of the proof:", dict(sorted(stat.items())))
    D = dist(corona([[1], [0, 2], [1]])); print("control, two vertices of color 2 at distance 2 are rejected:", not valid(D, {0: 2, 2: 2}))
