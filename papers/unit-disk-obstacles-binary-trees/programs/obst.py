"""Construction of ANS-880 Section 3 and an exact integer checker.
A tree is a nested tuple: () is a leaf... node = (children list) where children are nodes (0,1,2 of them), unordered.
Points are (x, t) with t increasing downwards."""
import random

def size(T): return 1 + sum(size(c) for c in T)

def build(T, variant=None):
    """returns verts {id:(x,t)}, edges [(p,c)], disks [(x,t)], info"""
    variant = variant or {}
    nodes = []          # id -> dict(left, right)
    def mk(T):
        kids = [mk(c) for c in T]
        i = len(nodes)
        sz = 1 + sum(nodes[k]['sz'] for k in kids)
        l = r = None
        if len(kids) == 1: r = kids[0]
        elif len(kids) == 2:
            a, b = kids
            if nodes[a]['sz'] > nodes[b]['sz']: a, b = b, a
            l, r = a, b
        nodes.append(dict(l=l, r=r, sz=sz, xrel={}, L=0, R=0, a=1, b=1, dl=None, dr=None))
        return i
    root = mk(T)
    # bottom-up (ids are in postorder)
    for i, v in enumerate(nodes):
        for side, key, dkey in ((-1, 'l', 'dl'), (1, 'r', 'dr')):
            w = v[key]
            if w is None: continue
            W = nodes[w]
            I = W['L'] if side == 1 else W['R']
            h = W['a'] if side == 1 else W['b']
            D = 2 * I + 1000 + 20 * h
            e = W['dr'] if side == 1 else W['dl']
            factor = variant.get('factor', 3)
            d = factor * D if (e is not None and 3 * D <= 4 * e and 10 * e <= 23 * D) else D
            v[dkey] = d
        L = R = 0
        if v['l'] is not None:
            W = nodes[v['l']]; L = max(L, v['dl'] + W['L']); v['a'] = 1 + W['a']
        if v['r'] is not None:
            W = nodes[v['r']]; R = max(R, v['dr'] + W['R']); v['b'] = 1 + W['b']
        v['L'], v['R'] = L, R
    pos = {root: (0, 0)}
    for i in range(len(nodes) - 1, -1, -1):   # reverse postorder = parents first
        x, t = pos[i]; v = nodes[i]
        if v['l'] is not None: pos[v['l']] = (x - v['dl'], t + 2)
        if v['r'] is not None: pos[v['r']] = (x + v['dr'], t + 2)
    edges = []; disks = []
    for i, v in enumerate(nodes):
        x, t = pos[i]
        for side, key, dkey in ((-1, 'l', 'dl'), (1, 'r', 'dr')):
            w = v[key]
            if w is None: continue
            edges.append((i, w)); d = v[dkey]; W = nodes[w]
            h = W['a'] if side == 1 else W['b']
            row = [3]; nxt = 7
            while 100 * nxt <= 48 * d: row.append(nxt); nxt *= 2
            if 100 * row[-1] < 45 * d: row.append((48 * d) // 100)
            if not variant.get('no_row'):
                disks += [(x + side * p, t + 2) for p in row]
            if not variant.get('no_beyond'):
                disks.append((x + side * (d + 8), t + 1))
            if not variant.get('no_contour'):
                disks += [(x + side * (j + 3), t + 2 * j) for j in range(2, h + 1)]
    return pos, edges, disks, nodes

def seg_hits(P, Q, C):
    """does the closed unit disk at C meet segment PQ (integers, exact; tangency counts)"""
    dx, dy = Q[0] - P[0], Q[1] - P[1]
    ex, ey = C[0] - P[0], C[1] - P[1]
    dot = ex * dx + ey * dy; n2 = dx * dx + dy * dy
    if dot <= 0: return ex * ex + ey * ey <= 1
    if dot >= n2: return (C[0] - Q[0]) ** 2 + (C[1] - Q[1]) ** 2 <= 1
    cr = ex * dy - ey * dx
    return cr * cr <= n2

def orient(a, b, c):
    v = (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0]); return (v > 0) - (v < 0)
def on_seg(a, b, p):
    return orient(a, b, p) == 0 and min(a[0], b[0]) <= p[0] <= max(a[0], b[0]) and min(a[1], b[1]) <= p[1] <= max(a[1], b[1])
