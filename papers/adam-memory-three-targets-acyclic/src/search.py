"""Random walk over acyclic generalized reachability games with k colors of size <= 2, looking for a game
in which Adam wins but needs >= 3 memory states.  usage: search.py k seconds seed nmin nmax"""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sys, random, time, json
from memsat import adam_wins, wins_with, eve_region
k, secs, seed, nmin, nmax = map(int, sys.argv[1:6])
rng = random.Random(seed)
def rand_game(n):
    own = [1 if rng.random() < 0.35 else 0 for _ in range(n)] + [0]
    col = [0] * (n + 1)
    free = list(range(n)); rng.shuffle(free)
    for c in range(k):
        for _ in range(rng.choice((1, 2, 2))):
            if free: col[free.pop()] |= 1 << c
    succ = []
    for i in range(n):
        p = rng.choice((0.25, 0.4, 0.6))
        s = [j for j in range(i + 1, n + 1) if rng.random() < p] or [rng.randrange(i + 1, n + 1)]
        succ.append(s)
    succ.append([n])
    return {'n': n + 1, 'k': k, 's': 0, 'own': own, 'col': col, 'succ': succ}
def mutate(g):
    g = {'n': g['n'], 'k': k, 's': 0, 'own': g['own'][:], 'col': g['col'][:], 'succ': [l[:] for l in g['succ']]}
    n = g['n'] - 1; t = rng.random()
    if t < 0.55:
        i = rng.randrange(n); j = rng.randrange(i + 1, n + 1)
        if j in g['succ'][i]:
            if len(g['succ'][i]) > 1: g['succ'][i].remove(j)
        else: g['succ'][i].append(j)
    elif t < 0.75:
        i = rng.randrange(n); g['own'][i] ^= 1
    else:
        c = rng.randrange(k); vs = [v for v in range(n) if g['col'][v] >> c & 1]
        others = [v for v in range(n) if g['col'][v] == 0]
        if vs and others:
            if rng.random() < 0.5 or len(vs) == 2: g['col'][rng.choice(vs)] &= ~(1 << c)
            if len([v for v in range(n) if g['col'][v] >> c & 1]) < 2: g['col'][rng.choice(others)] |= 1 << c
            if not any(g['col'][v] >> c & 1 for v in range(n)): return None
    return g
def mem3(g):
    ev = eve_region(g)
    if not adam_wins(g, ev): return 0
    if wins_with(g, 1, ev): return 1
    if wins_with(g, 2, ev): return 2
    return 3
t0 = time.time(); tried = 0; stats = {0: 0, 1: 0, 2: 0, 3: 0}; found = 0
cur, cs = None, -1
while time.time() - t0 < secs:
    if cur is None or rng.random() < 0.002:
        g = rand_game(rng.randint(nmin, nmax))
    else:
        g = mutate(cur)
        if g is None: continue
    m = mem3(g); tried += 1; stats[m] += 1
    if m >= 1 and (m >= cs or rng.random() < 0.05): cur, cs = g, m
    if m == 0 and cur is None: continue
    if m >= 3:
        found += 1; print('FOUND', json.dumps(g)); sys.stdout.flush()
        if found >= 3: break
print('k=%d games=%d memory counts (0 = Eve wins) %s seconds %.0f' % (k, tried, stats, time.time() - t0))
