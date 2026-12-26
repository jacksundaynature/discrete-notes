# Three designated vertices a, b, c, at most one chain between each pair, plus a loop chain at a.
# Claim: after guessing (1) p* with h > s/2, (2) the chain carrying hub-free balls with l* <= r*, and
# (3) for every ordered pair (x, y) of designated vertices a threshold theta_{x,y} on the extent of the
# {x}-only balls along the chain xy, with theta_{x,y} + theta_{y,x} >= length(xy), the disjoint pairs among
# the filtered balls join only {singletons, hub-free on chains at the side} ... precisely: they form a
# bipartite graph with sides
#   no hub-free balls:  S = {x-only}            vs D = {two hubs}         (three-hub balls meet all)
#   hub-free on chain xy (z the third vertex, z-only excluded):  {x-only, xz, hub-free} vs {y-only, yz, xy}
#   hub-free on the loop at a: {hub-free} vs everything else.
# Check: brute force optimum vs the formulation with thresholds read off an optimal solution; and for
# random threshold guesses, no disjoint pair on one predicted side.
import sys, os, random, itertools
from collections import deque
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from arc_check import maxclique
INF = 10 ** 9

def build(Ls, loop):
    # designated 0=a,1=b,2=c; chains ab, bc, ca with Ls[0..2] edges; loop at a with `loop` edges (0 = none)
    n = 3; edges = []; chains = []
    for (x, y), L in zip([(0, 1), (1, 2), (2, 0)], Ls):
        prev = x; pv = [x]
        for k in range(L - 1): edges.append((prev, n)); pv.append(n); prev = n; n += 1
        edges.append((prev, y)); pv.append(y); chains.append(pv)
    if loop:
        prev = 0; pv = [0]
        for k in range(loop - 1): edges.append((prev, n)); pv.append(n); prev = n; n += 1
        edges.append((prev, 0)); pv.append(0); chains.append(pv)
    return n, edges, chains

def bfs_all(n, edges):
    adj = [[] for _ in range(n)]
    for u, v in edges: adj[u].append(v); adj[v].append(u)
    D = []
    for s0 in range(n):
        d = [INF] * n; d[s0] = 0; dq = deque([s0])
        while dq:
            x = dq.popleft()
            for y in adj[x]:
                if d[y] == INF: d[y] = d[x] + 1; dq.append(y)
        D.append(d)
    return D

