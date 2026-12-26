"""Graphs H of radius at least 7: pseudorandom orders of the vertices of H, first-fit packing coloring with the colors 2, 3, ...
For each graph two orders with different largest colors are found, which proves strict inequality for its corona (Proposition 10)."""
import random
from verify import dist

def edges(n, E):
    a = [set() for _ in range(n)]
    for u, v in E:
        if u != v: a[u].add(v); a[v].add(u)
    return [sorted(x) for x in a]
def cycle(n, q=1): return edges(n, [(i, (i + d) % n) for i in range(n) for d in range(1, q + 1)])
def grid(a, b, torus):
    return edges(a * b, [(i * b + j, (i + 1) % a * b + j) for i in range(a) for j in range(b) if torus or i + 1 < a] +
                 [(i * b + j, i * b + (j + 1) % b) for i in range(a) for j in range(b) if torus or j + 1 < b])
def blown(n, m): return edges(n * m, [(i * m + x, (i + d) % n * m + y) for i in range(n) for d in (0, 1) for x in range(m) for y in range(m)])
def largest(D, order):
    X = {}
    for v in order:
        i = 2
        while any(D[v][x] <= i for x in X.get(i, ())): i += 1
        X.setdefault(i, []).append(v)
    return max(X)
def two(adj, rnd):
    D = dist(adj); n = len(adj); r = min(map(max, D)); assert 7 <= r < n; seen = set()
    for t in range(5000):
        o = rnd.sample(range(n), n); s = rnd.randrange(n)
        if t % 3: o.sort(key=lambda v: D[s][v] if t % 3 == 1 else -D[s][v])
        seen.add(largest(D, o))
        if len(seen) > 1: return True
    return False

if __name__ == "__main__":
    rnd = random.Random(10)
    fam = [("cycles with 14 to 40 vertices", [cycle(n) for n in range(14, 41)]),
           ("second and third powers of cycles", [cycle(q * n, q) for n in (14, 17, 20) for q in (2, 3)]),
           ("grids 8x8, 3x14, 2x14", [grid(8, 8, 0), grid(3, 14, 0), grid(2, 14, 0)]), ("tori 8x8, 3x14", [grid(8, 8, 1), grid(3, 14, 1)]),
           ("cycle with 14 vertices, each replaced by K_2, K_3, K_4", [blown(14, m) for m in (2, 3, 4)])]
    cubic = []
    while len(cubic) < 12:
        n = rnd.choice((60, 80, 120)); p = [v for v in range(n) for _ in range(3)]; rnd.shuffle(p); adj = edges(n, list(zip(p[::2], p[1::2])))
        if all(len(a) == 3 for a in adj):
            D = dist(adj)
            if max(D[0]) < n and min(map(max, D)) >= 7: cubic.append(adj)
    for name, L in fam + [("pseudorandom cubic graphs of radius at least 7", cubic)]:
        ok = [two(adj, rnd) for adj in L]; assert all(ok); print("%s: %d of %d graphs have two values" % (name, sum(ok), len(L)))
    k6 = edges(6, [(i, j) for i in range(6) for j in range(i)]); D = dist(k6)
    print("control, K_6 has one value:", len({largest(D, rnd.sample(range(6), 6)) for _ in range(500)}) == 1)
