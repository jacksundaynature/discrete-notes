"""LinkStones on graphs: brute force compared with the rules of the paper. Only the standard library is used."""
import itertools, random, sys
sys.setrecursionlimit(10**6)

def brute(n, adj):
    """the winning openings, from the rules of the game alone"""
    A = [sum(1 << w for w in adj[v]) for v in range(n)]; memo = {}
    def N(S):                       # S occupied, not empty: does the player to move win?
        if S in memo: return memo[S]
        B = 0
        for v in range(n):
            if S >> v & 1: B |= A[v]
        B &= ~S; X = B; r = False
        while X and not r:
            r = not N(S | X); X = (X - 1) & B
        memo[S] = r; return r
    return [v for v in range(n) if not N(1 << v)]

def blocks(n, adj):
    """vertex sets of the blocks: classes of edges, two edges at y are joined if a path avoids y"""
    num = {}; low = {}; st = []; out = []
    def dfs(v, p):
        num[v] = low[v] = len(num)
        for w in adj[v]:
            if w == p: continue
            if w not in num:
                st.append((v, w)); dfs(w, v); low[v] = min(low[v], low[w])
                if low[w] >= num[v]:
                    b = set()
                    while True:
                        e = st.pop(); b |= set(e)
                        if e == (v, w): break
                    out.append(frozenset(b))
            elif num[w] < num[v]: st.append((v, w)); low[v] = min(low[v], num[w])
    dfs(0, -1); return out

def path_P(t, three=3):             # Lemma 4
    if 1 not in t: return len(t) % three == 0
    return t.index(1) % 2 == 0 and t[::-1].index(1) % 2 == 0

def block_game_P(b, v, T, adj):     # Lemma 3, for any block, by search
    memo = {}
    def P(S):
        if S in memo: return memo[S]
        free = [y for y in b - S if y not in T and adj[y] & S]; r = True
        for k in range(1, len(free) + 1):
            for X in itertools.combinations(free, k):
                if P(S | set(X)): r = False; break
            if not r: break
        memo[S] = r; return r
    return P(frozenset([v]))

searched = [0]                      # number of calls of the search in block_game_P

def rules(n, adj, special, three=3):
    bl = blocks(n, adj); at = [[b for b in bl if v in b] for v in range(n)]; memo = {}
    def poison(y, b): return any(isN(y, c) for c in at[y] if c != b)
    def isN(v, b):
        if (v, b) in memo: return memo[v, b]
        T = {y for y in b if y != v and poison(y, b)}; m = len(b); deg = [len(adj[y] & b) for y in b]
        if special and m == 2: P = len(T) == 1
        elif special and m > 3 and all(d == m - 1 for d in deg): P = len(T) == m - 1
        elif special and all(d == 2 for d in deg):
            t = []; prev = v; x = min(adj[v] & b)
            while x != v: t.append(int(x in T)); prev, x = x, next(z for z in adj[x] & b if z != prev)
            P = path_P(t, three)
        else: P = block_game_P(b, v, T, adj); searched[0] += 1
        memo[v, b] = not P; return not P
    return [v for v in range(n) if not any(isN(v, b) for b in at[v])]

def empty(n): return [set() for _ in range(n)]
def edge(adj, a, b): adj[a].add(b); adj[b].add(a)

def random_graph(n, kinds):
    adj = empty(n); used = 1
    while used < n:
        kind = random.choice(kinds); v = random.randrange(used); m = random.randrange(3, 8) if kind != 'edge' else 2
        if used + m - 1 > n: kind, m = 'edge', 2
        c = [v] + list(range(used, used + m - 1)); used += m - 1
        if kind == 'edge': edge(adj, *c)
        if kind in ('cycle', 'chords'): [edge(adj, c[i], c[(i + 1) % m]) for i in range(m)]
        if kind == 'chords': [edge(adj, *random.sample(c, 2)) for _ in range(2)]
        if kind == 'clique': [edge(adj, a, b) for a, b in itertools.combinations(c, 2)]
    return adj

def matching(vs, adj):              # perfect matching of the forest induced by vs
    vs = set(vs)
    while vs:
        l = next((v for v in vs if len(adj[v] & vs) <= 1), None)
        if l is None or not adj[l] & vs: return False
        vs -= {l, next(iter(adj[l] & vs))}
    return True

