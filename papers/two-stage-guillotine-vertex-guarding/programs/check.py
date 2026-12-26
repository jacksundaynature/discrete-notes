import sys, os, random, itertools
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build import *

def cover_min(sets, universe):
    sets = list(set(s for s in (frozenset(s) & universe for s in sets) if s))
    idx = {e: i for i, e in enumerate(sorted(universe))}
    A = lil_matrix((len(idx), len(sets)))
    for k, s in enumerate(sets):
        for e in s: A[idx[e], k] = 1
    r = milp(np.ones(len(sets)), constraints=LinearConstraint(A.tocsr(), 1, np.inf),
             integrality=np.ones(len(sets)), bounds=Bounds(0, 1))
    assert r.status == 0, r.message
    return int(round(r.fun))

def vc(H):
    V = sorted({v for e in H for v in e})
    return cover_min([{i for i, e in enumerate(H) if v in e} for v in V], frozenset(range(len(H))))

def guillotine(R, box):
    """recursive check that R (all inside box) is a guillotine partition of box."""
    if len(R) == 1: return R[0] == box
    for ax in (0, 1):
        for c in sorted({r[ax] for r in R}):
            if c <= box[ax]: continue
            if all(r[ax+2] <= c or r[ax] >= c for r in R):
                lo = [r for r in R if r[ax+2] <= c]; hi = [r for r in R if r[ax] >= c]
                if ax == 0:
                    return guillotine(lo, (box[0], box[1], c, box[3])) and guillotine(hi, (c, box[1], box[2], box[3]))
                return guillotine(lo, (box[0], box[1], box[2], c)) and guillotine(hi, (box[0], c, box[2], box[3]))
    return False

def valid(R, N):
    box = (min(r[0] for r in R), min(r[1] for r in R), max(r[2] for r in R), max(r[3] for r in R))
    assert sum((r[2]-r[0])*(r[3]-r[1]) for r in R) == (box[2]-box[0])*(box[3]-box[1]), 'area'
    assert max(len(s) for s in N.values()) <= 3, '4-valent vertex'
    assert len(N) == 2*len(R)+2, 'vertex count'
    assert guillotine(R, box), 'not guillotine'