def segs_meet(a, b, c, d):
    o1, o2, o3, o4 = orient(a,b,c), orient(a,b,d), orient(c,d,a), orient(c,d,b)
    if o1*o2 < 0 and o3*o4 < 0: return True
    return on_seg(a,b,c) or on_seg(a,b,d) or on_seg(c,d,a) or on_seg(c,d,b)

import bisect
def check(T, variant=None, full_planarity=True):
    pos, edges, disks, nodes = build(T, variant)
    n = len(nodes); err = dict(disks_touch=0, vertex_in_disk=0, edge_blocked=0, nonedge_visible=0,
                               not_upward=0, crossing=0, vertex_on_edge=0, dup_vertex=0)
    ds = sorted(disks); xs = [c[0] for c in ds]
    for i, c in enumerate(ds):
        j = i + 1
        while j < len(ds) and ds[j][0] - c[0] <= 2:
            if (ds[j][0]-c[0])**2 + (ds[j][1]-c[1])**2 <= 4: err['disks_touch'] += 1
            j += 1
    V = [pos[i] for i in range(n)]
    if len(set(V)) != n: err['dup_vertex'] += 1
    for p in V:
        for c in ds[bisect.bisect_left(xs, p[0]-1):bisect.bisect_right(xs, p[0]+1)]:
            if (c[0]-p[0])**2 + (c[1]-p[1])**2 <= 1: err['vertex_in_disk'] += 1
    E = set()
    for p, c in edges:
        E.add((min(p,c), max(p,c)))
        if not pos[c][1] > pos[p][1]: err['not_upward'] += 1
    for i in range(n):
        for j in range(i+1, n):
            P, Q = V[i], V[j]
            lo, hi = min(P[0],Q[0]), max(P[0],Q[0])
            y0, y1 = min(P[1],Q[1]), max(P[1],Q[1])
            blocked = False
            for k in range(bisect.bisect_left(xs, lo-1), bisect.bisect_right(xs, hi+1)):
                c = ds[k]
                if y0-1 <= c[1] <= y1+1 and seg_hits(P, Q, c): blocked = True; break
            if (i,j) in E:
                if blocked: err['edge_blocked'] += 1
            elif not blocked: err['nonedge_visible'] += 1
    if full_planarity:
        el = [(V[p], V[c], p, c) for p, c in edges]
        for a in range(len(el)):
            for b in range(a+1, len(el)):
                P,Q,p,q = el[a]; R,S,r,s = el[b]
                shared = {p,q} & {r,s}
                if shared:
                    z = pos[next(iter(shared))]
                    o1 = Q if P == z else P; o2 = S if R == z else R
                    if on_seg(z, o1, o2) or on_seg(z, o2, o1): err['crossing'] += 1
                elif segs_meet(P,Q,R,S): err['crossing'] += 1
            for i in range(n):
                P,Q,p,q = el[a]
                if i not in (p,q) and on_seg(P,Q,V[i]): err['vertex_on_edge'] += 1
    W = max(x for x,_ in V) - min(x for x,_ in V)
    return err, dict(n=n, disks=len(ds), width=W)

# ---- tree generators (unordered binary trees as nested tuples)
def all_trees(n, _memo={}):
    """rooted trees with at most two children, smaller child first; both orders when sizes tie"""
    if n in _memo: return _memo[n]
    res = []
    if n == 1: res = [()]
    else:
        res += [(c,) for c in all_trees(n-1)]
        for k in range(1, (n-1)//2 + 1):
            A, B = all_trees(k), all_trees(n-1-k)
            for i, a in enumerate(A):
                for j, b in enumerate(B):
                    res.append((a, b))
    _memo[n] = res
    return res

def path(n):
    T = ()
    for _ in range(n-1): T = (T,)
    return T
def complete(h): return () if h == 0 else (complete(h-1), complete(h-1))
def random_tree(n, mode):
    if n <= 1: return ()
    m = n - 1
    if mode == 'uniform': k = random.randint(0, m//2)
    elif mode == 'balanced': k = m//2
    elif mode == 'skinny': k = random.choice([0,0,0,1,1,2])
    else: k = random.choice([0, 1, random.randint(0, m//2), m//2])
    k = min(k, m//2)
    if k == 0: return (random_tree(m, mode),)
    return (random_tree(k, mode), random_tree(m-k, mode))
