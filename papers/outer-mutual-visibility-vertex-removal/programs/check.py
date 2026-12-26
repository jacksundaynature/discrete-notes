"""Second program, separately written: lists all outer mutual-visibility sets of small graphs of Theorem 1, size by size.
For every ordered pair (s, t) the family of interior vertex sets of all shortest s,t-paths is listed explicitly; S is valid if for every s in S and every t some interior misses S."""
import sys

def comb(L, k, with_x):
    adj = {(i, p): set() for i in range(k) for p in range(L)}
    if with_x: adj["x"] = set()
    def e(a, b): adj[a].add(b); adj[b].add(a)
    for i in range(k):
        if i: e((i - 1, 0), (i, 0))
        for p in range(1, L): e((i, p - 1), (i, p))
        if with_x: e((i, L - 1), "x")
    return adj

def interiors(adj):
    V = list(adj); bit = {v: 1 << i for i, v in enumerate(V)}; out = []
    for s in V:
        paths = {s: {0}}; layer = [s]; seen = {s}; rows = []
        while layer:
            new = {}
            for u in layer:
                for w in adj[u]:
                    if w not in seen:
                        new.setdefault(w, set()).update(m | (0 if u == s else bit[u]) for m in paths[u])
            paths.update(new); seen |= set(new); layer = list(new)
            rows += [sorted(m) for m in new.values() if 0 not in m]
        assert len(seen) == len(V)
        out.append(rows)
    return out

def maximum(adj):
    P = interiors(adj); n = len(adj)
    ok = lambda S: all(any(not m & S for m in row) for s in range(n) if S >> s & 1 for row in P[s])
    level = [1 << i for i in range(n) if ok(1 << i)]; size = 0; counts = []
    while level:
        size += 1; counts.append(len(level))
        level = [S | 1 << j for S in level for j in range(S.bit_length(), n) if ok(S | 1 << j)]
    return size, counts

bad = 0
for L, k in ((4, 6), (4, 7), (4, 8), (4, 9), (4, 10), (4, 11), (6, 6), (6, 9)):
    q, c = maximum(comb(L, k, True)); good = q == 5; bad += not good
    print("L", L, "k", k, "mu_o(G) =", q, "numbers of sets by size", c, "ok" if good else "WRONG")
q, c = maximum(comb(4, 6, False)); bad += q != 6
print("L 4 k 6 mu_o(G-x) =", q)
print("Python checks passed" if not bad else "FAILED"); sys.exit(bad > 0)
