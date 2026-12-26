"""Exact optimum of the reduced game for small X3C instances (standard library only).
Leaves stay with their centers in every partition in which all utilities are positive, so partitions of the set of stars are enough;
all of them are covered by dynamic programming over subsets of stars. Logarithms are rounded to integers in units 10^-60."""
import sys, itertools, random
from decimal import Decimal, getcontext
getcontext().prec = 90
SC = Decimal(10) ** 60
memo = {}
def lg(x):
    if x not in memo: memo[x] = int((Decimal(x).ln() * SC).to_integral_value())
    return memo[x]

def game(q, tri, B=None, h=None):
    """stars: sizes, adjacency of centers (bit masks); order: dummy, sets, elements, fillers"""
    m = len(tri); B = B or 3000 * m * m; h = h or 4000 * m * (B + 30); n = h - 1
    Z = n - m * (B + 30); assert Z >= 2
    size = [Z] + [B] * m + [10] * (3 * q) + [30] * (m - q); t = len(size); adj = [0] * t
    def join(a, b): adj[a] |= 1 << b; adj[b] |= 1 << a
    for j, T in enumerate(tri):
        join(0, 1 + j)
        for e in T: join(1 + j, 1 + m + e)
        for f in range(m - q): join(1 + j, 1 + m + 3 * q + f)
    assert sum(size) == n
    return m, B, h, size, adj

def value(C, h, size, adj):
    """sum of log utilities of the coalition formed by the stars in the mask C; None if some utility is not positive"""
    S = [a for a in range(len(size)) if C >> a & 1]; k = sum(size[a] for a in S); v = 0; leaf = h - (k - 1)
    if leaf <= 0: return None
    for a in S: v += (size[a] - 1) * lg(leaf) + lg(h * (size[a] - 1 + bin(adj[a] & C).count('1')) - (k - 1))
    return v

def optimum(h, size, adj):
    t = len(size); full = (1 << t) - 1; val = [None] * (full + 1)
    for C in range(1, full + 1): val[C] = value(C, h, size, adj)
    best = [None] * (full + 1); arg = [0] * (full + 1); best[0] = 0
    for S in range(1, full + 1):
        low = S & -S; rest = S ^ low; D = rest; b = None
        while True:
            C = D | low
            if val[C] is not None and best[S ^ C] is not None and (b is None or val[C] + best[S ^ C] > b): b = val[C] + best[S ^ C]; arg[S] = C
            if not D: break
            D = (D - 1) & rest
        best[S] = b
    P = []; S = full
    while S: P.append(arg[S]); S ^= arg[S]
    return best[full], P

def reference(m, q, B, h, size):
    K = B + 30; Z = size[0]
    return ((Z - 1) * lg(h - (Z - 1)) + lg(h * (Z - 1) - (Z - 1)) + (m * (B - 1) + 27 * q + 29 * (m - q)) * lg(h - (K - 1)) + 3 * q * lg(10 * h - (K - 1))
            + (m - q) * lg(30 * h - (K - 1)) + q * lg(h * (B + 2) - (K - 1)) + (m - q) * lg(h * B - (K - 1)))

def cover(q, tri): return any(len(set().union(*c)) == 3 * q for c in itertools.combinations(tri, q))

def classes(q, m):
    """families of m triples (repetition allowed) that cover 3q elements, up to renaming the elements"""
    E = range(3 * q); T = list(itertools.combinations(E, 3)); idx = {x: i for i, x in enumerate(T)}
    perms = [[idx[tuple(sorted(p[a] for a in x))] for x in T] for p in itertools.permutations(E)] if q < 3 else None
    seen = set()
    for F in itertools.combinations_with_replacement(range(len(T)), m):
        if len(set().union(*(T[i] for i in F))) < 3 * q or F in seen: continue
        if perms: seen.update(tuple(sorted(g[i] for i in F)) for g in perms)
        yield [T[i] for i in F]

