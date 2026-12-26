# Runs the circular-arc step of the fes<=1 algorithm and compares it with brute force.
# For random unicyclic graphs: (b) "keep the cycle" is computed twice:
#   direct: min over all height vectors h (brute force) of sum c_p(h_p) subject to h_p+h_q+d_C(p,q)<=s;
#   arcs:   guess p* with h>s/2 (or none), build the arcs (p,j) on the doubled cycle, test intersections
#           geometrically (shared lattice point), weight c_p(j-1)-c_p(j), maximum weight clique by
#           exhaustive branch and bound, answer = base - clique.
# The whole optimum (cut a cycle edge or keep it) is also compared with brute force over edge subsets.
import sys, os, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from unicyclic_check import brute, pend_cost, gen
from collections import deque

def pendant_trees(n, L, edges):
    adj = [[] for _ in range(n)]
    for u, v in edges[L:]: adj[u].append(v); adj[v].append(u)
    t = {p: [] for p in range(L)}
    for p in range(L):
        seen = {p}; dq = deque([p])
        while dq:
            x = dq.popleft()
            for y in adj[x]:
                if y not in seen: seen.add(y); dq.append(y); t[p].append((x, y))
    return t

def arcset(L, p, j, s):
    rho = s - 2 * j; M = 2 * L
    return frozenset(x for x in range(M) if min((x - 2 * p) % M, (2 * p - x) % M) <= rho)

def maxclique(ws, adjm):
    n = len(ws); best = [0]
    order = sorted(range(n), key=lambda i: -ws[i])
    def rec(cand, cur):
        if cur + sum(ws[i] for i in cand) <= best[0]: return
        if not cand:
            best[0] = max(best[0], cur); return
        i = cand[0]
        rec([x for x in cand[1:] if adjm[i][x]], cur + ws[i])
        rec(cand[1:], cur)
    rec(order, 0)
    return best[0]

def keep_direct(L, s, cost):
    dC = lambda p, q: min(abs(p - q), L - abs(p - q))
    best = None
    for hs in itertools.product(range(s + 1), repeat=L):
        if any(hs[p] + hs[q] + dC(p, q) > s for p in range(L) for q in range(p + 1, L)): continue
        c = sum(cost[p][hs[p]] for p in range(L))
        if best is None or c < best: best = c
    return best

def keep_arcs(L, s, cost):
    dC = lambda p, q: min(abs(p - q), L - abs(p - q))
    ecc = L // 2
    if ecc > s: return None
    best = None
    options = [None] + [(q, H) for q in range(L) for H in range(s // 2 + 1, s + 1)]
    for opt in options:
        bound = {}; base = 0; ok = True
        for p in range(L):
            if opt is not None and p == opt[0]: continue
            b = min(s // 2, s - ecc)
            if opt is not None:
                q, H = opt
                if H + ecc > s: ok = False; break      # p* against the farthest cycle vertex
                b = min(b, s - H - dC(q, p))
                if b < 0: ok = False; break
            bound[p] = b; base += cost[p][0]
        if not ok: continue
        if opt is not None: base += cost[opt[0]][opt[1]]
        arcs = [(p, j) for p in bound for j in range(1, bound[p] + 1)]
        sets = [arcset(L, p, j, s) for p, j in arcs]
        ws = [cost[p][j - 1] - cost[p][j] for p, j in arcs]
        adjm = [[bool(sets[a] & sets[b]) for b in range(len(arcs))] for a in range(len(arcs))]
        val = base - maxclique(ws, adjm)
        if best is None or val < best: best = val
    return best

if __name__ == '__main__':
    rnd = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); bad = 0; strict = 0; nonhelly = 0
    for t in range(N):
        n, L, edges = gen(rnd); s = rnd.randint(1, 6)
        tr = pendant_trees(n, L, edges)
        cost = {p: [pend_cost(n, tr[p], p, s, h) for h in range(s + 1)] for p in range(L)}
        kd = keep_direct(L, s, cost) if L // 2 <= s else None
        ka = keep_arcs(L, s, cost)
        cut = None
        for i in range(L):
            sub = brute(n, edges[:i] + edges[i + 1:], s)
            if sub is not None and (cut is None or 1 + sub < cut): cut = 1 + sub
        tot = min(x for x in (cut, ka) if x is not None)
        b = brute(n, edges, s)
        if kd != ka or tot != b:
            bad += 1; print('MISMATCH', n, L, s, edges, 'direct', kd, 'arcs', ka, 'cut', cut, 'brute', b)
        if ka is not None and (cut is None or ka < cut): strict += 1
    print('instances', N, 'mismatches', bad, 'keep-cycle strictly better', strict)
