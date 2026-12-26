"""Targeted random search.  Prefix fixed (only Eve moves): Eve chooses one of three paths to x.
k=3, mode 'single': the paths visit a1, a2, a3 respectively (types {1},{2},{3}).
k=4, mode 'g3': the paths of G3 (arXiv:2611.38855v1, Example 3.1) on colors 1-4: {1,3},{2,3},{2,4}.
After x: a random acyclic part on the remaining vertex of each color and some uncolored vertices,
with random owners; then a hill climb on that part.  usage: targeted.py mode seconds seed"""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import random, time, json
from memsat import adam_wins, wins_with, eve_region
mode, secs, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]); rng = random.Random(seed)
if mode == 'single':
    k = 3; pre_own = [0, 0, 0, 0]; pre_col = [0, 1, 2, 4]; pre_succ = [[1, 2, 3], ['x'], ['x'], ['x']]
else:
    k = 4  # s a1 a2 a3 a4 ; s->a1,a2 ; a1->a3 ; a2->a3,a4 ; a3->x ; a4->x
    pre_own = [0] * 5; pre_col = [0, 1, 2, 4, 8]; pre_succ = [[1, 2], [3], [3, 4], ['x'], ['x']]
P = len(pre_own)
def build(post):
    # post: list of (own, col, succ) for vertices x = P, P+1, ..., last is the sink
    own = pre_own + [p[0] for p in post]; col = pre_col + [p[1] for p in post]
    succ = [[P if t == 'x' else t for t in l] for l in pre_succ] + [p[2] for p in post]
    return {'n': len(own), 'k': k, 's': 0, 'own': own, 'col': col, 'succ': succ}
def rand_post():
    m = rng.randint(k + 2, k + 8)  # vertices of the post part, the last one is the sink
    cols = [1 << c for c in range(k)] + [0] * (m - 1 - k)
    rest = cols[:]; rng.shuffle(rest)
    post = []
    for i in range(m - 1):
        c = 0 if i == 0 else rest.pop() if rest else 0
        post.append([1 if rng.random() < 0.4 else 0, c, None])
    # x itself uncolored; make sure every color is placed
    placed = sum(p[1] for p in post)
    for c in range(k):
        if not placed >> c & 1:
            free = [i for i in range(1, m - 1) if post[i][1] == 0]
            if not free: return None
            post[rng.choice(free)][1] = 1 << c
    for i in range(m - 1):
        p = rng.choice((0.3, 0.5)); s = [P + j for j in range(i + 1, m) if rng.random() < p] or [P + rng.randrange(i + 1, m)]
        post[i][2] = s
    post.append([0, 0, [P + m - 1]])
    return post
def mutate(post):
    post = [[p[0], p[1], p[2][:]] for p in post]; m = len(post); t = rng.random()
    if t < 0.6:
        i = rng.randrange(m - 1); j = P + rng.randrange(i + 1, m)
        if j in post[i][2]:
            if len(post[i][2]) > 1: post[i][2].remove(j)
        else: post[i][2].append(j)
    elif t < 0.8: post[rng.randrange(m - 1)][0] ^= 1
    else:
        i, j = rng.randrange(1, m - 1), rng.randrange(1, m - 1); post[i][1], post[j][1] = post[j][1], post[i][1]
    return post
def mem3(g):
    ev = eve_region(g)
    if not adam_wins(g, ev): return 0
    if wins_with(g, 1, ev): return 1
    if wins_with(g, 2, ev): return 2
    return 3
t0 = time.time(); stats = {0: 0, 1: 0, 2: 0, 3: 0}; cur = None; cs = 0; found = 0
while time.time() - t0 < secs:
    post = rand_post() if (cur is None or rng.random() < 0.003) else mutate(cur)
    if post is None: continue
    g = build(post); m = mem3(g); stats[m] += 1
    if m >= 1 and (cur is None or m >= cs or rng.random() < 0.03): cur, cs = post, m
    if m >= 3:
        found += 1; print('FOUND', json.dumps(g)); sys.stdout.flush()
        if found >= 3: break
print('targeted %s memory counts (0 = Eve wins) %s seconds %.0f' % (mode, stats, time.time() - t0))
