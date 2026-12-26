"""Monte Carlo check of inequality (5) on larger trees (seeded, standard library)."""
import math, random
rng = random.Random(7)
def tree(n, kind):
    if kind == "uniform": return [(i, rng.randrange(i)) for i in range(1, n)]
    edges = []; deg = [0] * n            # preferential attachment: large degrees
    pool = [0]
    for i in range(1, n):
        j = rng.choice(pool); edges.append((i, j)); pool += [i, j]
    return edges
for n in (100, 400, 1600):
    for kind in ("uniform", "preferential"):
        adj = [[] for _ in range(n)]
        for a, b in tree(n, kind): adj[a].append(b); adj[b].append(a)
        L = 0.5 * math.log(n); R = math.ceil(math.sqrt(n)); mass = [len(a) - 1 for a in adj]
        order = sorted(range(n), key=lambda v: -mass[v])
        j = min(range(n), key=lambda j: j + L * mass[order[j]])
        B = set()
        par = [-1] * n; seq = [0]
        for x in seq:
            for u in adj[x]:
                if u != par[x]: par[u] = x; seq.append(u)
        acc = [0] * n
        for x in reversed(seq):
            s = mass[x] + acc[x]
            if s >= R: B.add(x); s = 0
            if par[x] >= 0: acc[par[x]] += s
        S = B | set(order[:j]) or {0}
        D = max(1, max(mass[v] for v in range(n) if v not in S)); delta = 0.5
        times = []
        for _ in range(400):
            blue = [v in S for v in range(n)]; white = [v for v in range(n) if not blue[v]]; t = 0
            while white:
                t += 1; new = [v for v in white if blue[rng.choice(adj[v])]]
                for v in new: blue[v] = True
                white = [v for v in white if not blue[v]]
            times.append(t)
        mean = sum(times) / len(times)
        theta = math.log1p((1 - delta) / D)
        bnd = R + 1 + (math.log(1 + n / R) + R / D * math.log(1 / delta)) / theta
        assert mean <= bnd
        print(f"n={n:5d} {kind:12s} seeds={len(S):4d} mean time={mean:8.2f} bound={bnd:8.2f} "
              f"seeds+time={len(S)+mean:8.2f} sqrt(n ln n)={math.sqrt(n*math.log(n)):7.2f}")
