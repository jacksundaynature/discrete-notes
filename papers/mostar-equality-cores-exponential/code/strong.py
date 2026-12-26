"""Checks of the remark in Section 3 (maximum-cycle choice of preferred child)."""
import random
from math import log2
from mostar import analyse, beta, stats

def walk(root, c, fewest=False):
    """Every edge as (b of its block, cycle-bearing choices against it)."""
    edges = []
    def pick(sz):
        if not sz:
            return None
        if fewest:
            return min(range(len(sz)), key=lambda i: (sz[i][1], sz[i][0]))
        return max(range(len(sz)), key=lambda i: (sz[i][1], sz[i][0]))
    def visit(items, h):
        sz = [stats([it]) for it in items]
        pref = pick(sz) if len(items) == 2 else None
        for j, it in enumerate(items):
            e, b = sz[j]
            hh = h + (len(items) == 2 and j != pref and b > 0)
            if it[0] == 'b':
                edges.append((b, hh))
                visit(it[1], hh)
            else:
                _, k, kids = it
                edges.extend([(b, hh)] * (2 * k))
                ks = sorted(kids)
                s = [stats([('b', kids[i])]) for i in ks]
                p = pick(s)
                for t, i in enumerate(ks):
                    a, bb = s[t]
                    g = hh + (t != p and bb > 0)
                    edges.append((bb, g))
                    visit(kids[i], g)
    visit(root, 0)
    return edges

def grow(c):
    """Random zero-slope core with exactly c cycles, grown slot by slot."""
    root, free, pos, cycles = [], [], [], []
    def new_cycle(v):
        cy = ('c', random.choice((2, 2, 3, 4)), {})
        v.append(cy)
        cycles.append(cy)
        pos.extend((cy, i) for i in range(1, 2 * cy[1]) if i != cy[1])
    new_cycle(root)
    stick = random.random()
    while len(cycles) < c:
        r = random.random()
        if pos and r < 0.4:
            cy, i = pos.pop(random.randrange(len(pos)) if random.random() > stick else -1)
            if i not in cy[2]:
                cy[2][i] = []
                free.append(cy[2][i])
        elif free:
            j = random.randrange(len(free)) if random.random() > stick else len(free) - 1
            v = free[j]
            if not v and random.random() < 0.6:
                free.pop(j)
                new_cycle(v)
            else:
                w = []
                v.append(('b', w))
                free.append(w)
                if len(v) == 2:
                    free.pop(j)
    _, k, kids = random.choice(cycles)
    kids[k] = []
    tail = kids[k]
    for _ in range(random.randint(0, 200)):
        w = []
        tail.append(('b', w))
        tail = w
    return root

random.seed(5)
count = fails = halving = control = maxm = maxc = 0
while count < 3000:
    root = grow(random.randint(32, 80))
    G = analyse(root)
    c, m = G['c'], G['m']
    assert G['slope'] == 0 and G['special'] == 1
    count += 1
    maxm = max(maxm, m); maxc = max(maxc, c)
    ed = walk(root, c)
    assert len(ed) == m
    z = sum(1 for b, h in ed if b == 0)
    rhs = c * (c - 1) / 2 - c * c / 4 + (c - 3 - 2 * log2(c) - log2(m) / 2) * z
    fails += min(beta(G, 0), beta(G, 1)) / 2 < rhs - 1e-9
    halving += any(b > 0 and 2 ** h * b > c for b, h in ed)
    control += any(b > 0 and 2 ** h * b > c for b, h in walk(root, c, fewest=True))
print('remark: %d random cores (32 <= c <= %d, m <= %d): inequality failures %d, halving failures %d'
      % (count, maxc, maxm, fails, halving))
print('control: preferred child = fewest cycles breaks the halving on %d cores' % control)
