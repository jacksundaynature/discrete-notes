#!/usr/bin/env python3
"""Exact checks (rational numbers) that share no code with search.cpp.
The law of greedy is computed from the first-vertex recurrence, not from clocks.
usage: exact.py census N | winners FILE | lemmas | structured"""
import sys, random
from fractions import Fraction as F
from functools import lru_cache
sys.setrecursionlimit(10000)

def law(adj):
    """dict: maximal independent set (bit mask) -> probability, by the first-vertex recurrence on components"""
    n = len(adj); clo = [adj[x] | 1 << x for x in range(n)]
    def comps(S):
        out = []
        while S:
            c = S & -S; f = c
            while f:
                x = (f & -f).bit_length() - 1; f &= f - 1
                new = adj[x] & S & ~c; c |= new; f |= new
            out.append(c); S &= ~c
        return out
    memo = {}
    def conn(S):                       # S connected
        if S in memo: return memo[S]
        r = {}; m = bin(S).count('1'); T = S
        while T:
            x = (T & -T).bit_length() - 1; T &= T - 1
            for I, p in allsets(S & ~clo[x]).items(): r[I | 1 << x] = r.get(I | 1 << x, 0) + p
        r = {I: p / m for I, p in r.items()}
        memo[S] = r; return r
    def allsets(S):
        r = {0: F(1)}
        for c in comps(S):
            d = conn(c); r = {I | J: p * q for I, p in r.items() for J, q in d.items()}
        return r
    return allsets((1 << n) - 1)

def bias(adj):
    d = law(adj); u = F(1, len(d)); return sum(abs(p - u) for p in d.values()) / 2

def from_edges(n, E):
    a = [0] * n
    for x, y in E: a[x] |= 1 << y; a[y] |= 1 << x
    return a
def from_levels(L):
    st = {}; E = []
    for i, l in enumerate(L):
        if l: E.append((st[l - 1], i))
        st[l] = i
    return from_edges(len(L), E)

def spider_edges(k, l, c, nxt):
    E = []
    for _ in range(l): E.append((c, nxt)); nxt += 1
    for _ in range(k): E += [(c, nxt), (nxt, nxt + 1)]; nxt += 2
    return E, nxt
def spider(k, l):
    E, n = spider_edges(k, l, 0, 1); return from_edges(n, E)
def glued(sp):
    """spiders T(k,l), (k,l) in sp, glued at one common leaf (vertex 0)"""
    E = []; n = 1
    for k, l in sp:
        c = n; e, n = spider_edges(k, l - 1, c, n + 1); E += [(0, c)] + e
    return from_edges(n, E)

def spider_bias(k, l):
    """formula (3) of the paper, l >= 1"""
    N = 2 ** k; u = F(1, N + 1); pc = F(0); b = F(0); c = 1
    for j in range(k + 1):
        q = F(1, l + 2 * j + 1); pc += F(c, N) * q; b += F(c, N) * abs(q - u); c = c * (k - j) // (j + 1)
    return (b + abs(pc - u)) / 2

def canon(adj):
    n = len(adj); nb = [[y for y in range(n) if adj[x] >> y & 1] for x in range(n)]
    def code(x, p): return '(' + ''.join(sorted(code(y, x) for y in nb[x] if y != p)) + ')'
    deg = [len(v) for v in nb]; left = set(range(n)); leaves = [x for x in left if deg[x] <= 1]
    while len(left) > 2:
        new = []
        for x in leaves:
            left.discard(x)
            for y in nb[x]:
                if y in left:
                    deg[y] -= 1
                    if deg[y] == 1: new.append(y)
        leaves = new
    return min(code(x, -1) for x in left)

