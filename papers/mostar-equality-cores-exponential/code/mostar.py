"""Rooted cacti of maximum degree 3 with even cycles: Mostar comparison from the
definition, the intercept formula of arXiv:2610.00829 (Theorem 3.6), and every
inequality used in the proof of the lower bound."""
import random, sys
from collections import deque
from math import log2

# A vertex is a list of "items": ('b', child_vertex) or ('c', k, {i: child_vertex})
# (cycle of length 2k entered here; child i hangs by a bridge at position i).

def bfs(adj, s):
    d = [-1] * len(adj); d[s] = 0; q = deque([s])
    while q:
        x = q.popleft()
        for y in adj[x]:
            if d[y] < 0:
                d[y] = d[x] + 1; q.append(y)
    return d

def mostar(adj):
    dist = [bfs(adj, v) for v in range(len(adj))]
    tot = 0
    for u in range(len(adj)):
        for v in adj[u]:
            if u < v:
                a, b = dist[u], dist[v]
                tot += abs(sum((x < y) - (y < x) for x, y in zip(a, b)))
    return tot

def graph(root, t):
    edges = []; n = [1]
    def new():
        n[0] += 1; return n[0] - 1
    def build(v, items):
        for it in items:
            if it[0] == 'b':
                w = new(); edges.append((v, w)); build(w, it[1])
            else:
                _, k, kids = it
                vs = [v] + [new() for _ in range(2 * k - 1)]
                for i in range(2 * k):
                    edges.append((vs[i], vs[(i + 1) % (2 * k)]))
                for i, sub in kids.items():
                    w = new(); edges.append((vs[i], w)); build(w, sub)
    build(0, root)
    m, nv = len(edges), n[0]
    p = 0
    for _ in range(t):
        w = new(); edges.append((p, w)); p = w
    adj = [[] for _ in range(n[0])]
    for x, y in edges:
        adj[x].append(y); adj[y].append(x)
    return adj, edges, m, nv

def difference(root, t):
    adj, edges, _, _ = graph(root, t)
    inc = [[] for _ in adj]
    for j, (x, y) in enumerate(edges):
        inc[x].append(j); inc[y].append(j)
    ladj = [set() for _ in edges]
    for es in inc:
        for a in es:
            ladj[a].update(es); ladj[a].discard(a)
    return mostar([list(s) for s in ladj]) - mostar(adj)

def stats(items):
    """(edges, cycles) of the blocks in items and beyond."""
    e = c = 0
    for it in items:
        if it[0] == 'b':
            a, b = stats(it[1]); e += 1 + a; c += b
        else:
            e += 2 * it[1]; c += 1
            for sub in it[2].values():
                a, b = stats(sub); e += 1 + a; c += b
    return e, c

