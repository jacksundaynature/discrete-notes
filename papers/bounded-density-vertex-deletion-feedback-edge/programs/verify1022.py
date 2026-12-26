"""Independent check of the reduction in ANS-1022 (RUBP -> BDVD, tau = 1 - 1/c) on the actual graphs.
The graph is built vertex by vertex: every spine vertex of weight w gets a real pendant path of w-1
vertices, hubs are real paths of c-B vertices.  The optimum of the vertex-deletion problem
'G - X is a forest whose trees have at most c vertices' is computed exactly by a solver that knows
nothing about blocks or rows: a tree DP for forests, plus a cycle DP when the 2-core is a cycle
(feedback edge number <= 1 per component).  It is compared with brute force over item assignments."""
import itertools, random, sys
INF = 10**9
CONTROL = False

# ---------- the reduction, as written in ANS-1022 Sections 2-3 ----------
def rows_for(S, c):
    S = sorted(S); r = len(S); T = S[-1]
    A = [0] + S[1:] + [c+1]
    B = [0] + [c+1-T+S[i] for i in range(r-1)] + [c+1]
    cur = list(A); rows = [tuple(cur)]
    for i in range(r-1, 0, -1):
        while cur[i] < B[i]:
            cur[i] += 1; rows.append(tuple(cur))
    for row in rows:
        assert all(row[t] < row[t+1] for t in range(r)) and row[0] == 0 and row[-1] == c+1
    d = len(rows); assert d == 1 + (r-1)*(c+1-T) - T, (d, r, c, T)
    if CONTROL: rows = [rows[0], rows[-1]]      # control: drop the intermediate rows
    return rows

def build(b, items, c=None):
    M = sum(s for s, _ in items); Bcap = M // b
    if c is None: c = 2*M + b + 1
    adj = []; 
    def new():
        adj.append([]); return len(adj)-1
    def edge(u, v): adj[u].append(v); adj[v].append(u)
    hubs = []
    for h in range(b):
        p = [new() for _ in range(c - Bcap)]
        for a, bb in zip(p, p[1:]): edge(a, bb)
        hubs.append(p)
    nextatt = [0]*b; k = 0; nblocks = 0
    pairs = sorted(set(tuple(sorted(e)) for _, e in items))
    for (u, v) in pairs:
        sizes = [s for s, e in items if tuple(sorted(e)) == (u, v)]
        S = {0}
        for a in sizes: S |= {x + a for x in S}
        rows = rows_for(S, c); k += len(rows); nblocks += len(rows)
        spine = []
        for row in rows:
            for i in range(len(row)-1):
                w = row[i+1] - row[i]; x = new(); spine.append(x); prev = x
                for _ in range(w-1):
                    y = new(); edge(prev, y); prev = y
        for a, bb in zip(spine, spine[1:]): edge(a, bb)
        edge(hubs[u][nextatt[u]], spine[0]); nextatt[u] += 1
        edge(hubs[v][nextatt[v]], spine[-1]); nextatt[v] += 1
        assert nextatt[u] <= c - Bcap and nextatt[v] <= c - Bcap
    return adj, c, k, len(pairs)

# ---------- an exact solver for graphs whose components have at most one cycle ----------
def tree_dp(adj, root, banned):
    """DP on the tree hanging at root, not entering 'banned' vertices.
    Returns (keep, dele): keep[s] = min deletions with root kept and root's component of size s
    inside this tree; dele = min deletions with root deleted."""
    order = []; parent = {root: None}; st = [root]
    while st:
        x = st.pop(); order.append(x)
        for y in adj[x]:
            if y in banned or y == parent[x]: continue
            assert y not in parent, 'not a tree'
            parent[y] = x; st.append(y)
    keep = {}; dele = {}
    for x in reversed(order):
        K = [INF]*(C+1); K[1] = 0; D = 1
        for y in adj[x]:
            if y in banned or y == parent[x]: continue
            Ky, Dy = keep[y], dele[y]
            D += min(Dy, min(Ky))
            N = [INF]*(C+1)
            for s in range(1, C+1):
                if K[s] >= INF: continue
                if K[s] + Dy < N[s]: N[s] = K[s] + Dy
                for t in range(1, C+1-s):
                    if Ky[t] < INF and K[s] + Ky[t] < N[s+t]: N[s+t] = K[s] + Ky[t]
            K = N
            del keep[y], dele[y]
        keep[x] = K; dele[x] = D
    return keep[root], dele[root]

def two_core(adj, comp):
    deg = {v: len(adj[v]) for v in comp}; alive = set(comp)
    st = [v for v in comp if deg[v] <= 1]
    while st:
        v = st.pop()
        if v not in alive: continue
        alive.discard(v)
        for w in adj[v]:
            if w in alive:
                deg[w] -= 1
                if deg[w] <= 1: st.append(w)
    return alive

