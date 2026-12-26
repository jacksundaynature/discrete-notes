"""Search restricted to the split shape for k=3: before a vertex x there is exactly one vertex of each color
(a1, a2, a3), after x exactly one of each color (b1, b2, b3).  Vertices 0..p-1 are before x (0 = s), p = x,
p+1..n-2 after x, n-1 the sink.  Edges go forward; with bypass=1 some edges may jump from before x to after x
(then a vertex before x need not be an ancestor of x, and the split holds only for the vertices on paths through x).
Owners random on both sides; hill climb on memory.  usage: split.py seconds seed bypass"""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import random, time, json
from memsat import adam_wins, wins_with, eve_region
secs, seed, bypass = map(int, sys.argv[1:4]); rng = random.Random(seed); k = 3
def rand_game():
    p = rng.randint(4, 8); q = rng.randint(4, 8); n = p + 1 + q + 1; x = p
    own = [1 if rng.random() < 0.3 else 0 for _ in range(n)]; own[n - 1] = 0
    col = [0] * n
    for c, v in zip(range(3), rng.sample(range(1, p), 3)): col[v] = 1 << c
    for c, v in zip(range(3), rng.sample(range(x + 1, n - 1), 3)): col[v] = 1 << c
    succ = []
    for i in range(n - 1):
        lim = x if i < x and not bypass else n - 1
        cand = list(range(i + 1, lim + 1))
        pr = rng.choice((0.3, 0.5))
        s = [j for j in cand if rng.random() < pr and (j <= x or i >= x or rng.random() < 0.25)] or [rng.choice(cand)]
        succ.append(s)
    succ.append([n - 1])
    return {'n': n, 'k': k, 's': 0, 'own': own, 'col': col, 'succ': succ, 'x': x}
def ok(g):
    # every vertex reachable from s; x reachable
    R = {0}; st = [0]
    while st:
        v = st.pop()
        for w in g['succ'][v]:
            if w not in R: R.add(w); st.append(w)
    return g['x'] in R
def mutate(g):
    g = dict(g); g['own'] = g['own'][:]; g['col'] = g['col'][:]; g['succ'] = [l[:] for l in g['succ']]
    n, x = g['n'], g['x']; t = rng.random()
    if t < 0.6:
        i = rng.randrange(n - 1); lim = x if i < x and not bypass else n - 1
        if i + 1 > lim: return None
        j = rng.randrange(i + 1, lim + 1)
        if j in g['succ'][i]:
            if len(g['succ'][i]) > 1: g['succ'][i].remove(j)
        else: g['succ'][i].append(j)
    elif t < 0.8: g['own'][rng.randrange(n - 1)] ^= 1
    else:  # move a color inside its side
        side = rng.random() < 0.5
        vs = range(1, x) if side else range(x + 1, n - 1)
        i, j = rng.sample(list(vs), 2); g['col'][i], g['col'][j] = g['col'][j], g['col'][i]
    return g
def mem3(g):
    ev = eve_region(g)
    if not adam_wins(g, ev): return 0
    if wins_with(g, 1, ev): return 1
    if wins_with(g, 2, ev): return 2
    return 3
t0 = time.time(); stats = {0: 0, 1: 0, 2: 0, 3: 0}; cur = None; cs = 0; found = 0
while time.time() - t0 < secs:
    g = rand_game() if (cur is None or rng.random() < 0.003) else mutate(cur)
    if g is None or not ok(g): continue
    m = mem3(g); stats[m] += 1
    if m >= 1 and (cur is None or m >= cs or rng.random() < 0.03): cur, cs = g, m
    if m >= 3:
        found += 1; print('FOUND', json.dumps(g)); sys.stdout.flush()
        if found >= 3: break
print('split bypass=%d memory counts (0 = Eve wins) %s seconds %.0f' % (bypass, stats, time.time() - t0))