def phi(r):
    """the 11-rectangle gadget of Cruz-Tomas inside r (integer coords, r scaled by 1000)."""
    x0, y0, x1, y1 = r
    X = [x0 + (x1-x0)*i//5 for i in range(6)]
    def Y(i): return y0 + (y1-y0)*i//5
    # deterministic offsets: 0.001 in even columns, 0.002 in odd ones (1 unit = 1/20000 in y)
    eps = 20*(1 + (x0//10000) % 2)
    b1, t1 = Y(1)+eps, Y(4)-eps
    y2, y3 = Y(2), Y(3)
    return [(x0, t1, x1, y1), (x0, y0, x1, b1),
            (X[0], b1, X[1], t1), (X[4], b1, X[5], t1),
            (X[1], y3, X[2], t1), (X[3], y3, X[4], t1), (X[1], b1, X[2], y2), (X[3], b1, X[4], y2),
            (X[1], y2, X[2], y3), (X[3], y2, X[4], y3), (X[2], b1, X[3], t1)]

def valid2(R, N):
    box = (min(r[0] for r in R), min(r[1] for r in R), max(r[2] for r in R), max(r[3] for r in R))
    assert sum((r[2]-r[0])*(r[3]-r[1]) for r in R) == (box[2]-box[0])*(box[3]-box[1]), 'area'
    assert max(len(s) for s in N.values()) <= 3, '4-valent vertex'
    assert len(N) == 2*len(R)+2, 'vertex count'
    assert guillotine(R, box), 'not guillotine'

def fill(R, W, rng):
    """replace every non-target rectangle by Phi (with deterministic offsets)."""
    big = [(a*1000, b*1000, c*1000, d*1000) for a, b, c, d in R]
    Wset = set(W); out = []; holes = 0
    for i, r in enumerate(big):
        if i in Wset: out.append(r); continue
        holes += 1
        out += phi(r)
    return out, holes

def maximal_sets(N, W):
    Ws = frozenset(W)
    tr = set(s & Ws for s in N.values()) - {frozenset()}
    return [s for s in tr if not any(s < t for t in tr)]

def parity_choice(H, bad=False):
    """choose parity cells so that every H edge carries an odd number of targets.
    The number on an edge = fixed function of the four/more templates it meets."""
    dirs, mid = cells(H, None)
    par = set()
    ncol, cols, top = columns(H, par, bad)
    R, W = rects_of(ncol, cols)
    N = vertex_cover_sets(R)
    mx = maximal_sets(N, W)
    # walk each path of G; attribute its targets to the H edge whose midpoint it crosses
    ends = {}
    Ws = frozenset(W)
    for e in W:
        L = [i for i, s in enumerate(mx) if e in s]
        ends[e] = L if len(L) == 2 else [L[0], ('leaf', e)]
    nbr = defaultdict(list)
    for e, (a, b) in ends.items(): nbr[a].append((b, e)); nbr[b].append((a, e))
    midcol = {}
    for M in mid:
        X, Y = M
        midcol[M] = [e for e in W if R[e][0] == (6*X+2)*10 and Y*H0*20 <= R[e][1] < (Y+1)*H0*20]
    for v in nbr:
        if len(nbr[v]) == 2: continue
        for u, e in nbr[v]:
            path = [e]; prev_e, cur = e, u
            while len(nbr[cur]) == 2:
                (a, ea), (b, eb) = nbr[cur]
                cur, prev_e = (b, eb) if ea == prev_e else (a, ea); path.append(prev_e)
            ms = [M for M in mid if any(t in midcol[M] for t in path)]
            # a maximal path of G may run through several H edges (degree-2 vertices of H)
            if len(path) % 2 == 0: par.add(min(ms))
    return par

def suppress(edges):
    """suppress degree-2 vertices of a simple graph; None if a loop/multi-edge appears."""
    adj = defaultdict(list)
    for a, b in edges: adj[a].append(b); adj[b].append(a)
    E = []; seen = set()
    br = [v for v in adj if len(adj[v]) != 2]
    if not br: return None
    for v in br:
        for u in adj[v]:
            prev, cur = v, u
            while len(adj[cur]) == 2:
                a, b = adj[cur]; prev, cur = cur, (b if a == prev else a)
            if cur == v: return None
            k = frozenset((v, cur)) if (v, cur) else None
            E.append((v, cur))
    # each path found twice (once from each end)
    from collections import Counter
    c = Counter(frozenset(e) for e in E)
    if any(n != 2 for n in c.values()): return None
    return [tuple(sorted(k)) for k in c]

def wl(edges):
    adj = defaultdict(set)
    for a, b in edges: adj[a].add(b); adj[b].add(a)
    col = {v: len(adj[v]) for v in adj}
    for _ in range(len(adj)):
        col = {v: hash((col[v], tuple(sorted(col[u] for u in adj[v])))) for v in adj}
    return sorted(col.values())

def ends_of(mx, W, N):
    out = []
    for e in W:
        L = [i for i, s in enumerate(mx) if e in s]
        assert len(L) == 2
        out.append(L)
    return out

def test(H, rng, bad=False, full=False):
    par = set() if bad else parity_choice(H)
    ncol, cols, top = columns(H, par, bad)
    R, W = rects_of(ncol, cols)
    N = vertex_cover_sets(R); valid(R, N)
    opt = cover_min(N.values(), frozenset(W))
    mx = maximal_sets(N, W)
    # sum of (L-1)/2 over the H edges equals (|W| - |E(H)|)/2
    H0 = suppress(H)
    if H0 is None: raise ValueError('skip')
    # graph G: nodes = maximal sets, edges = targets with two ends; suppress and compare with H0
    Gedges = [tuple(sorted(map(str, p))) for p in [tuple(x) for x in ends_of(mx, W, N)] ]
    G0 = suppress(Gedges)
    assert G0 is not None and wl(G0) == wl(H0), 'suppressed graphs differ'
    want = vc(H0) + (len(W) - len(H0))//2
    res = dict(E=len(H0), rects=len(R), targets=len(W), opt=opt, want=want, par=len(par))
    if full:
        R2, holes = fill(R, W, rng)
        N2 = vertex_cover_sets(R2); valid2(R2, N2)
        res['rvg'] = cover_min(N2.values(), frozenset(range(len(R2))))
        res['rvg_want'] = want + 4*holes; res['n'] = len(R2)
    return res

if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1]))
    trials = int(sys.argv[2]); full = int(sys.argv[3])
    bad_count = 0; seen = set(); done = 0
    while done < trials:
        w, h = rng.randint(2, 4), rng.randint(2, 3)
        H = random_H(rng, w, h, rng.uniform(.4, 1))
        if not H: continue
        try:
            r = test(H, rng, full=bool(full))
        except ValueError:
            continue
        except AssertionError as ex:
            print('FAIL', H, ex); bad_count += 1; done += 1; continue
        done += 1
        dirs, _ = cells(H, None)
        seen.update(''.join(sorted(d, key='LRUD'.index)) for d in dirs.values())
        ok = r['opt'] == r['want'] and (not full or r['rvg'] == r['rvg_want'])
        if not ok: bad_count += 1; print('MISMATCH', H, r)
        if done % 100 == 0 or full: print(done, r, flush=True)
    print('trials', done, 'failures', bad_count, 'templates seen', len(seen), sorted(seen))
