"""Hill climbing from G3 of arXiv:2611.38855v1 with one color removed (k=4) or two removed (k=3).
usage: seeded.py k seconds seed.  Mutations keep the arena acyclic (edges go forward in a fixed topological order)."""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import random, time, json
from memsat import adam_wins, wins_with, eve_region
from controls import g3
k, secs, seed = map(int, sys.argv[1:4]); rng = random.Random(seed)
G = g3(); n = G['n']
# topological order of G3
order, seen = [], set()
def dfs(v):
    if v in seen: return
    seen.add(v)
    for x in G['succ'][v]:
        if x != v: dfs(x)
    order.append(v)
dfs(G['s']); order = order[::-1]; pos = {v: i for i, v in enumerate(order)}
def relabel(g):  # vertices in topological order
    inv = order
    return {'n': n, 'k': k, 's': 0, 'own': [g['own'][v] for v in inv], 'col': [g['col'][v] for v in inv],
            'succ': [sorted(pos[x] for x in g['succ'][v]) for v in inv]}
def seedgame():
    g = relabel(G); col = g['col'][:]
    drop = rng.sample(range(5), 5 - k); keep = [c for c in range(5) if c not in drop]
    newcol = []
    for c in col:
        if c == 0: newcol.append(0); continue
        c0 = c.bit_length() - 1
        if c0 in drop:
            newcol.append(1 << keep.index(rng.choice(keep)) if rng.random() < 0.3 else 0)
        else: newcol.append(1 << keep.index(c0))
    # enforce at most two vertices per color
    for c in range(k):
        vs = [v for v in range(n) if newcol[v] >> c & 1]
        for v in vs[2:]: newcol[v] = 0
    g['col'] = newcol; g['k'] = k; return g
def mutate(g):
    g = {'n': n, 'k': k, 's': 0, 'own': g['own'][:], 'col': g['col'][:], 'succ': [l[:] for l in g['succ']]}
    t = rng.random(); sink = [v for v in range(n) if g['succ'][v] == [v]]
    if t < 0.6:
        i = rng.randrange(n - 1)
        if g['succ'][i] == [i]: return None
        j = rng.randrange(i + 1, n)
        if j in g['succ'][i]:
            if len(g['succ'][i]) > 1: g['succ'][i].remove(j)
        else: g['succ'][i].append(j)
    elif t < 0.75: g['own'][rng.randrange(n)] ^= 1
    else:
        v = rng.randrange(n); c = rng.randrange(k)
        if g['col'][v]: g['col'][v] = 0
        elif sum(1 for u in range(n) if g['col'][u] >> c & 1) < 2: g['col'][v] = 1 << c
        else: return None
        if any(not any(g['col'][u] >> c & 1 for u in range(n)) for c in range(k)): return None
    return g
def mem3(g):
    ev = eve_region(g)
    if not adam_wins(g, ev): return 0
    if wins_with(g, 1, ev): return 1
    if wins_with(g, 2, ev): return 2
    return 3
t0 = time.time(); stats = {0: 0, 1: 0, 2: 0, 3: 0}; cur = None; cs = 0; found = 0
while time.time() - t0 < secs:
    if cur is None or rng.random() < 0.003:
        g = seedgame()
    else:
        g = mutate(cur)
        if g is None: continue
    m = mem3(g); stats[m] += 1
    if m >= 1 and (cur is None or m >= cs or rng.random() < 0.03): cur, cs = g, m
    if m >= 3:
        found += 1; print('FOUND', json.dumps(g)); sys.stdout.flush()
        if found >= 3: break
print('seeded k=%d memory counts (0 = Eve wins) %s seconds %.0f' % (k, stats, time.time() - t0))