def solve(adj, c):
    global C; C = c
    n = len(adj); seen = [False]*n; total = 0
    for s0 in range(n):
        if seen[s0]: continue
        comp = []; st = [s0]; seen[s0] = True
        while st:
            x = st.pop(); comp.append(x)
            for y in adj[x]:
                if not seen[y]: seen[y] = True; st.append(y)
        core = two_core(adj, comp)
        if not core:
            K, D = tree_dp(adj, comp[0], set()); total += min(D, min(K)); continue
        assert all(sum(1 for w in adj[v] if w in core) == 2 for v in core), 'fes > 1 in a component'
        # order the cycle
        start = next(iter(core)); cyc = [start]; prev = None; cur = start
        while True:
            nxt = [w for w in adj[cur] if w in core and w != prev]
            nxt = nxt[0] if prev is not None else nxt[0]
            if nxt == start: break
            cyc.append(nxt); prev, cur = cur, nxt
        assert len(cyc) == len(core)
        cs = set(cyc)
        KD = [tree_dp(adj, x, cs - {x}) for x in cyc]
        L = len(cyc)
        # case A: cyc[0] deleted; path DP over the rest
        dp = [INF]*(c+1); dp[0] = KD[0][1]
        for i in range(1, L):
            K, D = KD[i]; nd = [INF]*(c+1)
            m = min(dp)
            nd[0] = m + D
            for s in range(c+1):
                if dp[s] >= INF: continue
                for t in range(1, c+1-s):
                    if K[t] < INF and dp[s]+K[t] < nd[s+t]: nd[s+t] = dp[s]+K[t]
            dp = nd
        bestA = min(dp)
        # case B: cyc[0] kept.  phase0[p]: no deletion yet, prefix (containing cyc[0]) of size p.
        # phase1[f][s]: prefix frozen at f, open segment of size s; at the end the open segment
        # wraps around and joins the prefix, so f + s <= c is required there.
        K0 = KD[0][0]
        ph0 = [INF]*(c+1)
        for t in range(1, c+1): ph0[t] = K0[t]
        ph1 = [[INF]*(c+1) for _ in range(c+1)]
        for i in range(1, L):
            K, D = KD[i]
            n0 = [INF]*(c+1); n1 = [[INF]*(c+1) for _ in range(c+1)]
            for p in range(c+1):
                if ph0[p] >= INF: continue
                for t in range(1, c+1-p):
                    if K[t] < INF and ph0[p]+K[t] < n0[p+t]: n0[p+t] = ph0[p]+K[t]
                if ph0[p] + D < n1[p][0]: n1[p][0] = ph0[p] + D
            for f in range(c+1):
                row = ph1[f]; m = min(row)
                if m >= INF: continue
                if m + D < n1[f][0]: n1[f][0] = m + D
                for s in range(c+1):
                    if row[s] >= INF: continue
                    for t in range(1, c+1-s):
                        if K[t] < INF and row[s]+K[t] < n1[f][s+t]: n1[f][s+t] = row[s]+K[t]
            ph0, ph1 = n0, n1
        bestB = min([ph1[f][s] for f in range(c+1) for s in range(c+1) if f + s <= c] or [INF])
        total += min(bestA, bestB)
    return total

def rubp_yes(b, items):
    M = sum(s for s, _ in items)
    if M % b: return False
    B = M // b
    for choice in itertools.product(*[e for _, e in items]):
        load = [0]*b
        for (s, _), h in zip(items, choice): load[h] += s
        if all(x == B for x in load): return True
    return False

def fes(adj):
    n = len(adj); m = sum(len(a) for a in adj)//2
    seen = [False]*n; comps = 0
    for s in range(n):
        if seen[s]: continue
        comps += 1; st = [s]; seen[s] = True
        while st:
            x = st.pop()
            for y in adj[x]:
                if not seen[y]: seen[y] = True; st.append(y)
    return m - n + comps

if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1])); N = int(sys.argv[2]); MAXIT = int(sys.argv[3]); MAXSZ = int(sys.argv[4]); cyc = [0, 0]; nmax = 0
    CONTROL = len(sys.argv) > 6 and sys.argv[6] == 'control'
    stats = {'yes': 0, 'no': 0, 'mismatch': 0}; gaps = {}
    shapes = {2: [[(0, 1)]], 3: [[(0, 1), (1, 2), (0, 2)], [(0, 1), (1, 2)]],
              4: [[(0, 1), (1, 2), (2, 3), (0, 3)], [(0, 1), (0, 2), (0, 3)]]}
    done = 0
    while done < N:
        if len(sys.argv) > 5 and sys.argv[5] == 'cyc':      # cyclic instances: every pair of a cycle used
            b = rng.choice([3, 4]); shape = shapes[b][0]
            items = [(rng.randint(1, MAXSZ), e) for e in shape]
            items += [(rng.randint(1, MAXSZ), rng.choice(shape)) for _ in range(rng.randint(0, MAXIT - len(shape)))]
        else:
            b = rng.choice([2, 3, 3, 4]); shape = rng.choice(shapes[b])
            nit = rng.randint(1, MAXIT); items = [(rng.randint(1, MAXSZ), rng.choice(shape)) for _ in range(nit)]
        M = sum(s for s, _ in items)
        if M % b: continue
        adj, c, k, npairs = build(b, items)
        assert max(len(a) for a in adj) <= 3
        assert all(len(set(a)) == len(a) and i not in a for i, a in enumerate(adj))
        f = fes(adj); assert f <= npairs
        opt = solve(adj, c); nmax = max(nmax, len(adj))
        yes = rubp_yes(b, items)
        stats['yes' if yes else 'no'] += 1
        if f == 1: cyc[yes] += 1
        if (opt <= k) != yes: stats['mismatch'] += 1; print('MISMATCH', b, items, c, k, opt)
        gaps[(yes, opt - k)] = gaps.get((yes, opt - k), 0) + 1
        done += 1
    print('instances', done, stats, 'with a cycle (no, yes):', cyc, 'largest graph', nmax, 'opt-k by answer:', sorted(gaps.items()))
