"""BDVD with target density < 1, i.e. delete fewest vertices so that G-X is a forest whose trees
have at most c vertices.  XP algorithm in the feedback edge number q, compared with brute force.

XP: kernel = vertices of degree >= 3 in the 2-core (one vertex if the 2-core is a cycle);
the 2-core minus the kernel splits into chains.  Guess for each kernel vertex whether it is
deleted, and for each chain either 'no deletion' or its first and last deleted vertex.
Let D0 be the guessed set.  If G-D0 is a forest, add the optimum of the forest problem on
G-D0 (tree DP, further deletions allowed anywhere).  Return the minimum.
Modes: 'full'; control 'kernelonly' (no guesses on chains); control 'onecut' (only the first
deleted vertex of a chain is guessed, so a chain can be broken only once before the DP)."""
import itertools, random, sys
from functools import lru_cache
INF = 10**9

def is_forest_ok(n, adj, X, c):
    seen = [False]*n; Xs = set(X)
    for s in range(n):
        if s in Xs or seen[s]: continue
        stack = [s]; seen[s] = True; vs = 0; es2 = 0
        while stack:
            u = stack.pop(); vs += 1
            for w in adj[u]:
                if w in Xs: continue
                es2 += 1
                if not seen[w]: seen[w] = True; stack.append(w)
        if es2//2 != vs-1 or vs > c: return False
    return True

def brute(n, adj, c):
    for k in range(n+1):
        for X in itertools.combinations(range(n), k):
            if is_forest_ok(n, adj, X, c): return k

def forest_dp(n, adj, removed, c):
    """min deletions in the forest G-removed so that all trees have <= c vertices."""
    rem = set(removed); seen = [False]*n; total = 0
    for r in range(n):
        if r in rem or seen[r]: continue
        order = []; parent = {r: -1}; stack = [r]; seen[r] = True
        while stack:
            u = stack.pop(); order.append(u)
            for w in adj[u]:
                if w in rem or seen[w]: continue
                seen[w] = True; parent[w] = u; stack.append(w)
        keep = {}; dele = {}
        for u in reversed(order):
            kids = [w for w in adj[u] if w not in rem and parent.get(w) == u]
            cur = [INF]*(c+1); cur[1] = 0          # u kept, component size so far
            d = 1
            for w in kids:
                best_w = min(min(keep[w][1:]), dele[w])   # child separated (deleted or... )
                new = [INF]*(c+1)
                for s in range(1, c+1):
                    if cur[s] >= INF: continue
                    # child deleted
                    v = cur[s] + dele[w]
                    if v < new[s]: new[s] = v
                    # child kept in same component
                    for t in range(1, c+1-s):
                        if keep[w][t] < INF and cur[s]+keep[w][t] < new[s+t]: new[s+t] = cur[s]+keep[w][t]
                cur = new
                d += min(min(keep[w][1:]), dele[w])
            keep[u] = cur; dele[u] = d
        total += min(min(keep[r][1:]), dele[r])
    return total

def two_core(n, adj):
    deg = [len(adj[v]) for v in range(n)]; alive = [True]*n
    stack = [v for v in range(n) if deg[v] <= 1]
    while stack:
        v = stack.pop()
        if not alive[v]: continue
        alive[v] = False
        for w in adj[v]:
            if alive[w]:
                deg[w] -= 1
                if deg[w] <= 1: stack.append(w)
    return [v for v in range(n) if alive[v]]

def chains(n, adj, core):
    cs = set(core); cdeg = {v: sum(1 for w in adj[v] if w in cs) for v in core}
    kernel = [v for v in core if cdeg[v] >= 3]
    out = []
    comps_done = set()
    # each component of the core without kernel vertices that is a pure cycle gets one kernel vertex
    seen = set(kernel)
    for v in core:
        if v in seen: continue
        # walk the component of core - kernel containing v
        comp = []; st = [v]; seen.add(v)
        while st:
            u = st.pop(); comp.append(u)
            for w in adj[u]:
                if w in cs and w not in seen and cdeg[w] < 3: seen.add(w); st.append(w)
        touches = any(w in set(kernel) for u in comp for w in adj[u] if w in cs)
        if not touches:      # an isolated cycle: make one vertex a kernel vertex
            kernel.append(comp[0])
    K = set(kernel)
    used = set()
    for a in kernel:
        for b in adj[a]:
            if b not in cs or (a, b) in used: continue
            path = []; prev, cur = a, b
            while cur not in K:
                path.append(cur)
                nxt = [w for w in adj[cur] if w in cs and w != prev][0]
                prev, cur = cur, nxt
            used.add((a, b)); used.add((cur, prev if path else a))
            out.append(path)
    return kernel, out

def xp(n, adj, c, mode='full'):
    core = two_core(n, adj)
    if not core: return forest_dp(n, adj, [], c)
    kernel, chs = chains(n, adj, core)
    opts = []
    for p in chs:
        o = [()]
        if mode == 'full':
            o += [(p[i],) if i == j else (p[i], p[j]) for i in range(len(p)) for j in range(i, len(p))]
        elif mode == 'onecut':
            o += [(p[i],) for i in range(len(p))]
        opts.append(o)
    best = INF
    for kd in itertools.product([0, 1], repeat=len(kernel)):
        D = [kernel[i] for i in range(len(kernel)) if kd[i]]
        for choice in itertools.product(*opts):
            D0 = set(D)
            for t in choice: D0.update(t)
            if not is_forest_ok(n, adj, D0, n): continue
            v = len(D0) + forest_dp(n, adj, D0, c)
            if v < best: best = v
    return best

def rand_graph(rng):
    n = rng.randint(2, 11)
    # random tree plus q extra edges
    E = set()
    for v in range(1, n): E.add((rng.randrange(v), v))
    q = rng.randint(1, 5)
    for _ in range(q):
        u, v = rng.sample(range(n), 2)
        E.add((min(u, v), max(u, v)))
    adj = [[] for _ in range(n)]
    for u, v in E: adj[u].append(v); adj[v].append(u)
    return n, adj, len(E)-(n-1)

if __name__ == '__main__':
    trials, seed = int(sys.argv[1]), int(sys.argv[2])
    for mode in ('full', 'kernelonly', 'onecut'):
        rng = random.Random(seed); cases = mism = 0; byq = {}; yes = no = 0
        for _ in range(trials):
            n, adj, q = rand_graph(rng)
            c = rng.randint(1, n)
            b = brute(n, adj, c); x = xp(n, adj, c, mode)
            cases += 1; byq[q] = byq.get(q, 0)+1
            if b != x: mism += 1
            # decision instances: k = b (yes) and k = b-1 (no, if b>0)
            yes += 1; no += (b > 0)
        print(f"mode={mode}: graphs={cases} (by feedback edge number {dict(sorted(byq.items()))}) "
              f"optimum mismatches={mism}; decision instances yes={yes} no={no}")
