# Theta-shaped core (two hubs x, y joined by three paths), heights h_p at every core vertex with arbitrary
# non-increasing costs.  Direct: brute force over all height vectors with h_p+h_q+d(p,q) <= s.
# Formulation: guess p* with h > s/2 (or none); balls (p,j), j<=s/2, doubled radius s-2j in the once-
# subdivided core; keep only balls meeting every forced ball (p,0); classify by the hubs they contain;
# balls containing no hub must lie on one path i (guess, or none) and are filtered by guessed l* <= r*
# (left/right ends, doubled positions along path i from x); balls containing only x must contain l*,
# balls containing only y must contain r*.  Then the incompatibility graph must be bipartite with sides
# {x-only, no-hub} and {y-only, both}: checked by 2-colouring.  Max weight clique by exhaustive search.
import sys, os, random, itertools
from collections import deque
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from arc_check import maxclique
INF = 10 ** 9

def build(Ls):
    # core vertices: 0 = x, 1 = y, then interior vertices of the paths
    n = 2; edges = []; paths = []
    for L in Ls:
        prev = 0; pv = [0]
        for k in range(L - 1):
            edges.append((prev, n)); pv.append(n); prev = n; n += 1
        edges.append((prev, 1)); pv.append(1); paths.append(pv)
    return n, edges, paths

def bfs_all(n, edges):
    adj = [[] for _ in range(n)]
    for u, v in edges: adj[u].append(v); adj[v].append(u)
    D = []
    for s0 in range(n):
        d = [INF] * n; d[s0] = 0; dq = deque([s0])
        while dq:
            a = dq.popleft()
            for b in adj[a]:
                if d[b] == INF: d[b] = d[a] + 1; dq.append(b)
        D.append(d)
    return D

def run(rnd):
    while True:
        Ls = [rnd.randint(1, 4) for _ in range(3)]
        if sorted(Ls)[1] >= 2 and sum(Ls) - 1 <= 6: break   # simple graph, <= 7 core vertices
    n, edges, paths = build(Ls)
    s = rnd.randint(2, 5)
    D = bfs_all(n, edges)
    if max(max(r) for r in D) > s: return None
    cost = []
    for p in range(n):
        c = [0] * (s + 1); c[s] = 0
        for h in range(s - 1, -1, -1): c[h] = c[h + 1] + rnd.choice([0, 0, 1, 2])
        cost.append(c)
    # direct
    direct = INF
    for hs in itertools.product(range(s + 1), repeat=n):
        if any(hs[p] + hs[q] + D[p][q] > s for p in range(n) for q in range(p + 1, n)): continue
        direct = min(direct, sum(cost[p][hs[p]] for p in range(n)))
    # doubled graph
    m2 = n; e2 = []; mid = {}
    for (u, v) in edges: e2 += [(u, m2), (m2, v)]; mid[(u, v)] = m2; m2 += 1
    D2 = bfs_all(m2, e2)
    # doubled positions along each path from x
    ppos = []
    for pv in paths:
        pos = {}; k = 0
        for a, b in zip(pv, pv[1:]):
            pos[a] = 2 * k; e = (a, b) if (a, b) in mid else (b, a); pos[mid[e]] = 2 * k + 1; k += 1
        pos[pv[-1]] = 2 * k
        ppos.append(pos)
    ball = lambda p, rho: frozenset(z for z in range(m2) if D2[p][z] <= rho)
    forced = [ball(p, s) for p in range(n)]
    best = INF; nonbip = 0; stat = {'ntype': 0, 'x': 0, 'y': 0, 'xy': 0}
    opts = [None] + [(q, H) for q in range(n) for H in range(s // 2 + 1, s + 1)]
    for opt in opts:
        bound = {}; base = 0; ok = True
        for p in range(n):
            if opt is not None and p == opt[0]: continue
            b = s // 2
            if opt is not None:
                q, H = opt
                b = min(b, s - H - D[q][p])
            b = min(b, s - max(D[p]))       # forced balls
            if b < 0: ok = False; break
            bound[p] = b; base += cost[p][0]
        if not ok: continue
        if opt is not None:
            q, H = opt
            if H + max(D[q]) > s: continue
            base += cost[q][H]
        cands = [(p, j, ball(p, s - 2 * j)) for p in bound for j in range(1, bound[p] + 1)]
        def typ(B):
            hx, hy = 0 in B, 1 in B
            if hx and hy: return 'xy'
            if hx: return 'x'
            if hy: return 'y'
            for i, pos in enumerate(ppos):
                if all(z in pos for z in B): return ('n', i)
            return '?'
        types = [typ(B) for _, _, B in cands]
        assert '?' not in types
        for t in types: stat['ntype' if isinstance(t, tuple) else t] += 1
        inner_opts = [None] + [(i, l, r) for i in range(3) for l in range(2 * Ls[i] + 1) for r in range(l, 2 * Ls[i] + 1)]
        for io in inner_opts:
            keep = []
            for k, (p, j, B) in enumerate(cands):
                t = types[k]
                if isinstance(t, tuple):
                    if io is None or t[1] != io[0]: continue
                    pos = ppos[io[0]]; vals = sorted(pos[z] for z in B)
                    if not (vals[0] <= io[1] and vals[-1] >= io[2]): continue
                elif io is not None:
                    pos = ppos[io[0]]; inv = {v: z for z, v in pos.items()}
                    if t == 'x' and inv[io[1]] not in B: continue
                    if t == 'y' and inv[io[2]] not in B: continue
                keep.append(k)
            # bipartiteness of incompatibility with the predicted sides
            side = lambda t: 0 if (t == 'x' or isinstance(t, tuple)) else 1
            for a, b in itertools.combinations(keep, 2):
                if not (cands[a][2] & cands[b][2]) and side(types[a]) == side(types[b]): nonbip += 1
            ws = [cost[cands[k][0]][cands[k][1] - 1] - cost[cands[k][0]][cands[k][1]] for k in keep]
            adjm = [[bool(cands[a][2] & cands[b][2]) for b in keep] for a in keep]
            best = min(best, base - maxclique(ws, adjm))
    return direct, best, nonbip, stat, sum(cost[p][0] for p in range(n))

if __name__ == '__main__':
    rnd = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); bad = 0; nb = 0; done = 0; agg = {}; nontriv = 0
    while done < N:
        r = run(rnd)
        if r is None: continue
        done += 1; d, b, x, st, c0 = r; nb += x
        for k in st: agg[k] = agg.get(k, 0) + (st[k] > 0)
        nontriv += d < c0
        if d != b: bad += 1; print('MISMATCH', d, b)
    print('instances', N, 'mismatches', bad, 'same-side incompatible pairs', nb, 'nontrivial', nontriv, 'instances having candidate types', agg)
