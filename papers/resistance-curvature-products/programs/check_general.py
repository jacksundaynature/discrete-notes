"""Theorem 2: component formula = Kruskal; the prices found by the LP certify failure; small prices are consistent"""
from rc import *
import random; from itertools import product as cart
random.seed(163); Gs = {n: graphs(n) for n in (2, 3, 4)}; f = 0; pairs = 0; res = {}
def const(ed, a): return len({a[u]+a[v] for u, v in ed}) == 1
for n in Gs:
    for m in Gs:
        if n > m or n*m > 12: continue
        for g in Gs[n]:
            for h in Gs[m]:
                N = n*m; ed = product(n, g, m, h); ty, M, a = classify(N, ed); pairs += 1; res[ty] = res.get(ty, 0)+1
                for _ in range(20):
                    p = [random.randint(0, 4) for _ in range(N)]; p[0] += 1; assert Bform(n, g, m, h, p) == kruskal(N, ed, p); f += 1
                if ty != 'RP':
                    D = lcm(*[t.denominator for t in a]); q = [int(t*D) for t in a]; s = 2*sum(q)-Bform(n, g, m, h, q)
                    assert s <= 0 and (ty == 'no' or s == 0)
                if N <= 9:
                    v = [(2*sum(p)-kruskal(N, ed, p), const(ed, p)) for p in cart((0, 1), repeat=N) if any(p)]
                    lo = min(s for s, _ in v)
                    if ty == 'RP': assert lo > 0
                    if ty == 'SRN': assert lo == 0 and all(c for s, c in v if s == 0)
print('pairs', pairs, res, 'formula comparisons', f)
P3 = [(0, 1), (1, 2)]; star = [(0, 1), (0, 2), (0, 3)]; K3 = [(0, 1), (0, 2), (1, 2)]
print('P3xP3', classify(9, product(3, P3, 3, P3))[:2]); print('K13xP3', classify(12, product(4, star, 3, P3))[:2]); print('K13xK3', classify(12, product(4, star, 3, K3))[:2])
