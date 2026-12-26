"""Search restricted to the "three-group collision" shape for k=3, acyclic: before x one vertex of each color
(a1,a2,a3), after x one of each (b1,b2,b3); x has exactly three predecessors y1,y2,y3 (distinct groups enter x from
different predecessors); Adam vertices allowed on both sides.  For each game: SAT test whether 2 states suffice
(memsat.wins_with), and the two-state construction of the proof (construct.run).  Hill climb towards games in
which, at x, the three predecessors carry visited sets of three different pair types.
usage: collide.py seconds seed"""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import random, time
from collections import Counter
from memsat import adam_wins, wins_with, eve_region
import construct
secs, seed = map(int, sys.argv[1:3]); rng = random.Random(seed)
def rand_game():
    p = rng.randint(7, 11); q = rng.randint(4, 8); x = p; n = p + 1 + q + 1
    own = [1 if rng.random() < rng.choice((.25, .4)) else 0 for _ in range(n)]; own[n-1] = 0
    col = [0]*n; ys = [p-3, p-2, p-1]
    for c, v in zip(range(3), rng.sample(range(1, p-3), 3)): col[v] = 1 << c
    for c, v in zip(range(3), rng.sample(range(x+1, n-1), 3)): col[v] = 1 << c
    succ = []
    for i in range(n-1):
        if i in ys: succ.append([x] + ([j for j in range(x+1, n-1) if rng.random() < .1])); continue
        if i < p-3:
            cand = list(range(i+1, p)); pr = rng.choice((.25, .4))
            s = [j for j in cand if rng.random() < pr] or [rng.choice(cand)]
        else:
            cand = list(range(i+1, n)); s = [j for j in cand if rng.random() < rng.choice((.3, .5))] or [rng.choice(cand)]
        succ.append(sorted(set(s)))
    succ.append([n-1])
    return dict(n=n, k=3, s=0, own=own, col=col, succ=succ, x=x, ys=ys)
def visited_at(g):
    """sets of colors on paths from s to each y (ignoring strategy)"""
    n = g['n']; R = [set() for _ in range(n)]; R[0].add(g['col'][0])
    for v in range(n-1):
        for S in R[v]:
            for w in g['succ'][v]:
                if w != v: R[w].add(S | g['col'][w])
    return R
def score(g):
    R = visited_at(g); pairs = {3, 5, 6}
    return sum(1 for y in g['ys'] if R[y] & pairs) + len(set().union(*[R[y] & pairs for y in g['ys']]))
def mutate(g):
    g = {**g, 'own': g['own'][:], 'col': g['col'][:], 'succ': [l[:] for l in g['succ']]}
    n, x, ys = g['n'], g['x'], g['ys']; i = rng.choice([v for v in range(n-1) if v not in ys])
    if rng.random() < .7:
        lim = x - 1 if i < x - 3 else n - 1
        if i + 1 > lim: return None
        j = rng.randrange(i+1, lim+1)
        if j in g['succ'][i]:
            if len(g['succ'][i]) > 1: g['succ'][i].remove(j)
        else: g['succ'][i] = sorted(g['succ'][i] + [j])
    else: g['own'][i] ^= 1
    return g
stat = Counter(); t0 = time.time(); cur = rand_game(); cs = -1
while time.time() - t0 < secs:
    g = mutate(cur) if rng.random() < .8 else rand_game()
    if g is None: continue
    stat['tested'] += 1
    eve = eve_region(g)
    if not adam_wins(g, eve): continue
    stat['adam'] += 1
    if not wins_with(g, 2, eve): print('MEM>=3', g, flush=True); stat['mem3'] += 1; continue
    try: construct.run(g['n'], g['own'], g['col'], g['succ'], Counter())
    except AssertionError as e: print('CONSTRUCT FAIL', e, g, flush=True); stat['cfail'] += 1
    m2 = not wins_with(g, 1, eve); stat['mem2'] += m2
    s = score(g)
    if s >= 6: stat['three pair types at the y'] += 1
    if s >= 6 and m2: stat['both'] += 1
    s += 10*m2
    if s >= cs or rng.random() < .05: cur, cs = g, s
print(dict(stat))
