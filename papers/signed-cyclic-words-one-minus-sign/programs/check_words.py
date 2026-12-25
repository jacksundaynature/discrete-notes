"""Checks for paper.md, version 2: Theorem 1 (start words and words in t,D,E with marks), Lemma 2, Theorem 3, Corollaries 4 and 5, Lemma 6, Corollary 7."""
import itertools
from collections import Counter, defaultdict
from math import comb, factorial


# ---------- start words, by the rule (1.1) itself
def compositions(k, n):
    if n == 1:
        yield (k,)
        return
    for a in range(k + 1):
        for r in compositions(k - a, n - 1):
            yield (a,) + r


def final_tokens(s, e):
    "signs of the tokens at the end: the entry at place n after T steps belongs to the token n+T"
    l = len(s)
    u = [x * (1 + 2 * y) for x, y in zip(s, e)]
    T = 0
    while any(abs(x) > 1 for x in u):
        g = [1 if x > 0 else -1 for x in u]
        u = [u[i] + g[(i + 1) % l] - g[i] for i in range(l)]
        T += 1
    return tuple(u[(x - T) % l] for x in range(l))


def start_words(l, d, j):
    "all start words with the final word -+...+, d+1 signs -, J_-=j (then J_+=j+d)"
    w = (-1,) + (1,) * (l - 1)
    for mi in itertools.combinations(range(l), d + 1):
        s = tuple(-1 if i in mi else 1 for i in range(l))
        pl = [i for i in range(l) if s[i] > 0]
        for a in compositions(j + d, len(pl)):
            for b in compositions(j, d + 1):
                e = [0] * l
                for i, x in zip(pl, a):
                    e[i] = x
                for i, x in zip(mi, b):
                    e[i] = x
                if final_tokens(s, e) == w:
                    yield s, tuple(e)


# ---------- the weights W_{c,m}
def weights(c, K):
    "m -> coefficients up to t^K of W_{c,m}: letters of c are steps, D=1+uB, E=1+A"
    tot = defaultdict(lambda: [0] * (K + 1))
    for n0 in range(K + 1):
        st = {(n0, 0): Counter({n0: 1})}
        for x in c:
            new = {}
            for (n, m), f in st.items():
                new.setdefault((n, m), Counter()).update(f)
                if x == 'E':
                    new.setdefault((n + 1, m), Counter()).update(f)
                elif n:
                    g = new.setdefault((n - 1, m + 1), Counter())
                    g.update(f)
                    for a, v in f.items():
                        if a + n <= K:
                            g[a + n] -= v
            st = new
        for (n, m), f in st.items():
            if n == n0:
                for a, v in f.items():
                    if a <= K:
                        tot[m][a] += v
    for m in tot:
        for _ in c:
            for i in range(1, K + 1):
                tot[m][i] += tot[m][i - 1]
    return dict(tot)


# ---------- polynomials in t and Lemma 2
def add(a, b, s=0):
    r = list(a) + [0] * max(0, len(b) + s - len(a))
    for i, x in enumerate(b):
        r[i + s] += x
    return r


def mul(a, b):
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            r[i + j] += x * y
    return r


def strip(a):
    a = list(a)
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


def heights(pi):
    h, r = 0, []
    for x in pi:
        if x == 'D':
            r.append(h)
            h -= 1
        else:
            h += 1
    return r


def N(pi):
    "N_pi by the recursion (3.1) in the order of the proof; the bounds of r are checked"
    b = heights(pi)
    C, k = {0: [1]}, 0
    for x in sorted(x for x in b if x > 0) + sorted((x for x in b if x <= 0), reverse=True):
        new = {}
        for i, c in C.items():
            r = x - i + k
            assert 0 <= r <= k + 1 and 0 <= i <= k
            if r:
                new[i + 1] = add(new.get(i + 1, [0]), mul(c, [1] * r))
            if k + 1 - r:
                new[i] = add(new.get(i, [0]), mul(c, [1] * (k + 1 - r)), r)
        C, k = new, k + 1
    out = [0]
    for i, c in C.items():
        out = add(out, c, k - i)
    return strip(out)


