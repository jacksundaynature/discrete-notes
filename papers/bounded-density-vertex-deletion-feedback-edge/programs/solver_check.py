"""Compare the exact solver of verify1022.py with exhaustive search (xp.brute) on random forests
and unicyclic graphs.  Usage: python3 solver_check.py SEED COUNT"""
import sys, random
sys.path.insert(0, __import__('os').path.dirname(__file__))
import verify1022 as V
from xp import brute
rng = random.Random(int(sys.argv[1])); bad = 0; cnt = 0; cyc = 0
for _ in range(int(sys.argv[2])):
    n = rng.randint(1, 13); E = set()
    for v in range(1, n): E.add((rng.randrange(v), v))
    # optionally add one extra edge per component (here: the whole tree) -> unicyclic
    if n >= 3 and rng.random() < 0.7:
        u, v = rng.sample(range(n), 2)
        if (min(u, v), max(u, v)) not in E: E.add((min(u, v), max(u, v))); cyc += 1
    adj = [[] for _ in range(n)]
    for u, v in E: adj[u].append(v); adj[v].append(u)
    c = rng.randint(1, 6)
    a = V.solve(adj, c); bb = brute(n, adj, c); cnt += 1
    if a != bb: bad += 1; print('BAD', n, sorted(E), c, a, bb)
print('graphs', cnt, 'with a cycle', cyc, 'mismatches', bad)