def unicyclic_second(n, adj):       # Theorem 7
    C = next(b for b in blocks(n, adj) if len(b) > 2); v0 = min(C); order = [v0]; prev = v0; x = min(adj[v0] & C)
    while x != v0: order.append(x); prev, x = x, next(z for z in adj[x] & C if z != prev)
    w = []
    for v in order:
        T = {v}; st = [v]
        while st:
            a = st.pop()
            for z in adj[a]:
                if z not in T and z not in C: T.add(z); st.append(z)
        if matching(T, adj): w.append(1)
        elif matching(T - {v}, adj): w.append(0)
        else: return False
    L = len(w); k = sum(w)
    if k == 0: return L % 3 != 1
    if k == 1: return L % 6 == 1
    i = w.index(1); w = w[i:] + w[:i]
    return all(len(r) % 2 == 0 for r in ''.join(map(str, w)).split('1'))

if __name__ == '__main__':
    random.seed(20261226); ok = True
    cnt = 0
    for n in range(1, 7):
        E = list(itertools.combinations(range(n), 2))
        for m in range(1 << len(E)):
            adj = empty(n); [edge(adj, *E[i]) for i in range(len(E)) if m >> i & 1]
            seen = {0}; st = [0]
            while st:
                for w in adj[st.pop()] - seen: seen.add(w); st.append(w)
            if len(seen) < n: continue
            cnt += 1; assert brute(n, adj) == rules(n, adj, False)
    print('Lemma 3 (any block): all', cnt, 'connected labelled graphs with at most 6 vertices agree')
    for name, kinds, N in (('cacti', ['edge', 'cycle'], 4000), ('blocks edge, cycle, complete', ['edge', 'cycle', 'clique'], 3000), ('blocks with chords', ['edge', 'cycle', 'chords', 'clique'], 1500)):
        two = sec = used = 0
        for _ in range(N):
            n = random.randrange(1, 14); adj = random_graph(n, kinds); c = searched[0]; a = brute(n, adj); assert a == rules(n, adj, True)
            two += n > 1 and sum(len(b) > 2 for b in blocks(n, adj)) > 1; sec += not a; used += searched[0] > c
        print(f'{name}: {N} random graphs with at most 13 vertices agree; {two} with two or more blocks that are not edges; block game solved by search for {used}; second player wins {sec}')
    sec = 0
    for _ in range(3000):
        n = random.randrange(1, 15); adj = empty(n)
        for v in range(1, n): edge(adj, v, random.randrange(max(0, v - 3), v))
        a = not brute(n, adj); assert a == matching(range(n), adj); sec += a
    print('trees: 3000 random trees with at most 14 vertices agree with the perfect matching condition; second player wins', sec)
    cases = [0, 0, 0]; bad = 0; tot = 0
    for _ in range(12000):
        L = random.randrange(3, 9); p = random.choice([.2, .5, .8]); adj = empty(L); [edge(adj, i, (i + 1) % L) for i in range(L)]
        def new(v): adj.append(set()); edge(adj, v, len(adj) - 1); return len(adj) - 1
        for v in range(L):
            if random.random() < p and len(adj) < 14: new(v)
        while len(adj) < 13 and random.random() < .6: v = random.randrange(len(adj)); u = new(v); (random.random() < .8) and new(u)
        n = len(adj); assert n <= 14; a = not brute(n, adj); assert a == unicyclic_second(n, adj); tot += a
    print('graphs with one cycle: 12000 random graphs with at most 14 vertices agree with Theorem 7; second player wins', tot)
    w = {}
    for L in range(3, 10):
        for t in itertools.product((0, 1), repeat=L):
            adj = empty(L); [edge(adj, i, (i + 1) % L) for i in range(L)]
            for v in range(L):
                if t[v]: adj.append(set()); edge(adj, v, len(adj) - 1)
            n = len(adj); g = unicyclic_second(n, adj)
            assert g == (not rules(n, adj, True))
            if n <= 14: assert g == (not brute(n, adj))
            if g: w[min(sum(t), 2)] = w.get(min(sum(t), 2), 0) + 1
    print('cycles of length 3 to 9 with a leaf at any set of vertices: Theorem 7 agrees; second player wins with 0, 1, more leaves:', [w.get(i, 0) for i in (0, 1, 2)])
    bad = 0
    for _ in range(500):
        n = random.randrange(1, 14); adj = random_graph(n, ['edge', 'cycle']); bad += brute(n, adj) != rules(n, adj, True, three=2)
    print('control, wrong rule (2 instead of 3) for paths without poison:', bad, 'of 500 cacti differ'); assert bad
    print('ALL OK')
