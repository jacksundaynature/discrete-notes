"""Tests of the steps of Section 5.2 on graphs, in exact arithmetic (the lines for (5.7) are floating point).  Not part of the proofs.

The graphs are trees of cliques with minimum degree at least 15, eps = 1/5 and 1/4; condition (5.4) holds for them.
Exit status 3 if a step fails or a control does not fail.
"""
import math
import random
import sys
from fractions import Fraction as F

random.seed(7)
bad, ctl = {}, {}


def chk(k, v, table=bad):
    b = table.setdefault(k, [0, 0])
    b[0] += 1
    b[1] += not v


def con(k, v):
    chk(k, v, ctl)


phi, beta = F(6181, 10000), F(4472, 10000)


def graph():
    N, B = [], []

    def edge(u, v):
        N[u].add(v)
        N[v].add(u)
    for i in range(random.randint(1, 6) + 1):
        b = list(range(len(N), len(N) + random.choice((16, 16, 20, 30, 45))))
        N.extend(set(b) - {v} for v in b)
        if i:                                                  # 1 to 5 edges to an earlier clique, often at one vertex of the old or of the new clique
            old, m = B[random.choice((i - 1, random.randrange(i)))], random.random()
            for _ in range(random.choice((1, 1, 2, 3, 5))):
                edge(old[-1] if m < .6 else random.choice(old), b[0] if m > .3 else random.choice(b))
        B.append(b)
    return N, B


def order(N, B):
    d = [len(x) for x in N]
    if random.random() < .5:                                   # clique after clique
        o, S = [], set()
        for b in B:
            b = b[:]
            random.shuffle(b)
            while b:
                v = next(x for x in b if not S or N[x] & S)
                b.remove(v)
                o.append(v)
                S.add(v)
        return o
    o = [random.randrange(len(N))]                             # greedy: the smallest next rate
    S = set(o)

    def gain(v):
        return sum((-1 if u in S else 1) * (1 / d[u] + 1 / d[v]) for u in N[v])
    while len(o) < len(N):
        v = min((v for v in range(len(N)) if v not in S and N[v] & S), key=lambda v: (gain(v), random.random()))
        o.append(v)
        S.add(v)
    return o


def window_cost(delta, ln, lam):
    """G_ln(lam) of the paper"""
    c = sorted(F(m * (delta + 1 - m), delta) for m in range(1, delta + 1))
    return max(1 / mu + sum(1 / max(mu, y - mu) for y in c[:ln - 1]) for mu in [lam] + [y / 2 for y in set(c) if y / 2 > lam])


cases = pmax = 0
for _ in range(250):
    N, B = graph()
    n, o, d = len(N), order(N, B), [len(x) for x in N]
    pos = {v: i for i, v in enumerate(o)}
    chk('all orders used are admissible', sorted(o) == list(range(n)) and all(any(pos[u] < k for u in N[o[k]]) for k in range(1, n)))
    A, S = [F(0)], set()
    for v in o:
        A.append(A[-1] + sum((-1 if u in S else 1) * (F(1, d[u]) + F(1, d[v])) for u in N[v]))
        S.add(v)
    dl = min(d)
    for eps in (F(1, 5), F(1, 4)):
        theta = phi / (1 - eps)
        assert dl >= 15 and eps * dl > 1 and (beta - theta * eps) * dl >= 1 / eps - theta
        t = [k for k in range(1, n) if A[k] < eps]
        g = [0] + t + [n]
        if not t:
            continue
        cases += 1
        where = [i for i in range(len(t) + 1) for _ in range(g[i], g[i + 1])]
        cand = [set() for _ in g[1:]]
        for j, k in enumerate(t, 1):
            u = random.choice([x for x in N[o[k]] if pos[x] < k])
            cand[j].add(o[k])
            cand[where[pos[u]]].add(u)
        X = [max(sorted(c), key=lambda v: d[v]) for c in cand]
        small = sum(1 / A[k] for k in t)
        con('sum of small numbers <= n/4', small <= F(n, 4))
        paid = budget = saved = 0
        for i, x in enumerate(X):
            lo, hi = g[i], g[i + 1]
            s, D = hi - lo, d[x]
            p, q = sum(pos[u] < lo for u in N[x]), sum(pos[u] >= hi for u in N[x])
            pb = max(p, 1)
            pmax = max(pmax, p)
            h = s - 1 + pb - (1 - eps) * D
            chk('p < eps D and q < eps D', p < eps * D and q < eps * D)
            chk('(5.5)', h >= 0)
            con('(5.5) with eps = 0', D <= s - 1 + pb)
            budget += D
            saved += theta * (s - h)
            paid += pb - 1
            for k in range(lo + 1, hi):
                m = k - lo
                L1, L2 = (1 - eps) * (m + 1 - h) / (s - h), eps + (1 - 2 * eps) * (s - m - h) / (s - 1 - h)
                L = L1 if pos[x] >= k else L2
                y = F(sum((pos[u] < k) if pos[x] >= k else (pos[u] >= k) for u in N[x]), D)      # part of the neighbours of x on the other side
                chk('(5.10)', A[k] >= max(eps, min(L1, L2)))
                chk('(5.10), proof: A_k >= y >= L, or L <= eps', A[k] >= y and (y >= L or L <= eps))
                con('(5.10), proof: y >= L + 0.03', y >= L + F(3, 100) or L <= eps)
            a = random.randrange(lo + 1, hi)
            b = random.randint(a, min(a + dl, hi - 1))
            x, y = sum(1 / A[k] for k in range(a, b + 1)), window_cost(dl, b - a + 1, min(A[a:b + 1]))
            chk('window: sum <= G_ln(lambda)', x <= y)
            con('window: sum <= G_ln(lambda)/2', x <= y / 2)
        chk('(5.8)', small + theta * paid <= phi * budget)
        chk('(5.9)', small <= saved)
print('cases with small numbers', cases, ' largest p_i', pmax)

b = 1 / 5 ** .5
al = (1 - b) ** 2 / 4 / b


def lg(x, y):
    return math.exp(random.uniform(math.log(x), math.log(y)))


for _ in range(200000):                                        # (5.7) for random numbers; r is r_{m-1}, or 0 for m = 1
    e = random.choice((.058, .2))
    th = (al + b) / (1 - e)
    dl = (1 / e - th) / (b - th * e)
    D, Da = lg(dl, 1e5), lg(dl, 1e5)
    r = 0 if random.random() < .5 else lg(1e-5, e)
    r2 = r + 1 / Da + 1 / D
    if r2 > e:
        continue
    z = random.choice((0, 1, random.random())) * D * (e - r2)
    left, right = 1 / (r2 + z / D) + th * z + al / r2, (al / r if r else al * Da) + b * D
    chk('(5.7), floating point', left <= right * (1 + 1e-12) + 1e-9)
    con('(5.7) with beta - 0.05', left <= right - .05 * D)
for k, v in bad.items():
    print('%-48s tested %8d failures %d' % (k, *v))
for k, v in ctl.items():
    print('control %-40s tested %8d failures %d' % (k, *v))
sys.exit(3 if any(v[1] for v in bad.values()) or not all(v[1] for v in ctl.values()) else 0)
