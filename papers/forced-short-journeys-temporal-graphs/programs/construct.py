# Builds the temporal graphs of the proofs and checks them from the definitions.
#   construct.py uniform NMAX : Theorem 3, all k and several S, snapshots of diameter exactly k
#   construct.py average NMAX : Theorem 2, random S and D
#   construct.py threshold    : Corollary 4, the longest sequences that avoid journeys of at most b edges
# Every snapshot is checked to be a spanning tree with distance(u,v) = diameter = the prescribed length,
# and the shortest strict journey is computed by the definition (one edge per time step).
import sys, random
from collections import Counter

def schedule(J, B, K):
    "rounds >= 1 for the cells of [J]x[B], strictly increasing in both coordinates, at most K cells per round"
    if min(J, B) <= K:
        return {(j, p): j+p-1 for j in range(1, J+1) for p in range(1, B+1)}   # anti-diagonals
    assert K >= 1
    t, mid = {}, []
    for e in range(2, J+B+1):
        diag = [(e-p, p) for p in range(max(1, e-J), min(B, e-1)+1)]
        if e-1 < K: r = e-1
        elif J+B+1-e < K: r = -(J+B+1-e)          # last K-1 diagonals, counted from the end
        else: mid += diag; continue
        for x in diag: t[x] = r
    for i, x in enumerate(mid): t[x] = K+i//K
    M = K-1 + -(-len(mid)//K) + K-1
    assert M == -(-J*B//K)+K-1
    return {x: (r if r > 0 else M+1+r) for x, r in t.items()}

def check_schedule(t, J, B, K, M):
    c = Counter(t.values())
    assert len(t) == J*B and all(1 <= r <= M for r in t.values()) and all(v <= K for v in c.values())
    for (j, p), r in t.items():
        assert (j == J or t[j+1, p] > r) and (p == B or t[j, p+1] > r)

def instance(n, b, d, tau):
    "proof of Theorem 1, (b) => (c); d[1..S] lengths, tau: cells -> rounds 2..S-1. Vertices 0=u, 1=v."
    S = len(d)-1; N = n-2
    lev = {w: b for w in range(2, n)}             # min(b, hops)
    by = {}
    for (j, p), r in tau.items(): by.setdefault(r, []).append((j, p))
    snaps = []
    for t in range(1, S+1):
        need = {b}
        for j, p in by.get(t, []):
            if (t-1) - sum(x <= p for x in lev.values()) < j: need.add(p)
        assert len(need) <= d[t]-1
        path = []
        for p in need: path.append(next(w for w in lev if lev[w] == p))
        rest = [w for w in lev if w not in path]; random.shuffle(rest)
        path += rest[:d[t]-1-len(path)]; path.sort(key=lambda w: lev[w])
        full = [0]+path+[1]; E = list(zip(full, full[1:]))
        for w in lev:
            if w not in path: E.append((w, next(y for y in path if lev[y] >= lev[w])))
        snaps.append(E)
        old = dict(lev); prev = 0
        for w in path: lev[w] = min(old[w], prev+1); prev = old[w]
    return snaps

def bfs(adj, s):
    dist = {s: 0}; q = [s]
    for x in q:
        for y in adj[x]:
            if y not in dist: dist[y] = dist[x]+1; q.append(y)
    return dist

def verify(n, d, snaps):
    "returns the number of edges of a shortest strict journey from 0 to 1 (None if there is none)"
    INF = 10**9; h = [INF]*n; h[0] = 0
    for t, E in enumerate(snaps, 1):
        assert len(E) == n-1
        adj = [[] for _ in range(n)]
        for x, y in E: adj[x].append(y); adj[y].append(x)
        D = [bfs(adj, s) for s in range(n)]
        assert all(len(x) == n for x in D) and D[0][1] == d[t] == max(max(x.values()) for x in D)
        h = [min([h[w]]+[h[x]+1 for x in adj[w]]) for w in range(n)]
    return h[1] if h[1] < INF else None

def avoid(n, S, b, d, K=None):
    J, B = S-n+2, b-1
    tau = {}
    if J > 0 and B > 0:
        t = schedule(J, B, K if K is not None else min(J, B)); check_schedule(t, J, B, K if K is not None else min(J, B), S-2)
        tau = {x: r+1 for x, r in t.items()}
    return verify(n, d, instance(n, b, d, tau))

mode = sys.argv[1]; random.seed(1)
if mode == 'uniform':
    cnt = 0
    for n in range(3, int(sys.argv[2])+1):
        for k in range(2, n):
            for S in sorted({n-1, n, n+1, n+k, 2*n-1, 2*n, 3*n+1, n-2+k, random.randint(n-1, 4*n)}):
                L = min(n-1, (k-2)*(S-k+1)//(S-n+2)+2)
                assert avoid(n, S, L-1, [None]+[k]*S, k-2) == L, (n, k, S); cnt += 1
    print('uniform: %d triples (n,k,S), n <= %s: snapshots of diameter k, shortest journey as in Theorem 3' % (cnt, sys.argv[2]))
if mode == 'average':
    cnt = 0
    for n in range(3, int(sys.argv[2])+1):
        for _ in range(25):
            S = random.randint(n-1, 4*n); hi = S*(n-1)
            D = random.randint(2*S, min(hi, random.choice([3*S, 4*S, hi])))
            J = S-n+2; L = min(n-1, (D-2*S)//J+2); b = L-1
            d = [None]+[2]*S
            for j in range(1, J+1):
                for p in range(1, b): d[j+p] += 1
            assert sum(d[1:]) <= D and max(d[1:]) <= n-1
            extra = D-sum(d[1:])
            while extra:
                t = random.randint(1, S)
                if d[t] < n-1:
                    x = random.randint(1, min(extra, n-1-d[t])); d[t] += x; extra -= x
            assert avoid(n, S, b, d) == L, (n, S, D); cnt += 1
    print('average: %d random triples (n,S,D), n <= %s: shortest journey as in Theorem 2' % (cnt, sys.argv[2]))
if mode == 'threshold':
    cnt = gap = 0
    for n in range(5, 23):
        for b in range(3, n-1):
            for k in range(3, b+1):
                T = n-1+(n-k-1)*(k-2)//(b-k+1)
                q, r = divmod(n-k-1, b-k+1)
                if T <= 70:
                    h = avoid(n, T-1, b, [None]+[k]*(T-1), k-2)
                    assert h is None or h > b, (n, k, b); cnt += 1
                assert T == (n-k-1)*(b-1)//(b-k+1)+k                       # upper bound of the source
                assert T-(q*(b-1)+r+k) == r*(k-2)//(b-k+1); gap += r*(k-2)//(b-k+1) > 0
                for S in (T-1, T):                                         # Corollary 4 against Theorem 3
                    assert (min(n-1, (k-2)*(S-k+1)//(S-n+2)+2) <= b) == (S == T)
    print('threshold: %d triples (n,k,b), n <= 22, T <= 70: T-1 steps without a journey of at most b edges' % cnt)
    print('threshold: the lower bound of the source is not sharp for %d triples with n <= 22' % gap)
if mode == 'example':
    n, k, b, S = 8, 4, 5, 9
    random.seed(0)
    t = schedule(S-n+2, b-1, k-2); d = [None]+[k]*S
    snaps = instance(n, b, d, {x: r+1 for x, r in t.items()})
    print('cells (j,p) per round:', {r: sorted(x for x in t if t[x]+1 == r) for r in range(2, S)})
    name = ['u', 'v', 'A', 'B', 'C', 'D', 'E', 'F']; h = [0]+[99]*(n-1)
    for s, E in enumerate(snaps, 1):
        h = [min([h[w]]+[h[x+y-w]+1 for x, y in E if w in (x, y)]) for w in range(n)]
        print('step %d: path %s; leaves %s; hops %s' % (s, '-'.join([name[x] for x, y in E[:k]]+['v']),
              ' '.join(name[w]+'~'+name[y] for w, y in E[k:]), ' '.join(name[w]+('-' if h[w] == 99 else str(h[w])) for w in range(1, n))))
    print('shortest strict journey from u to v after step %d: %s edges' % (S, verify(n, d, snaps)))