def product(pi, n):
    "prod [n+b_i] as a polynomial in t"
    f = [1]
    if any(n + b == 0 for b in heights(pi)):
        return [0]
    for b in heights(pi):
        assert n + b > 0
        f = mul(f, [1] * (n + b))
    return f


def hits(pi):
    "coefficients H_h(t) of z^h, h<=m+2, of (sum_n z^n prod [n+b_i]) * prod_{k<=m} (1-z t^k)"
    m = len(pi) // 2
    S = [product(pi, n) for n in range(m + 3)]
    for k in range(m + 1):
        S = [add(S[h], [-x for x in S[h - 1]], k) if h else S[0] for h in range(m + 3)]
    return [strip(x) for x in S]


def words(m):
    return [''.join('D' if i in p else 'E' for i in range(2 * m)) for p in itertools.combinations(range(2 * m), m)]


def ballot(m):
    return [w for w in words(m) if all(w[:i].count('D') >= w[:i].count('E') for i in range(2 * m + 1))]


# ---------- Theorem 1
def encode(s, e):
    "m and the list of all words of Omega_m that the choices of the first run R_1 give"
    l, good, runs = len(s), [], 0
    for a in range(l):
        if not (s[a] < 0 and s[a - 1] > 0):
            continue
        runs += 1
        S, X = s[a:] + s[:a], e[a:] + e[:a]
        low, up = [], []
        for i in range(l):
            nxt = S[i + 1] if i + 1 < l else None
            if S[i] < 0:
                low += ['t'] * X[i] + ['D' if nxt == -1 else 'D*']
            else:
                up += ['x'] * X[i] + ['E' if nxt == 1 else 'E*']
        assert low.pop() == 'D*' and up.pop() == 'E*' and len(low) == up.count('x')
        q = iter(low)
        W = [next(q) if c == 'x' else c for c in up]
        h, ok = 0, True
        for c in W:
            h += (c == 'D*') - (c == 'E*')
            ok &= h >= 0
        if ok:
            good.append(tuple(W))
    return runs - 1, good


# ---------- the parking rule and the statistic
def park(pi0, x, right=False, order=None):
    "the place of T in the circular word E pi0; x: labels of the letters D from left to right (right: control, order: order of the D)"
    c = 'E' + pi0
    n, free = len(c), {i for i in range(len(c)) if c[i] == 'E'}
    Ds = [i for i in range(n) if c[i] == 'D']
    for i in order or range(len(Ds)):
        k, p = x[i] % len(free), Ds[i]
        while True:
            p = (p + (1 if right else -1)) % n
            if p in free:
                if k == 0:
                    break
                k -= 1
        free.remove(p)
    return free.pop()


def read(pi0, T):
    "the circular word E pi0, read after its letter with the place T"
    c = 'E' + pi0
    return (c[T:] + c[:T])[1:]


def gaps(W):
    "the letters without t, and the numbers of letters t before, between and after them"
    g, let = [0], []
    for c in W:
        if c == 't':
            g[-1] += 1
        else:
            let.append(c)
            g.append(0)
    return let, g


def put(let, pi):
    "the marked letters replaced by pi"
    it = iter(pi)
    return ''.join(next(it) if c[-1] == '*' else c for c in let)


def statistic(W, m, first=False, right=False):
    "x: the gaps directly before the marked D (first: the first m gaps)"
    let, g = gaps(W)
    pi0 = ''.join(c[0] for c in let if c[-1] == '*')
    x = g[:m] if first else [g[i] for i, c in enumerate(let) if c == 'D*']
    return put(let, read(pi0, park(pi0, x, right)))


def comparison(W, m):
    "the comparison statistic of version 1, m<=1"
    let, g = gaps(W)
    return put(let, ('DE' if g[0] < g[1] else 'ED') if m else '')


