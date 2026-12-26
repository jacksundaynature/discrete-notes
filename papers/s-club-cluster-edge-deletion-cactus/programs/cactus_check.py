# Cactus graphs, s part of the input: cut-vertex dynamic programme for s-Club Cluster Edge Deletion,
# compared with brute force over all edge subsets.  Inside a cycle block the "cycle kept whole" case is
# computed twice: by brute force over heights and by the circular-arc maximum-weight-clique step
# (arcs tested geometrically, clique by exhaustive search), with the extra bounds h_p <= x - d(v,p).
import sys, os, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from unicyclic_check import brute
from arc_check import arcset, maxclique
from broken_cycle import broken_g
INF = 10 ** 9

def gen(rnd, nmax):
    n = 1; edges = []; cycles = []
    while True:
        v = rnd.randrange(n)
        if rnd.random() < 0.45:
            L = rnd.randint(3, 6)
            if n + L - 1 > nmax: break
            cyc = [v] + list(range(n, n + L - 1)); n += L - 1
            for i in range(L): edges.append((cyc[i], cyc[(i + 1) % L]))
            cycles.append(cyc)
        else:
            if n + 1 > nmax: break
            edges.append((v, n)); n += 1
    return n, edges, cycles

def kept_arcs(L, s, cost, ub):
    # min sum cost[p][h_p] over h with h_p<=ub[p], h_p+h_q+d(p,q)<=s, via arcs and max weight clique
    dC = lambda p, q: min(abs(p - q), L - abs(p - q))
    ecc = L // 2
    if ecc > s or any(u < 0 for u in ub): return INF
    best = INF
    opts = [None] + [(q, H) for q in range(L) for H in range(s // 2 + 1, min(s, ub[q]) + 1)]
    for opt in opts:
        bound = {}; base = 0; ok = True
        for p in range(L):
            if opt is not None and p == opt[0]: continue
            b = min(s // 2, s - ecc, ub[p])
            if opt is not None:
                q, H = opt
                if H + ecc > s: ok = False; break
                b = min(b, s - H - dC(q, p))
            if b < 0: ok = False; break
            bound[p] = b; base += cost[p][0]
        if not ok: continue
        if opt is not None: base += cost[opt[0]][opt[1]]
        if base >= INF: continue
        arcs = [(p, j) for p in bound for j in range(1, bound[p] + 1)]
        sets = [arcset(L, p, j, s) for p, j in arcs]
        ws = [cost[p][j - 1] - cost[p][j] for p, j in arcs]
        adjm = [[bool(sets[a] & sets[b]) for b in range(len(arcs))] for a in range(len(arcs))]
        best = min(best, base - maxclique(ws, adjm))
    return best

def solve(n, edges, cycles, s, mismatch):
    # block structure rooted at 0
    cyc_edges = set()
    for c in cycles:
        for i in range(len(c)): cyc_edges.add(frozenset((c[i], c[(i + 1) % len(c)])))
    bridges = [e for e in edges if frozenset(e) not in cyc_edges]
    blocks = [('b', list(e)) for e in bridges] + [('c', c) for c in cycles]
    # orient blocks away from root by BFS over vertices
    top = {}; seen = {0}; order = [0]; children = {v: [] for v in range(n)}
    k = 0
    while k < len(order):
        v = order[k]; k += 1
        for bi, (typ, vs) in enumerate(blocks):
            if bi in top or v not in vs: continue
            top[bi] = v; children[v].append(bi)
            if typ == 'c':
                i = vs.index(v); vs[:] = vs[i:] + vs[:i]
            else:
                if vs[0] != v: vs.reverse()
            for u in vs:
                if u not in seen: seen.add(u); order.append(u)
    c = {}
    for v in reversed(order):
        gs = []
        for bi in children[v]:
            typ, vs = blocks[bi]
            if typ == 'b':
                u = vs[1]; cu = c[u]
                g = [min(1 + min(cu), cu[x - 1] if x >= 1 else INF) for x in range(s + 1)]
            else:
                L = len(vs); cost = [[0] + [0] * s] + [c[u] for u in vs[1:]]
                cost[0] = [0] + [INF] * s          # v itself: height 0 inside this block
                g = [INF] * (s + 1)
                cedges = [(i, (i + 1) % L) for i in range(L)]
                for r in range(L + 1):
                    for D in itertools.combinations(range(L), r):
                        kept = [cedges[i] for i in range(L) if i not in D]
                        # distances on the cycle vertices after deleting D
                        dist = [[INF] * L for _ in range(L)]
                        for a in range(L): dist[a][a] = 0
                        for a, b in kept: dist[a][b] = dist[b][a] = 1
                        for m in range(L):
                            for a in range(L):
                                for b in range(L):
                                    if dist[a][m] + dist[m][b] < dist[a][b]: dist[a][b] = dist[a][m] + dist[m][b]
                        for hs in itertools.product(range(s + 1), repeat=L - 1):
                            h = (0,) + hs
                            if any(dist[a][b] < INF and h[a] + h[b] + dist[a][b] > s for a in range(L) for b in range(a + 1, L)): continue
                            cst = r + sum(cost[i][h[i]] for i in range(1, L))
                            if cst >= INF: continue
                            x = max(h[i] + dist[0][i] for i in range(L) if dist[0][i] < INF)
                            for xx in range(x, s + 1): g[xx] = min(g[xx], cst)
                # broken cycles without enumeration: compare with the enumeration (D nonempty only)
                gb = [INF] * (s + 1)
                for r in range(1, L + 1):
                    for D in itertools.combinations(range(L), r):
                        kept = [cedges[i] for i in range(L) if i not in D]
                        dist = [[INF] * L for _ in range(L)]
                        for a2 in range(L): dist[a2][a2] = 0
                        for a2, b2 in kept: dist[a2][b2] = dist[b2][a2] = 1
                        for m2 in range(L):
                            for a2 in range(L):
                                for b2 in range(L):
                                    if dist[a2][m2] + dist[m2][b2] < dist[a2][b2]: dist[a2][b2] = dist[a2][m2] + dist[m2][b2]
                        for hs in itertools.product(range(s + 1), repeat=L - 1):
                            h = (0,) + hs
                            if any(dist[a2][b2] < INF and h[a2] + h[b2] + dist[a2][b2] > s for a2 in range(L) for b2 in range(a2 + 1, L)): continue
                            cst = r + sum(cost[i][h[i]] for i in range(1, L))
                            if cst >= INF: continue
                            x = max(h[i] + dist[0][i] for i in range(L) if dist[0][i] < INF)
                            for xx in range(x, s + 1): gb[xx] = min(gb[xx], cst)
                gq = broken_g(L, s, cost)
                if [min(z, INF) for z in gq] != gb: mismatch.append(('broken', vs, gq, gb))
                # circular-arc step for D = empty, compared with brute force over heights
                if L // 2 <= s:
                    for x in range(s + 1):
                        dC = lambda p, q: min(abs(p - q), L - abs(p - q))
                        ub = [0] + [x - dC(0, p) for p in range(1, L)]
                        ka = kept_arcs(L, s, cost, ub)
                        kb = INF
                        for hs in itertools.product(range(s + 1), repeat=L - 1):
                            h = (0,) + hs
                            if any(h[p] > ub[p] for p in range(L)): continue
                            if any(h[a] + h[b] + dC(a, b) > s for a in range(L) for b in range(a + 1, L)): continue
                            kb = min(kb, sum(cost[i][h[i]] for i in range(1, L)))
                        if ka != kb: mismatch.append(('arc', vs, x, ka, kb))
            gs.append(g)
        cv = [INF] * (s + 1)
        for h in range(s + 1):
            if not gs: cv[h] = 0; continue
            for r in range(0, s // 2 + 1):
                a = min(r, h); b = min(s - r, h)
                base = sum(g[a] for g in gs)
                best = base
                for g in gs: best = min(best, base - g[a] + g[b])
                cv[h] = min(cv[h], best)
        c[v] = cv
    return min(c[0])

if __name__ == '__main__':
    rnd = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); bad = 0; arcbad = 0; ncyc = 0
    for t in range(N):
        n, edges, cycles = gen(rnd, 10); s = rnd.randint(1, 5)
        mm = []
        a = solve(n, edges, cycles, s, mm)
        b = brute(n, edges, s)
        ncyc += len(cycles) >= 2
        arcbad += len(mm)
        if a != b or mm:
            bad += 1; print('MISMATCH', n, s, edges, cycles, 'dp', a, 'brute', b, mm[:2])
    print('instances', N, 'mismatches', bad, 'inner mismatches (arc step or broken-cycle shortcut)', arcbad, 'instances with >=2 cycles', ncyc)