def structure(P, m, q):
    """the dummy star is alone, and every other coalition has exactly one set star"""
    sets = ((1 << m) - 1) << 1
    return all(C == 1 or (not C & 1 and bin(C & sets).count('1') == 1) for C in P)

def run(q, fams, **kw):
    yes = no = wrong = over = bad = 0; gap = None
    for tri in fams:
        m, B, h, size, adj = game(q, tri, **kw); v, P = optimum(h, size, adj); T = reference(m, q, B, h, size); eps = 10 * h
        c = cover(q, tri); yes += c; no += not c; bad += not structure(P, m, q)
        reached = v >= T - eps
        wrong += reached != c; over += c and v > T + eps
        if not c and v < T: g = Decimal(T - v) / SC * h; gap = g if gap is None else min(gap, g)
    return yes, no, wrong, over, bad, gap

def direct(P, h, size, adj):
    """product of the utilities from the definition: n for a friend, -1 for an enemy, agent by agent"""
    n = h - 1; ag = [(a, i) for a in range(len(size)) for i in range(size[a])]; pr = 1; assert len(ag) == n
    def friends(x, y):
        if x[0] == y[0]: return x[1] == 0 or y[1] == 0
        return x[1] == 0 == y[1] and adj[x[0]] >> y[0] & 1
    for C in P:
        S = [x for x in ag if C >> x[0] & 1]
        for x in S: pr *= sum(n if friends(x, y) else -1 for y in S if y != x)
    return pr

def compare():
    """value() against direct() for random partitions of a small game"""
    R = random.Random(181); cnt = 0
    m, B, h, size, adj = game(2, [(0, 1, 2), (0, 3, 4), (1, 3, 5)], B=12, h=3 * 42 + 6)
    while cnt < 100:
        k = R.randint(1, 6); P = [0] * k
        for a in range(len(size)): P[R.randrange(k)] |= 1 << a
        P = [C for C in P if C]; v = [value(C, h, size, adj) for C in P]; p = direct(P, h, size, adj)
        assert None not in v and p > 0 and abs(sum(v) - int(Decimal(p).ln() * SC)) < 10 * h; cnt += 1
    return cnt

if __name__ == '__main__':
    tot = 0
    print(f"utilities from the definition agree with the formula in {compare()} random partitions of a game with 131 agents")
    for q, m in [(1, 1), (1, 2), (1, 3), (1, 4), (2, 2), (2, 3), (2, 4)]:
        y, n, w, o, b, g = run(q, classes(q, m)); tot += w + o + b
        print(f"q={q} m={m}: {y} classes with and {n} without an exact cover; wrong decisions {w}; optimum above T with a cover {o}; optimum of another form {b}" + (f"; least (n+1)(log T - log optimum) {g:.2f}" if g else ""), flush=True)
    F = [[(0,1,2),(3,4,5),(6,7,8),(0,3,6)], [(0,1,2),(2,3,4),(4,5,6),(6,7,8)], [(0,1,2),(0,3,4),(0,5,6),(0,7,8)], [(0,1,2),(0,3,4),(1,5,6),(6,7,8)]]
    y, n, w, o, b, g = run(3, F); tot += w + o + b
    print(f"q=3 m=4, {len(F)} chosen families: {y} with and {n} without; wrong decisions {w}; optimum above T with a cover {o}; other form {b}; least gap {g:.2f}", flush=True)
    X = list(classes(2, 3))
    for name, kw in [("B=40, n+1=4000m(B+30)", dict(B=40)), ("B=27000, n+1=m(B+30)+3", dict(h=3 * 27030 + 3))]:
        y, n, w, o, b, g = run(2, X, **kw); print(f"control {name}, q=2 m=3: {y} with and {n} without; wrong decisions {w}; optimum above T with a cover {o}; optimum of another form {b}"); tot += (w, o, b) != (2, 2, 4)
    print("ALL OK" if not tot else "FAILED"); sys.exit(bool(tot))
