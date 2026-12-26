"""Finite sanity checks for the lemmas used in the note (not part of any proof). Python 3, standard library.
The process: every white vertex picks one neighbour with probability proportional to the incoming weight and
turns blue if that neighbour was blue. Expected times are computed by exact recursion over blue sets (floats)."""
import itertools, math, random

def expected(n, w):
    """w[v] = {u: weight of the edge u->v}. Returns E[mask] for all nonempty masks."""
    full = (1 << n) - 1
    E = [math.inf] * (full + 1); E[full] = 0.0
    for S in sorted(range(1, full), key=lambda m: -bin(m).count("1")):
        dist = {0: 1.0}
        for v in range(n):
            if S >> v & 1: continue
            tot = sum(w[v].values()); p = sum(x for u, x in w[v].items() if S >> u & 1) / tot
            if p == 0: continue
            new = {}
            for U, q in dist.items():
                if p < 1: new[U] = new.get(U, 0) + q * (1 - p)
                new[U | 1 << v] = new.get(U | 1 << v, 0) + q * p
            dist = new
        stay = dist.pop(0, 0.0)
        E[S] = (1 + sum(q * E[S | U] for U, q in dist.items())) / (1 - stay)
    return E

def graph(n, edges, wt=lambda u, v: 1):
    w = [dict() for _ in range(n)]
    for a, b in edges: w[b][a] = wt(a, b); w[a][b] = wt(b, a)
    return w

def prufer(n, seq):
    deg = [1] * n
    for x in seq: deg[x] += 1
    edges = []
    for x in seq:
        leaf = min(i for i in range(n) if deg[i] == 1); edges.append((leaf, x)); deg[leaf] = 0; deg[x] -= 1
    a, b = [i for i in range(n) if deg[i] == 1]; edges.append((a, b))
    return edges

def cut(n, w, R):
    """Section 3.1: cut set such that every remaining component has mass < R."""
    mass = [len(w[v]) - 1 for v in range(n)]; B = set()
    def go(v, par):
        s = mass[v] + sum(go(u, v) for u in w[v] if u != par)
        if s >= R: B.add(v); return 0
        return s
    go(0, -1); return B, mass

def components(n, w, S):
    seen = set(S); out = []
    for v in range(n):
        if v in seen: continue
        comp = [v]; seen.add(v)
        for x in comp:
            for u in w[x]:
                if u not in seen: seen.add(u); comp.append(u)
        out.append(comp)
    return out

def bound(n, R, D, delta, C):
    theta = math.log1p((1 - delta) / (C * D))
    return R + 1 + (math.log(1 + n / R) + R / D * math.log(1 / delta)) / theta

# 0. the model reproduces the values of the source for paths started at the best single vertex (n = 4..7)
for n, val in zip((4, 5, 6, 7), (3.0000, 3.6667, 5.2222, 6.0370)):
    E = expected(n, graph(n, [(i, i + 1) for i in range(n - 1)]))
    best = min(E[1 << v] for v in range(n))
    assert abs(best - val) < 5e-5, (n, best)
print("source values for P4..P7 reproduced")

# 1. cut lemma and inequality (5) on 600 sampled labelled trees with 3 <= n <= 7 and random trees with n <= 11
rng = random.Random(1); ntests = 0; ratio = 0.0; broken = 0
trees = [(n, prufer(n, s)) for n in range(3, 8) for s in itertools.product(range(n), repeat=n - 2)]
rng.shuffle(trees); trees = trees[:600]
trees += [(n, prufer(n, [rng.randrange(n) for _ in range(n - 2)])) for n in (8, 9, 10, 11) for _ in range(25)]
for n, edges in trees:
    for C in (1, 3):
        wt = {}
        for a, b in edges:
            wt[a, b] = rng.choice((1, C)); wt[b, a] = rng.choice((1, C))
        w = graph(n, edges, lambda u, v: wt[u, v]); E = expected(n, w)
        for R in range(1, n):
            B, mass = cut(n, w, R)
            assert len(B) <= (n - 2) / R
            S = set(B) or {0}
            S |= set(rng.sample(range(n), rng.randrange(0, 2)))
            comps = components(n, w, S)
            for U in comps:
                W = sum(mass[v] for v in U); assert W < R and len(U) <= 1 + W
            if not comps: continue
            D = max(1, max(mass[v] for U in comps for v in U))
            m = sum(1 << v for v in S)
            for delta in (0.1, 0.5, 0.9):
                b = bound(n, R, D, delta, C); ntests += 1
                assert E[m] <= b + 1e-9
                ratio = max(ratio, E[m] / b); broken += E[m] > 0.3 * b   # control: a bound 0.3 times as large
print(f"inequality (5): {ntests} cases hold; largest E/bound = {ratio:.3f}; a bound 0.3 times as large fails {broken} times")
assert broken > 0

# 2. hub trees: E >= expected maximum over the untouched hubs >= (mean-1) H_m
def geomax(ds):
    tot = 0.0
    for k in range(1, len(ds) + 1):
        for sub in itertools.combinations(ds, k):
            tot += (-1) ** (k + 1) / (1 - math.prod(1 - 1 / d for d in sub))
    return tot
cases = 0; ctrl = 0
for C, leaves in [(C, l) for C in (1, 2, 5) for l in ([1, 1], [2, 1, 0], [2, 2, 2], [3, 2, 1], [3, 3], [4, 3], [2, 2, 1, 1])]:
    edges = []; hubs = []; heavy = set(); n = 1
    for l in leaves:
        h = n; n += 1; edges.append((0, h)); hubs.append(h); groups_start = n
        for _ in range(l): edges.append((h, n)); heavy.add((h, n)); n += 1
    w = graph(n, edges, lambda u, v: C if (u, v) in heavy or (v, u) in heavy else 1); E = expected(n, w)
    group = []; x = 1
    for l in leaves: group.append(sum(1 << i for i in range(x, x + l + 1))); x += l + 1
    for S in range(1, 1 << n):
        if S == (1 << n) - 1: continue
        ds = [1 + C * l for g, l in zip(group, leaves) if not S & g]
        if not ds: continue
        low = geomax(ds); H = sum(1 / i for i in range(1, len(ds) + 1))
        assert E[S] >= low - 1e-9 and low >= (min(ds) - 1) * H - 1e-9
        cases += 1; ctrl += E[S] < 2 * low
print(f"hub lower bound: {cases} (tree, seed set) cases hold; control with twice the bound fails {ctrl} times")
assert ctrl > 0

# 3. paths and cycles, n <= 11: exact throttling numbers against the elementary lower bounds
def th(n, E): return min(bin(S).count("1") + E[S] for S in range(1, 1 << n))
for n in range(3, 12):
    p = th(n, expected(n, graph(n, [(i, i + 1) for i in range(n - 1)])))
    c = th(n, expected(n, graph(n, [(i, (i + 1) % n) for i in range(n)])))
    assert p >= 2 * math.sqrt(n - 1) - 1 and c >= 2 * math.sqrt(n) - 1
    print(f"n={n:2d} th(P_n)={p:.4f} th(C_n)={c:.4f}")
print("all checks passed")
