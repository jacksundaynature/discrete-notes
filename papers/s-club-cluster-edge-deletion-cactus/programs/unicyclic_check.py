# Check of the unicyclic reformulation for s-Club Cluster Edge Deletion (s is input).
# Claim: OPT = min( min over cycle edges e of 1 + OPT(G-e),
#                   min over heights h_p of sum_p c_p(h_p) subject to h_p+h_q+d_C(p,q) <= s for p != q )
# where c_p(h) = min deletions inside the pendant tree T_p so that the piece containing p has
# height <= h and every piece (including p's) has diameter <= s.  Everything is brute force.
import sys, random, itertools
from collections import deque

def comps_ok(n, edges, s):
    adj = [[] for _ in range(n)]
    for u, v in edges: adj[u].append(v); adj[v].append(u)
    for src in range(n):
        dist = {src: 0}; dq = deque([src])
        while dq:
            x = dq.popleft()
            for y in adj[x]:
                if y not in dist: dist[y] = dist[x] + 1; dq.append(y)
        if max(dist.values()) > s: return False
    return True

def brute(n, edges, s):
    m = len(edges)
    for k in range(m + 1):
        for dele in itertools.combinations(range(m), k):
            ds = set(dele)
            if comps_ok(n, [e for i, e in enumerate(edges) if i not in ds], s): return k
    return None

def bfs(n, edges, src):
    adj = [[] for _ in range(n)]
    for u, v in edges: adj[u].append(v); adj[v].append(u)
    dist = {src: 0}; dq = deque([src])
    while dq:
        x = dq.popleft()
        for y in adj[x]:
            if y not in dist: dist[y] = dist[x] + 1; dq.append(y)
    return dist

def pend_cost(n, tedges, root, s, h):
    # min deletions among tree edges so that root's piece has height <= h and all pieces diam <= s
    m = len(tedges); verts = sorted({x for e in tedges for x in e} | {root})
    for k in range(m + 1):
        for dele in itertools.combinations(range(m), k):
            ds = set(dele); kept = [e for i, e in enumerate(tedges) if i not in ds]
            if not comps_ok(n, kept, s): continue
            d = bfs(n, kept, root)
            if max(d.values()) <= h: return k
    return None

def gen(rnd):
    L = rnd.randint(3, 8); n = rnd.randint(L, 11)
    edges = [(i, (i + 1) % L) for i in range(L)]
    for v in range(L, n): edges.append((rnd.randrange(v), v))
    return n, L, edges

def algo(n, L, edges, s):
    best = None
    cyc = edges[:L]; rest = edges[L:]
    for i in range(L):
        sub = brute(n, cyc[:i] + cyc[i + 1:] + rest, s)
        if sub is not None and (best is None or 1 + sub < best): best = 1 + sub
    cutbest = best; keptbest = None
    # keep the whole cycle
    if L // 2 <= s:
        # pendant tree of each cycle vertex p: the tree edges reachable from p without using cycle edges
        owner = {}
        adj = [[] for _ in range(n)]
        for u, v in rest: adj[u].append(v); adj[v].append(u)
        tedges = {p: [] for p in range(L)}
        for p in range(L):
            seen = {p}; dq = deque([p])
            while dq:
                x = dq.popleft()
                for y in adj[x]:
                    if y not in seen: seen.add(y); dq.append(y); tedges[p].append((x, y))
        cost = {p: [pend_cost(n, tedges[p], p, s, h) for h in range(s + 1)] for p in range(L)}
        dC = lambda p, q: min(abs(p - q), L - abs(p - q))
        for hs in itertools.product(range(s + 1), repeat=L):
            if any(hs[p] + hs[q] + dC(p, q) > s for p in range(L) for q in range(p + 1, L)): continue
            c = sum(cost[p][hs[p]] for p in range(L))
            if keptbest is None or c < keptbest: keptbest = c
    if keptbest is not None and (best is None or keptbest < best): best = keptbest
    algo.strict = keptbest is not None and (cutbest is None or keptbest < cutbest)
    return best

if __name__ == '__main__':
    rnd = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); bad = 0; stats = {}
    for t in range(N):
        n, L, edges = gen(rnd); s = rnd.randint(1, 5)
        b = brute(n, edges, s); a = algo(n, L, edges, s)
        if algo.strict: stats['strict'] = stats.get('strict', 0) + 1
        stats[(L, s)] = stats.get((L, s), 0) + 1
        if a != b:
            bad += 1; print('MISMATCH', n, L, s, edges, b, a)
    print('instances', N, 'mismatches', bad, 'kept-cycle strictly better', stats.get('strict', 0), 'distinct (L,s)', len(stats) - ('strict' in stats))
