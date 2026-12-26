import sys, random, itertools, time
from collections import defaultdict, Counter
sys.setrecursionlimit(10000)
from pbuild import *
from check import cover_min, vc, suppress, maximal_sets, ends_of, guillotine
from build import vertex_cover_sets
KK = {7: 10, 8: 12, 9: 11}

def valid(R):
    box = (min(r[0] for r in R), min(r[1] for r in R), max(r[2] for r in R), max(r[3] for r in R))
    assert sum((r[2]-r[0])*(r[3]-r[1]) for r in R) == (box[2]-box[0])*(box[3]-box[1]), 'area'
    N = vertex_cover_sets(R)
    assert max(len(s) for s in N.values()) <= 3, 'four-way meeting'
    assert len(N) == 2*len(R)+2, 'vertex count'
    assert guillotine(R, box), 'not guillotine'
    return N

def parity_choice(H):
    dirs, mid = cells(H, None)
    R, kind, pk = build(H, set())
    W = [i for i, k in enumerate(kind) if k == -1]
    N = vertex_cover_sets(R)
    mx = maximal_sets(N, W)
    nbr = defaultdict(list)
    for e in W:
        L = [i for i, s in enumerate(mx) if e in s]
        assert len(L) == 2
        a, b = L; nbr[a].append((b, e)); nbr[b].append((a, e))
    midcol = {}
    for (X, Y) in mid:
        midcol[(X, Y)] = {e for e in W if R[e][0] == 10 * (WCOL * X + CX) and Y*ROWS*S <= R[e][1] < (Y+1)*ROWS*S}
    par = set()
    for v in nbr:
        if len(nbr[v]) == 2: continue
        for u, e in nbr[v]:
            path = [e]; prev_e, cur = e, u
            while len(nbr[cur]) == 2:
                (a, ea), (b, eb) = nbr[cur]
                cur, prev_e = (b, eb) if ea == prev_e else (a, ea); path.append(prev_e)
            if len(path) % 2 == 0:
                ms = [M for M in mid if any(t in midcol[M] for t in path)]
                par.add(min(ms))
    return par

def structure(H, R, kind, N):
    """branch nodes at the branch vertices, paths between them odd, as in the earlier version; returns (|W|, nodes)"""
    W = [i for i, k in enumerate(kind) if k == -1]; Ws = frozenset(W)
    mx = maximal_sets(N, W)
    ends = ends_of(mx, W, N)
    adj = defaultdict(list)
    for a, b in ends: adj[a].append(b); adj[b].append(a)
    dH = defaultdict(int)
    for a, b in H: dH[a] += 1; dH[b] += 1
    branchH = {v for v in dH if dH[v] == 3}
    where = {}
    for g in [v for v in adj if len(adj[v]) == 3]:
        for (x, y), t in N.items():
            if (t & Ws) == mx[g]: cell = (x//10//WCOL, y//(ROWS*S)); break
        assert cell[0] % 2 == 0 and cell[1] % 2 == 0 and (cell[0]//2, cell[1]//2) in branchH, 'branch misplaced'
        where[g] = (cell[0]//2, cell[1]//2)
    assert set(where.values()) == branchH, 'branch set'
    assert all(len(adj[v]) in (2, 3) for v in adj)
    pairs = []
    for v in where:
        for u in adj[v]:
            prev, cur, L = v, u, 1
            while len(adj[cur]) == 2:
                a, b = adj[cur]; prev, cur = cur, (b if a == prev else a); L += 1
            assert len(adj[cur]) == 3 and L % 2 == 1, 'path ends / parity'
            pairs.append((frozenset((where[v], where[cur])), L))
    assert sum(L for _, L in pairs) == 2 * len(W), 'targets off paths'
    aH = defaultdict(list)
    for a, b in H: aH[a].append(b); aH[b].append(a)
    HP = Counter()
    for v in branchH:
        for u in aH[v]:
            prev, cur = v, u
            while len(aH[cur]) == 2:
                a, b = aH[cur]; prev, cur = cur, (b if a == prev else a)
            HP[frozenset((v, cur))] += 1
    assert Counter(p for p, L in pairs) == HP, 'path multiset'
    return len(W)

def full(H, ilp=True):
    par = parity_choice(H)
    R, kind, pk = build(H, par)
    N = valid(R)
    nW = structure(H, R, kind, N)
    H0 = suppress(H)
    res = dict(rects=len(R), W=nW, pockets=len(pk), par=len(par))
    if ilp:
        want = vc(H0) + (nW - len(H0)) // 2 + sum(KK[len(g)] for _, g, _ in pk)
        got = cover_min(N.values(), frozenset(range(len(R))))
        res.update(opt=got, want=want)
        assert got == want, ('optimum', got, want)
    return res

if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1])); n = int(sys.argv[2]); ilp = int(sys.argv[3]); done = fails = 0
    while done < n:
        H = random_H(rng, rng.randint(2, 3), rng.randint(2, 3), rng.uniform(.5, 1))
        if not H: continue
        d = defaultdict(int)
        for a, b in H: d[a] += 1; d[b] += 1
        if not any(v == 3 for v in d.values()) or suppress(H) is None: continue
        t = time.time()
        try: r = full(H, bool(ilp))
        except AssertionError as ex: fails += 1; print('FAIL', H, ex); r = None
        done += 1
        if r: print(done, r, '%.0fs' % (time.time() - t), flush=True)
    print('trials', done, 'failures', fails)