def rule4(s, e):
    "Corollary 4"
    a = [i for i in range(4) if s[i] < 0 and s[i - 1] > 0]
    if len(a) == 1:
        x = e[a[0]:] + e[:a[0]]
        return 'DE' if x[2] > x[0] else 'ED'
    v = [e[b:] + e[:b] for b in a]
    v = [x for x in v if x[1] > x[0]]
    assert len(v) == 1
    return 'DE' if v[0][1] > 2 * v[0][0] + 1 else 'ED'


if __name__ == '__main__':
    print('1 Lemma 2')
    for m in (1, 2):
        print('  N_pi, coefficients of 1,t,t^2,...:', {pi: N(pi) for pi in words(m)})
    for m in range(6):
        T, ok = [0], True
        for pi in words(m):
            n, H = N(pi), hits(pi)
            T = add(T, n)
            s = [0]
            for h in range(m + 1):
                s = add(s, H[h], h)
            ok &= min(n) >= 0 and sum(n) == factorial(m) and strip(s) == n and H[m + 1:] == [[0], [0]] and min(map(min, H)) >= 0
        q = [comb(2 * m, m) // (m + 1)]
        for i in range(1, m + 2):
            q = mul(q, [1] * i)
        print('  m=%d words %d: N_pi>=0, N_pi(1)=m!, N_pi=sum t^h H_h with H_h>=0: %s; sum N_pi = C_m [m+1]!: %s' % (m, comb(2 * m, m), ok, strip(T) == strip(q)))
    ok, K = True, 14
    for m in range(5):
        for pi in words(m):
            s = [0] * (K + 1)
            for n in range(K + 1):
                for i, x in enumerate(product(pi, n)):
                    if n + i <= K:
                        s[n + i] += x
            r = (N(pi) + [0] * (K + 1))[:K + 1]
            for i in range(1, m + 2):
                for k in range(i, K + 1):
                    r[k] += r[k - i]
            ok &= r == s
    print('  the series of Lemma 2 up to t^%d, m<=4: %s' % (K, ok))
    print('2 Lemma 6 and Corollary 7')
    for m, K in ((1, 12), (2, 12), (3, 10), (4, 7)):
        res = []
        for kw in ({}, {'order': range(m - 1, -1, -1)}, {'right': True}):
            G = {pi: [0] * (K + 1) for pi in words(m)}
            for pi0 in ballot(m):
                for s in range(K + 1):
                    for x in compositions(s, m):
                        G[read(pi0, park(pi0, x, **kw))][s] += 1
            good = 0
            for pi in G:
                r = [0] * (K + 1)
                for n in range(K + 1):
                    for i, y in enumerate(product(pi, n)):
                        if n + i <= K:
                            r[n + i] += y
                good += G[pi] == [r[i] - (r[i - 1] if i else 0) for i in range(K + 1)]
            res.append(good)
        print('  Lemma 6, m=%d up to t^%d, words %d: right %d, in the reversed order of the D %d, control (walk to the right) %d' % (m, K, len(G), *res))
    for m in range(1, 7):
        G, one, sums = {pi: [0] * (m * (m + 1) // 2 + 1) for pi in words(m)}, True, True
        for pi0 in ballot(m):
            c = 'E' + pi0
            cl = [read(pi0, T) for T in range(2 * m + 1) if c[T] == 'E']
            one &= len(set(cl)) == m + 1 and sum(p in set(ballot(m)) for p in cl) == 1
            for x in itertools.product(*[range(m + 1 - i) for i in range(m)]):
                G[read(pi0, park(pi0, x))][sum(x)] += 1
            tot, q = [0], [1]
            for p in cl:
                tot = add(tot, N(p))
            for i in range(1, m + 2):
                q = mul(q, [1] * i)
            sums &= strip(tot) == strip(q)
        print('  Corollary 7, m=%d: N_pi right for %d of %d words, m+1 different words with one ballot word in each class: %s, sums [m+1]!: %s' % (m, sum(strip(G[p]) == strip(N(p)) for p in G), len(G), one, sums))
    print('3 Theorems 1 and 3, start words by the rule. A case is a triple (d,j,m); each l separately. For l=8 only d=3')
    total = Counter()
    for l, J in ((3, 6), (4, 7), (5, 5), (6, 4), (7, 2), (8, 4)):
        r, L = Counter(), l - 2
        for d in range(L + 1) if l < 8 else (3,):
            ref = {c: weights(c, J) for c in map(''.join, itertools.product('DE', repeat=L)) if c.count('D') == d}
            for j in range(J + 1):
                seen, cnt, fst, ctl = defaultdict(set), Counter(), Counter(), Counter()
                n = 0
                for s, e in start_words(l, d, j):
                    m, g = encode(s, e)
                    n += 1
                    r['not exactly one good run'] += len(g) != 1
                    r['not injective'] += g[0] in seen[m]
                    seen[m].add(g[0])
                    cnt[statistic(g[0], m), m] += 1
                    fst[statistic(g[0], m, first=True), m] += 1
                    ctl[statistic(g[0], m, right=True), m] += 1
                r['start words'] += n
                r['total number wrong'] += n * (L + 1) != comb(L + 1, d) * comb(L + 1, d + 1) * comb(j + L, L)
                for m in range(min(d, L - d) + 1):
                    r['cases'] += 1
                    r['cases with m>0'] += m > 0
                    r['cases with m=%d' % m] += 1
                    r['number wrong'] += len(seen[m]) * (m + 1) != comb(d, m) * comb(L - d, m) * comb(L, d) * comb(j + L, L)
                    want = lambda c: ref[c].get(m, [0] * (J + 1))[j]
                    r['statistic wrong'] += any(cnt[c, m] != want(c) for c in ref)
                    r['statistic with the first m gaps wrong'] += any(fst[c, m] != want(c) for c in ref)
                    r['control wrong, m>0'] += m > 0 and any(ctl[c, m] != want(c) for c in ref)
        total += r
        print('  l=%d j<=%d' % (l, J), {k: r[k] for k in r})
    print('  sum over l', {k: total[k] for k in ('start words', 'cases', 'cases with m>0', 'cases with m=1', 'cases with m=2', 'cases with m=3', 'control wrong, m>0')})
    print('4 Corollary 4, l=4, j<=11')
    ok, par, n, DE, PE = True, True, 0, [], []
    for j in range(12):
        k = h = 0
        for s, e in start_words(4, 1, j):
            m, g = encode(s, e)
            v = rule4(s, e)
            ok &= v == comparison(g[0], m)
            p = statistic(g[0], m)
            if m:
                e1 = [f[0] for f in (e[b:] + e[:b] for b in range(4) if s[b] < 0) if f[1] > f[0]]
                par &= len(e1) == 1 and p == ('DE' if e1[0] % 2 else 'ED')
            else:
                par &= p == v
            k += v == 'DE'
            h += p == 'DE'
            n += 1
        DE.append(k)
        PE.append(h)
    W = weights('DE', 11)
    print('  start words', n, 'the rule agrees with the comparison statistic:', ok, ' number of DE', DE, ' weights agree:', DE == [a + b for a, b in zip(W[0], W[1])])
    print('  the statistic of Section 4 by the parity of e_1:', par, ' the same numbers of DE:', PE == DE)
    print('5 Corollary 5, sum of tr(Op(c)T) (1-t) up to t^8, u=1')
    ok = True
    for L in range(1, 7):
        for d in range(L + 1):
            s = [0] * 9
            for c in map(''.join, itertools.product('DE', repeat=L)):
                if c.count('D') == d:
                    for f in weights(c, 8).values():
                        s = [x + y for x, y in zip(s, f)]
            for _ in range(L + 1):
                s = [s[i] - (s[i - 1] if i else 0) for i in range(9)]
            ok &= s == [comb(L + 1, d) * comb(L + 1, d + 1) // (L + 1)] + [0] * 8
    print('  L<=6:', ok)
    s, e = (-1, 1, 1, -1, -1, 1, 1), (1, 3, 0, 0, 2, 0, 2)
    print('6 example', s, e, 'rotations with one -:', final_tokens(s, e), encode(s, e), statistic(encode(s, e)[1][0], 1))
