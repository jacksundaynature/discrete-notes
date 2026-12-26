"""The construction for connected graphs H of radius at most 6 that are not complete, tested from the definitions.
  radius.py N T   all labeled connected graphs with 3 to N vertices (every admissible s), T pseudorandom graphs with 8 to 40 vertices"""
import random, sys
from itertools import combinations
from verify import dist, corona, greedy, valid

def construct(adj, D, s, rnd):
    """returns the classes X_2, X_3, ... of a greedy coloring of H whose last class is {s}, or the color at which it fails"""
    n = len(adj); v = rnd.choice([w for w in range(n) if D[s][w] == 2]); t = rnd.choice([w for w in adj[s] if w in adj[v]])
    left = set(range(n)); X = {}; i = 2
    while left != {s}:
        near = [t] if i == 2 else [v] if i == 3 else [w for w in left if w != s and D[s][w] <= i]
        if not near: return i, None
        X[i] = [rnd.choice(near)]
        for w in rnd.sample(sorted(left), len(left)):
            if all(D[w][x] > i for x in X[i]): X[i].append(w)
        assert s not in X[i]; left -= set(X[i]); i += 1
    X[i] = [s]; return i, X

def test(adj, s, rnd):
    n = len(adj); D = dist(adj); k, X = construct(adj, D, s, rnd)
    if X is None: return k
    G = dist(corona(adj)); order = [n + v for v in range(n)] + [w for i in sorted(X) for w in X[i]]
    g = greedy(G, order); assert k >= 4 and max(g.values()) == k and all(g[w] == i for i in X for w in X[i])
    one = set(X[3]) | {s}; c = {n + v: 3 if v in one else 1 for v in range(n)}
    c.update({w: 1 if w in one else i for i in X for w in X[i]})
    assert len(c) == 2 * n and valid(G, c) and max(c.values()) <= k - 1
    return 0

if __name__ == "__main__":
    N, T = int(sys.argv[1]), int(sys.argv[2]); rnd = random.Random(809)
    for n in range(3, N + 1):
        E = list(combinations(range(n), 2)); graphs = runs = 0
        for m in range(1, 1 << len(E)):
            adj = [[] for _ in range(n)]
            for b, (u, w) in enumerate(E):
                if m >> b & 1: adj[u].append(w); adj[w].append(u)
            D = dist(adj)
            if max(D[0]) > n or all(len(a) == n - 1 for a in adj): continue
            graphs += 1
            for s in range(n):
                if max(D[s]) >= 2: assert test(adj, s, rnd) == 0; runs += 1
        print("n = %d: %d labeled graphs, %d choices of s: correct" % (n, graphs, runs))
    ok = {}; fail = {}
    for _ in range(T):
        n = rnd.randint(8, 40); w = rnd.choice((1, 2, 3, 6, n)); adj = [set() for _ in range(n)]
        for v in range(1, n): u = rnd.randrange(max(0, v - w), v); adj[u].add(v); adj[v].add(u)
        for _ in range(rnd.randint(0, n)):
            u = rnd.randrange(n); v = min(n - 1, u + rnd.randint(1, 4))
            if u != v: adj[u].add(v); adj[v].add(u)
        adj = [sorted(a) for a in adj]; D = dist(adj); s = rnd.randrange(n); e = max(D[s])
        if e < 2: continue
        z = test(adj, s, rnd); d = fail if z else ok; d[e] = d.get(e, 0) + 1; assert z == 0 or e >= 7 and z >= 6
    print("pseudorandom graphs, number of correct runs by the eccentricity of s:", dict(sorted(ok.items())))
    print("runs in which s cannot be kept, only possible from eccentricity 7 on:", dict(sorted(fail.items())))