def analyse(root, prefer='paper'):
    m, c = stats(root)
    n = m - c + 1
    G = dict(Pi=0, D=0, kappa=0, maxR=0, maxR_ord=0, U=0, L=0, special=0,
             absR=0, mu=0, Estar=0, F=0, k=0, kstar=0, slope=2 * c - 1)
    def split(sizes):
        """sizes: list of (edges, cycles) of child branches -> preferred index."""
        if not sizes:
            return None
        if prefer == 'smallest':
            return min(range(len(sizes)), key=lambda i: sizes[i][0])
        for i, (_, cy) in enumerate(sizes):
            if cy > c / 2:
                return i
        return max(range(len(sizes)), key=lambda i: sizes[i][0])
    def visit(items, depth):
        bridges = [it for it in items if it[0] == 'b']
        if len(items) == 2:
            assert len(bridges) == 2
            sz = []
            for it in items:
                e, cy = stats([it]); sz.append((e, cy))
            G['Pi'] += min(sz[0][0], sz[1][0])
            G['U'] += sum(s[0] for i, s in enumerate(sz) if i != split(sz))
        for it in items:
            if it[0] == 'b':
                e, cy = stats([it])
                if cy <= c / 2: G['L'] += 1
                visit(it[1], depth + 1)
            else:
                _, k, kids = it
                e, cy = stats([it])
                if cy <= c / 2: G['L'] += 2 * k
                G['D'] += depth
                G['k'] += k
                E = {}; sz = []
                for i, sub in sorted(kids.items()):
                    a, b = stats([('b', sub)]); E[i] = a; sz.append((a, b))
                R = sum(E.get(i, 0) for i in range(1, k))
                R2 = sum(E.get(i, 0) for i in range(k + 1, 2 * k))
                G['maxR'] += max(R, R2)
                # successors off the cycle: one bridge at i != 0
                G['kappa'] += sum(E.get((i + k) % (2 * k), 0) for i in kids if i != k)
                G['Pi'] += k + E.get(k, 0) + min(R, R2)
                for i in kids:
                    if i != k:
                        if i < k:   # next cycle edge goes i -> i+1
                            mass = k + sum(E.get((i + j) % (2 * k), 0) for j in range(1, k + 1))
                        else:
                            mass = k + sum(E.get((i - j) % (2 * k), 0) for j in range(1, k + 1))
                        G['Pi'] += min(mass, E[i])
                pref = split(sz)
                G['U'] += sum(s[0] for j, s in enumerate(sz) if j != pref)
                G['slope'] -= 2
                if k in kids:           # antipode of degree 3
                    G['slope'] += 1
                    G['special'] += 1
                    G['kstar'] = k
                    G['mu'] = E[k]
                    G['F'] = sum(E.values())
                    G['absR'] = abs(R - R2)
                    G['Estar'] = m + 1 - 2 * k - R - R2 - E[k]
                else:
                    G['maxR_ord'] += max(R, R2)
                for i, sub in sorted(kids.items()):
                    # path from the entry to position i, then the bridge
                    d = depth + 2 * min(i, 2 * k - i)
                    a, b = stats([('b', sub)])
                    if b <= c / 2: G['L'] += 1
                    visit(sub, d + 1)
    visit(root, 0)
    G.update(m=m, c=c, n=n)
    return G

def beta(G, eps):
    c, n, m = G['c'], G['n'], G['m']
    theta = (((eps + n - 1) % 2) - ((eps + m - 1) % 2)) / 2
    return (2 * (c - 1) * n + m + (3 * c * c - 8 * c + 3) / 2 + theta - 2 * G['Pi']
            + G['kappa'] + 2 * G['maxR'] - 2 * G['D'] + G['mu'] + G['Estar'])

def check_inequalities(root):
    G = analyse(root)
    m, c, k = G['m'], G['c'], G['kstar']
    P = G['Pi'] + k - G['maxR_ord']
    res = {}
    res['reduce'] = min(beta(G, 0), beta(G, 1)) / 2 >= m * c - c * c / 4 - G['D'] - P
    res['P'] = P <= (G['k'] - k) + 2 * k + G['F'] + 2 * G['U']
    res['U'] = G['U'] <= (1 + log2(m)) * G['L']
    res['main'] = c < 3 or min(beta(G, 0), beta(G, 1)) / 2 >= ((7 * c - 16) / 16 - 2 * (1 + log2(m))) * G['L'] - 1e-9
    return res, G

def random_vertex(budget, cyc, top, ks, p_leaf):
    """budget = [remaining vertices of the recursion], cyc = [remaining cycles]."""
    if budget[0] <= 0:
        return []
    r = random.random()
    if cyc[0] > 0 and r < 0.45:
        cyc[0] -= 1
        k = random.choice(ks)
        kids = {}
        for i in range(1, 2 * k):
            if i != k and random.random() < p_leaf:
                budget[0] -= 1
                kids[i] = random_vertex(budget, cyc, False, ks, p_leaf)
        return [('c', k, kids)]
    num = 2 if top else random.choice([0, 1, 2, 2])
    out = []
    for _ in range(num):
        budget[0] -= 1
        out.append(('b', random_vertex(budget, cyc, False, ks, p_leaf)))
    return out

def cycles_in(items, acc):
    for it in items:
        if it[0] == 'b':
            cycles_in(it[1], acc)
        else:
            acc.append(it)
            for sub in it[2].values():
                cycles_in(sub, acc)
    return acc

def random_core(maxc, size, ks=(2, 2, 3, 4)):
    while True:
        budget = [size]
        root = random_vertex(budget, [random.randint(1, maxc)], True, ks, random.random())
        cy = cycles_in(root, [])
        if not cy:
            continue
        _, k, kids = random.choice(cy)
        kids[k] = random_vertex([random.randint(0, size)], [0], False, ks, 0.5)
        return root
