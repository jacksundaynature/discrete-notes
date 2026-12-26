# Planar grid graph H (max degree 3) -> column (slicing) partition with target set W.
# Claim: minimum number of vertex guards covering W = vc(H) + sum over edges (L_e-1)/2.
import random
from collections import defaultdict

H0 = 12          # cell height; cell width is 6 columns, centre column = 2
F = lambda a, b: (a, b)

def std(j):      # horizontal wire piece in local column j
    return (6, 8) if j % 2 else (5, 7)

def template(dirs, parity, bad=False):
    """local column -> list of target intervals (relative to the cell)."""
    c = defaultdict(list)
    d = ''.join(sorted(dirs, key='LRUD'.index))
    def left():  c[0].append(std(0)); c[1].append(std(1))
    def right(first=None):
        c[3].append(first or std(3)); c[4].append(std(4)); c[5].append(std(5))
    if d == 'LR':
        if parity:
            left(); c[2] += [(3, 5.5), (5.5, 7)]; right((4, 5.3))
        else:
            left(); c[2].append(std(2)); right()
    elif d == 'UD':
        c[2] += [(0, 4), (4, 8), (8, 12)] if parity else [(0, 6), (6, 12)]
    elif d == 'L':  left(); c[2].append(std(2))
    elif d == 'R':  c[2].append(std(2)); right()
    elif d == 'U':  c[2].append((5, 12))
    elif d == 'D':  c[2].append((0, 7))
    elif d == 'LU': left(); c[2].append((5, 12))
    elif d == 'LD': left(); c[2].append((0, 7))
    elif d == 'RU': c[2].append((5, 12)); right()
    elif d == 'RD': c[2].append((0, 7)); right()
    elif d == 'LRU':
        left(); c[2] += [(5, 7), (7, 12)]; right((6, 8) if bad else (4, 6))
    elif d == 'LRD':
        left(); c[2] += [(0, 7), (7, 9)]
        c[3].append((7.5, 10)); c[4].append((5, 8)); c[5].append(std(5))
    elif d == 'LUD': left(); c[2] += [(0, 7), (7, 12)]
    elif d == 'RUD': c[2] += [(0, 7), (7, 12)]; right()
    else: raise ValueError(d)
    return c

def random_H(rng, w, h, p):
    """random subgraph of the w x h grid, max degree 3, no isolated vertex."""
    E = [((x, y), (x+1, y)) for x in range(w-1) for y in range(h)] + \
        [((x, y), (x, y+1)) for x in range(w) for y in range(h-1)]
    rng.shuffle(E)
    deg = defaultdict(int); out = []
    for a, b in E:
        if deg[a] < 3 and deg[b] < 3 and rng.random() < p:
            deg[a] += 1; deg[b] += 1; out.append((a, b))
    while True:
        d = defaultdict(int)
        for a, b in out: d[a] += 1; d[b] += 1
        k = [e for e in out if d[e[0]] > 1 and d[e[1]] > 1]
        if len(k) == len(out): return out
        out = k

def cells(H, parity_on):
    """scale H by 2; return {cell: (dirs, use_parity)}."""
    dirs = defaultdict(set); mid = []
    for a, b in H:
        A = (2*a[0], 2*a[1]); B = (2*b[0], 2*b[1]); M = (a[0]+b[0], a[1]+b[1])
        for P, Q in ((A, M), (M, B)):
            if Q[0] > P[0]: dirs[P].add('R'); dirs[Q].add('L')
            else:           dirs[P].add('U'); dirs[Q].add('D')
        mid.append(M)
    return dirs, mid

def columns(H, parity_cells, bad=False):
    """return (ncol, {column: [(lo,hi,is_target)]}, height)."""
    dirs, mid = cells(H, None)
    T = defaultdict(list)
    for (X, Y), d in dirs.items():
        for j, L in template(d, (X, Y) in parity_cells, bad).items():
            for lo, hi in L:
                T[6*X+j].append([Y*H0+lo, Y*H0+hi])
    ncol = 6*(max(x for x, y in dirs)+1) + 1
    top = H0*(max(y for x, y in dirs)+1) + 2
    cols = {}
    for j in range(ncol):
        iv = sorted(T[j])
        # integer coordinates, unit 1/20; odd columns are shifted up by 1 (= 0.05) so that no
        # two neighbouring columns have a cut at the same height (no 4-valent vertex)
        iv = [(int(round(a*20))+(j % 2), int(round(b*20))+(j % 2)) for a, b in iv]
        out = []; cur = -40
        for a, b in iv:
            assert a >= cur, 'overlapping targets in one column'
            if a > cur: out.append((cur, a, False))
            out.append((a, b, True)); cur = b
        out.append((cur, top*20, False))
        cols[j] = out
    return ncol, cols, top*20

def rects_of(ncol, cols):
    R = []; W = []
    for j in range(ncol):
        for a, b, t in cols[j]:
            if t: W.append(len(R))
            R.append((j*10, a, (j+1)*10, b))
    return R, W

def vertex_cover_sets(R):
    """all partition vertices with the indices of the incident rectangles."""
    pts = set()
    for x0, y0, x1, y1 in R:
        pts.update([(x0, y0), (x0, y1), (x1, y0), (x1, y1)])
    bx = defaultdict(list)
    xs = sorted({p[0] for p in pts})
    for x in xs:
        bx[x] = [i for i, r in enumerate(R) if r[0] <= x <= r[2]]
    N = {}
    for x, y in pts:
        N[(x, y)] = frozenset(i for i in bx[x] if R[i][1] <= y <= R[i][3])
    return N