def run(rnd, stats):
    while True:
        if TRI:
            Ls = [2, 2, rnd.choice([2, 2, 3])]; loop = 0; break
        Ls = [rnd.randint(1, 3) for _ in range(3)]; loop = rnd.choice([0, 3])
        if sum(Ls) - 3 + (loop - 1 if loop else 0) + 3 <= 7 and sum(1 for L in Ls if L == 1) <= 3: break
    n, edges, chains = build(Ls, loop)
    if len(set(frozenset(e) for e in edges)) < len(edges): return None
    s = rnd.choice([4, 5]) if TRI else rnd.randint(2, 4)
    D = bfs_all(n, edges)
    if max(max(r) for r in D) > s: return None
    cost = []
    for p in range(n):
        c = [0] * (s + 1)
        for h in range(s - 1, -1, -1): c[h] = c[h + 1] + (rnd.choice([0, 1, 2, 3]) if TRI else rnd.choice([0, 0, 1, 2]))
        cost.append(c)
    best = INF; hbest = None
    for hs in itertools.product(range(s + 1), repeat=n):
        if any(hs[p] + hs[q] + D[p][q] > s for p in range(n) for q in range(p + 1, n)): continue
        v = sum(cost[p][hs[p]] for p in range(n))
        if v < best: best = v; hbest = hs
    # doubled graph
    m2 = n; e2 = []; mid = {}
    for (u, v) in edges: e2 += [(u, m2), (m2, v)]; mid[frozenset((u, v))] = m2; m2 += 1
    D2 = bfs_all(m2, e2)
    cpos = []   # doubled position along each chain from its first end
    for pv in chains:
        pos = {}
        for k, (a2, b2) in enumerate(zip(pv, pv[1:])):
            pos.setdefault(a2, []).append(2 * k); pos.setdefault(mid[frozenset((a2, b2))], []).append(2 * k + 1)
        pos.setdefault(pv[-1], []).append(2 * (len(pv) - 1))
        cpos.append(pos)
    ball = lambda p, rho: frozenset(z for z in range(m2) if D2[p][z] <= rho)
    def typ(B):
        hs_ = frozenset(x for x in (0, 1, 2) if x in B)
        if hs_: return hs_
        for i, pos in enumerate(cpos):
            if all(z in pos and z not in (0, 1, 2) for z in B): return ('n', i)
        return '?'
    def ext(B, x, i):
        # extent of B along chain i from designated end x (number of doubled points from x inside B, minus 1)
        pv = chains[i]; L2 = 2 * (len(pv) - 1)
        if x == pv[0]: pts = [k for k in range(L2 + 1) if any(z in B for z in [w for w in cpos[i] if k in cpos[i][w]])]
        else: pts = [L2 - k for k in range(L2 + 1) if any(z in B for z in [w for w in cpos[i] if k in cpos[i][w]])]
        k = 0
        while k in pts: k += 1
        return k - 1
    pair_chain = {(0, 1): 0, (1, 0): 0, (1, 2): 1, (2, 1): 1, (2, 0): 2, (0, 2): 2}
    def side(t, nchain):
        if isinstance(t, tuple): return 0
        if nchain is None:
            return 0 if len(t) == 1 else 1
        if nchain == 3:      # loop at a
            return 1
        x, y = chains[nchain][0], chains[nchain][-1]; z = 3 - x - y
        if t in (frozenset([x]), frozenset([x, z])): return 0
        return 1
    # formulation with guesses read off the optimal solution
    q = None
    for p in range(n):
        if hbest[p] > s // 2: q = p
    C = [(p, j) for p in range(n) if p != q for j in range(1, hbest[p] + 1)]
    Cb = {(p, j): ball(p, s - 2 * j) for p, j in C}
    nch = None; lstar = rstar = None
    for (p, j), B in Cb.items():
        t = typ(B)
        if isinstance(t, tuple): nch = t[1]
    theta = {}
    for (x, y), i in pair_chain.items():
        vals = [ext(B, x, i) for B in Cb.values() if typ(B) == frozenset([x])]
        theta[(x, y)] = min(vals) if vals else None
    used = {x for x in (0, 1, 2) if any(typ(B) == frozenset([x]) for B in Cb.values())}
    # candidates: all balls allowed by the bounds of this p*-case
    base = 0; bound = {}
    for p in range(n):
        if p == q: continue
        b = min(s // 2, s - max(D[p]))
        if q is not None: b = min(b, s - hbest[q] - D[q][p])
        bound[p] = b; base += cost[p][0]
    if q is not None: base += cost[q][hbest[q]]
    cands = [(p, j) for p in bound for j in range(1, bound[p] + 1)]
    def passes(p, j, theta, nch, Cref=None):
        B = ball(p, s - 2 * j); t = typ(B)
        if isinstance(t, tuple):
            if t[1] != nch: return False
            return common_part <= B
        if nch is not None:
            if nch < 3:
                x, y = chains[nch][0], chains[nch][-1]; z = 3 - x - y
                if t == frozenset([z]): return False
                # a ball containing exactly one end of the chain meets it in an initial segment:
                # it must meet the common part of the hub-free balls
                if (x in t) != (y in t):
                    if not (common_part & B): return False
            else:
                if 0 not in t: return False
        if len(t) == 1:
            (x,) = tuple(t)
            if x not in used: return False          # singleton class guessed unused
            for y in (0, 1, 2):
                if y == x: continue
                th = theta.get((x, y))
                if th is not None and ext(B, x, pair_chain[(x, y)]) < th: return False
        return True
    common_part = frozenset.intersection(*[Cb[c] for c in C if isinstance(typ(Cb[c]), tuple)]) if nch is not None else frozenset()
    keep = [c for c in cands if passes(c[0], c[1], theta, nch, C)]
    assert all(c in keep for c in C), 'optimal clique filtered out'
    kb = {c: ball(c[0], s - 2 * c[1]) for c in keep}
    same = 0
    for c1, c2 in itertools.combinations(keep, 2):
        if not (kb[c1] & kb[c2]) and side(typ(kb[c1]), nch) == side(typ(kb[c2]), nch):
            same += 1
            if os.environ.get('DBG'): print('SAME', Ls, loop, s, nch, c1, sorted(typ(kb[c1])) if not isinstance(typ(kb[c1]), tuple) else typ(kb[c1]), c2, sorted(typ(kb[c2])) if not isinstance(typ(kb[c2]), tuple) else typ(kb[c2]), theta)
    ws = [cost[p][j - 1] - cost[p][j] for p, j in keep]
    adjm = [[bool(kb[c1] & kb[c2]) for c2 in keep] for c1 in keep]
    val = base - maxclique(ws, adjm)
    stats['tri'] += any(typ(B) == frozenset([x]) for B in Cb.values() for x in [0]) and \
                    any(typ(B) == frozenset([1]) for B in Cb.values()) and any(typ(B) == frozenset([2]) for B in Cb.values())
    stats['nch'] += nch is not None
    return best, val, same

TRI = len(sys.argv) > 3 and sys.argv[3] == 'tri'
if __name__ == '__main__':
    rnd = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); bad = 0; sm = 0; done = 0
    stats = {'tri': 0, 'nch': 0}
    while done < N:
        r = run(rnd, stats)
        if r is None: continue
        done += 1; b, v, x = r; sm += x
        if b != v: bad += 1; print('MISMATCH', b, v)
    print('instances', N, 'mismatches', bad, 'same-side disjoint pairs', sm, 'optimal solutions using all three singleton types', stats['tri'], 'using hub-free balls', stats['nch'])
