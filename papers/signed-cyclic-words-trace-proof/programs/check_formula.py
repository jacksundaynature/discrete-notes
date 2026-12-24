"""Theorem A against an enumeration of all start words by the rule (1), for every final word and every number m of lost pairs.
Series in p,q are dictionaries {(J_plus,J_minus,m): coefficient}. Control: T_c with theta^(n+1)."""
import itertools
from collections import Counter, defaultdict
from check_stacks import final


def words(l, N):
    "start words with |sigma|<l and J_+ + J_- <= N"
    for s in itertools.product((1, -1), repeat=l):
        for tot in range(N + 1):
            for c in itertools.combinations(range(tot + l - 1), l - 1):
                b = (-1,) + c + (tot + l - 1,)
                e = [b[i + 1] - b[i] - 1 for i in range(l)]
                a = [x * (1 + 2 * y) for x, y in zip(s, e)]
                if abs(sum(a)) < l:
                    yield s, e, a


def mul(f, g, N):
    r = defaultdict(int)
    for (a, b, m), x in f.items():
        for (c, d, k), y in g.items():
            if a + b + c + d <= N:
                r[a + c, b + d, m + k] += x * y
    return r


def trace(w, N, shift=0):
    l = len(w)
    geo = {(i, i, 0): 1 for i in range(N // 2 + 1)}
    total = Counter()
    for n0 in range(N + l + 1):
        st = {n0: {(0, 0, 0): 1}}
        for x in range(l):
            c, c1 = w[x - 1], w[x]
            th = (1, 0) if c == 1 else (0, 1)
            new = {}

            def put(n, f):
                d = new.setdefault(n, defaultdict(int))
                for k, v in f.items():
                    d[k] += v
            for n, f in st.items():
                if c != c1:
                    k = n + shift
                    put(n, mul(f, {(th[0] * k, th[1] * k, 0): 1}, N))
                else:
                    g = mul(f, geo, N)
                    put(n, g)
                    put(n, mul(g, {th + (0,): 1}, N))
                    put(n + 1, g)
                    if n:
                        put(n - 1, mul(g, {th + (1,): 1, (th[0] + n, th[1] + n, 1): -1}, N))
            st = new
        for k, v in st.get(n0, {}).items():
            total[k] += v
    return {k: v for k, v in total.items() if v}


if __name__ == '__main__':
    for l, N in ((2, 8), (3, 7), (4, 6), (5, 5), (6, 4)):
        G = defaultdict(Counter)
        for s, e, a in words(l, N):
            w = final(a)
            ch = lambda y: sum(y[i] != y[i - 1] for i in range(l))
            G[w][sum(e[i] for i in range(l) if s[i] == 1), sum(e[i] for i in range(l) if s[i] == -1), (ch(s) - ch(w)) // 2] += 1
        finals = [w for w in itertools.product((1, -1), repeat=l) if len(set(w)) == 2]
        good = sum(dict(G[w]) == trace(w, N) for w in finals)
        ctrl = sum(dict(G[w]) == trace(w, N, 1) for w in finals)
        print('length', l, 'J <=', N, 'start words', sum(sum(g.values()) for g in G.values()), 'largest m', max(k[2] for g in G.values() for k in g),
              'final words', len(finals), 'equal', good, 'control equal', ctrl)