def census(N):
    level = {canon(from_edges(2, [(0, 1)])): from_edges(2, [(0, 1)])}
    for n in range(3, N + 1):
        new = {}
        for a in level.values():
            for x in range(n - 1):
                b = a + [1 << x]; b[x] |= 1 << (n - 1); new.setdefault(canon(b), b)
        level = new
        best = None; who = []
        for c, a in level.items():
            b = bias(a)
            if best is None or b < best: best, who = b, [c]
            elif b == best: who.append(c)
        sp = {canon(spider(k, n - 1 - 2 * k)): k for k in range(0, (n - 1) // 2 + 1)}
        print(f"n={n} trees={len(level)} least={best} = {float(best):.12f} attained by {len(who)} tree(s):",
              ', '.join(f"T({sp[w]},{n-1-2*sp[w]})" if w in sp else w for w in who), flush=True)

def winners(f):
    for line in open(f):
        w = line.split()
        if line.startswith('n='): print(w[0], end=' ')
        elif 'levels' in line:
            L = list(map(int, w[w.index('levels') + 1:])); b = bias(from_levels(L))
            n = len(L); best = min((spider_bias(k, n - 1 - 2 * k), k) for k in range(1, n // 2) if n - 1 - 2 * k >= 1)
            assert abs(float(b) - float(w[0])) < 1e-9
            c = canon(from_levels(L)); k = best[1]
            print(f"exact {b} = {float(b):.12f}; best mixed spider T({k},{n-1-2*k}) has {best[0]} = {float(best[0]):.12f};",
                  'the tree is this spider' if c == canon(spider(k, n - 1 - 2 * k)) else 'the tree is NOT a mixed spider', flush=True)

def random_tree(n): return from_edges(n, [(random.randrange(i), i) for i in range(1, n)])

def lemmas():
    random.seed(1)
    # spider formula and bound of Lemma 1
    for k in range(1, 5):
        for l in range(1, 9): assert spider_bias(k, l) == bias(spider(k, l))
    for k in range(1, 11):
        for r in range(0, 60):
            b = spider_bias(k, 2 ** k - k + r); assert float(b) <= 2 * (k ** .5 + r) / 4 ** k + 1e-15
    print('spider formula: compared with the recurrence for k<=4, l<=8; bound of Lemma 1 holds for k<=10, r<60')
    # gluing lemma
    for sp in [((2, 2), (2, 2)), ((2, 3), (1, 2)), ((2, 2), (3, 3)), ((1, 2), (1, 3), (2, 2)), ((2, 3), (2, 2), (1, 2)), ((3, 5), (2, 2))]:
        lhs = bias(glued(sp)); s = sum(spider_bias(k, l) for k, l in sp)
        add = 2 * sum(F(1, a[1] ** 2 * b[1]) for i, a in enumerate(sp) for j, b in enumerate(sp) if i != j)
        d = law(glued(sp)); m = 1
        for k, l in sp: m *= 2 ** k + 1
        assert len(d) == m and lhs <= s + add
        print('gluing', sp, 'sets', m, 'bias', float(lhs), '<= sum', float(s), '+', float(add))
    # identity (2): pendant arm z-u-v
    cnt = 0
    for _ in range(300):
        n = random.randrange(2, 8); a = random_tree(n); z = random.randrange(n); u, v = n, n + 1
        b = a + [1 << z | 1 << v, 1 << u]; b[z] |= 1 << u
        d = law(b); Nz = a[z]
        B = sum(p for I, p in d.items() if I >> u & 1 and I & Nz); A = sum(p for I, p in d.items() if I >> v & 1 and not I >> z & 1)
        assert sum(1 for I in d if I >> u & 1 and I & Nz) == sum(1 for I in d if I >> v & 1 and not I >> z & 1)
        # right side by listing the orders of the n-1 other vertices and the place of z, u, v
        from itertools import permutations
        oth = [x for x in range(n) if x != z]
        if n > 6: continue
        tot = F(0); cntp = 0
        for pi in permutations(oth):
            cntp += 1; J = 0; tau = None
            for i, x in enumerate(pi):
                if not a[x] & J:
                    J |= 1 << x
                    if Nz >> x & 1 and tau is None: tau = i
            if tau is None: continue
            # z falls before pi[tau], u before v and before z: integrate over the place of z
            m = len(pi)
            # density: z has exactly i of the m others before it: P = int C(m,i) t^i (1-t)^(m-i) (t-t^2/2) dt
            from math import comb, factorial as f
            for i in range(tau + 1):
                beta = lambda p, q: F(f(p) * f(q), f(p + q + 1))
                tot += comb(m, i) * (beta(i + 1, m - i) - beta(i + 2, m - i) / 2)
        tot /= cntp; assert tot == B - A, (tot, B - A); cnt += 1
    print('identity (2) checked exactly on', cnt, 'random trees')
    print('least biases of P4 and of stars:', bias(from_edges(4, [(0, 1), (1, 2), (2, 3)])), [str(bias(from_edges(a + 1, [(0, i) for i in range(1, a + 1)]))) for a in range(2, 6)])

def structured():
    """statements of Sections 5 to 7 on random trees made of centres, single vertices and K2s"""
    random.seed(2); done = 0; pairs = 0
    while done < 400:
        M = random.choice([1, 2, 2, 3]); E = []; n = 0; cen = []; pieces2 = []; spots = []
        # the first centre is the last one removed in the paper; every later centre hangs on an earlier part by one edge
        for i in range(M):
            c = n; n += 1; a = random.choice([3, 3, 4]); k = random.choice([1, 2] if M < 3 else [1, 1, 2])
            at = None
            if i: at = random.choice(spots); E.append((c, at))
            own = []; arms = []
            for _ in range(a): E.append((c, n)); own.append(n); n += 1
            for _ in range(k): E += [(c, n), (n, n + 1)]; arms.append((n, n + 1)); n += 2
            cen.append(dict(c=c, a=a, k=k, own=own, arms=arms, at=at)); pieces2 += arms
            spots += [c] + own + [x for e in arms for x in e] + [x for e in arms for x in e[1:]]
        if n > 21: continue
        adj = from_edges(n, E); d = law(adj); C = sum(1 << c['c'] for c in cen); u = F(1, len(d)); b = bias(adj)
        G = {}; U = {}
        for I, p in d.items(): G[I & C] = G.get(I & C, 0) + p; U[I & C] = U.get(I & C, 0) + u
        tau = sum(F(1, c['a']) for c in cen); assert 1 - G[0] <= tau
        K2 = pieces2; lone = [x for c in cen for x in c['own']]
        for c in cen:
            x = 1 << c['c']; kh = sum(1 for e in K2 if any(adj[c['c']] >> y & 1 for y in e)); lh = sum(1 for y in lone if adj[c['c']] >> y & 1)
            assert U[x] == U[0] / 2 ** kh
            beta = F(0); m = 1
            for j in range(kh + 1): beta += F(m, 2 ** kh) / (lh + 2 * j + 1); m = m * (kh - j) // (j + 1)
            assert 0 <= beta - G[x] <= tau / c['a']
        g = {I: p * 2 ** len(K2) for I, p in d.items() if not I & C}; assert len(g) == 2 ** len(K2)
        for c in cen:
            for (up, v) in c['arms']:
                D = (sum(p for I, p in g.items() if I >> up & 1) - sum(p for I, p in g.items() if I >> v & 1)) / 2 ** len(K2)
                Y = [x for x in cen if adj[v] >> x['c'] & 1]; N = c['a'] + c['k']
                assert abs(D) <= 2 * b
                assert D >= (1 - tau) / ((N + 1) * (N + 3)) - sum(F(1, (x['a'] + 1) * (x['a'] + 3)) for x in Y)
                for x in Y:
                    S = 1 << c['c'] | 1 << x['c']; pairs += 1
                    assert G[S] <= F(1, (c['a'] + 1) * (x['a'] + 1)) and U[S] == U[1 << c['c']] / 2 ** x['k'] and U[1 << x['c']] == U[0] / 2 ** (x['k'] + 1)
        for i, e in enumerate(K2):
            for f in K2[:i]:
                near = lambda e: [x for x in cen if any(adj[x['c']] >> y & 1 for y in e)]
                com = [x for x in near(e) if x in near(f)]; assert len(com) <= 1
                bd = sum(F(4, x['a'] ** 3) for x in com) + 2 * sum(F(1, x['a'] ** 2) for x in near(e)) * sum(F(1, x['a'] ** 2) for x in near(f))
                val = {}
                for I, q in g.items():
                    r = I & ~(1 << e[0] | 1 << e[1] | 1 << f[0] | 1 << f[1]); sg = (1 if I >> e[0] & 1 else -1) * (1 if I >> f[0] & 1 else -1); val[r] = val.get(r, 0) + sg * q / 4
                assert all(abs(x) <= bd for x in val.values())
        done += 1
    print('Lemmas 4, 5, 7, 8: exact inequalities hold on', done, 'random trees with up to 21 vertices,', pairs, 'pairs of centres at a common K2')

if __name__ == '__main__':
    if sys.argv[1] == 'census': census(int(sys.argv[2]))
    elif sys.argv[1] == 'winners': winners(sys.argv[2])
    elif sys.argv[1] == 'structured': structured()
    else: lemmas()
