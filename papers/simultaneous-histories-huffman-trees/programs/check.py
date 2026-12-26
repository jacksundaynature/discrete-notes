"""Exact integer checks for the report on tie-permitting labeled histories. Standard library only."""
import itertools, random, heapq
from math import comb, prod
from functools import lru_cache

# ---- polynomials as coefficient tuples in the basis binom(j, z)
def mul(a, b):
    C = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            if x and y:
                for z in range(max(i, j), i + j + 1): C[z] += x * y * comb(z, i) * comb(i, i + j - z)
    return tuple(C)
def le(a, b):
    n = max(len(a), len(b)); a += (0,) * (n - len(a)); b += (0,) * (n - len(b)); return all(x <= y for x, y in zip(a, b))

# ---- the trees H_w (Section 2): None is a leaf, otherwise a tuple of r subtrees
def balanced(total, parts, r):
    q = [0]
    while parts * q[-1] < total: q.append(1 + r * q[-1])
    if len(q) == 1: return [0] * parts
    lo, hi = q[-2], q[-1]; full, rest = divmod(total - parts * lo, hi - lo)
    out = [hi] * full + ([lo + rest] if full < parts else []) + [lo] * (parts - full - 1)
    assert len(out) == parts and sum(out) == total; return sorted(out)
class Hist:
    def __init__(s, r): s.r = r; s.u = {0: (1,)}; s.p = {}
    def P(s, w):
        if w not in s.p:
            v = (1,)
            for c in balanced(w - 1, s.r, s.r): v = mul(v, s.F(c))
            s.p[w] = v
        return s.p[w]
    def F(s, w):
        if w not in s.u: s.u[w] = (0,) + s.P(w)
        return s.u[w]

def multisets(k, w, lo=0):
    if k == 1:
        if w >= lo: yield (w,)
        return
    for a in range(lo, w // k + 1):
        for rest in multisets(k - 1, w - a, a): yield (a,) + rest
def all_shapes(r, W):
    """distinct vectors (e(z)) of all r-ary shapes with w <= W internal vertices"""
    S = {0: {(1,)}}
    for w in range(1, W + 1):
        S[w] = set()
        for sizes in multisets(r, w - 1):
            g = [(s, len(list(x))) for s, x in itertools.groupby(sizes)]
            for combo in itertools.product(*[itertools.combinations_with_replacement(sorted(S[s]), k) for s, k in g]):
                v = (1,)
                for c in combo:
                    for y in c: v = mul(v, y)
                S[w].add((0,) + v)
    return S

# ---- independent count straight from the definition
def direct(tree):
    par = []
    def walk(t, p):
        if t is None: return
        me = len(par); par.append(p)
        for c in t: walk(c, me)
    walk(tree, -1); w = len(par); e = [0] * (w + 1)
    for z in range(w + 1):
        for f in itertools.product(range(z), repeat=w):
            if len(set(f)) == z and all(p < 0 or f[p] > f[v] for v, p in enumerate(par)): e[z] += 1
    return tuple(e)
def vector(t, r):
    if t is None: return (1,)
    v = (1,)
    for c in t: v = mul(v, vector(c, r))
    return (0,) + v
def H(w, r): return None if w == 0 else tuple(H(c, r) for c in balanced(w - 1, r, r))
def random_tree(rng, r, w):
    if w == 0: return None
    c = [0] * r
    for _ in range(w - 1): c[rng.randrange(r)] += 1
    return tuple(random_tree(rng, r, x) for x in c)

# ---- finite subtrees of the infinite r-ary tree (Section 3, Appendix A)
def size(t): return 0 if t is None else 1 + sum(map(size, t))
def cap(a, b): return None if a is None or b is None else tuple(map(cap, a, b))
def cup(a, b): return b if a is None else a if b is None else tuple(map(cup, a, b))
def sub(a, b): return cap(a, b) == a
def linked(a, b):
    if sub(a, b) or sub(b, a): return True
    c = [(x, y) for x, y in zip(a, b) if not (sub(x, y) or sub(y, x))]
    return len(c) <= 1 and all(linked(x, y) for x, y in c)
def diff(M):
    """coefficients in binom(i, x) binom(d, y) from the values M[i][d]"""
    n = len(M); D = lambda c: [sum((-1) ** (z - j) * comb(z, j) * c[j] for j in range(z + 1)) for z in range(n)]
    return list(zip(*[D(col) for col in zip(*[D(row) for row in M])]))
def value(v, j): return sum(x * comb(j, z) for z, x in enumerate(v))
def lemmaA2(a, b, r):
    c, d = cap(a, b), cup(a, b); N = size(a) + size(b); T = [[value(vector(t, r), j) for j in range(2 * N + 1)] for t in (a, b, c, d)]
    A, B, C, D = T; ok = []
    for f in (lambda i, j: C[i] * D[j] - A[i] * B[j], lambda i, j: C[i] * D[j] - B[i] * A[j],
              lambda i, j: C[i] * D[j] + D[i] * C[j] - A[i] * B[j] - B[i] * A[j]):
        ok.append(all(x >= 0 for row in diff([[f(i, i + e) for e in range(N + 1)] for i in range(N + 1)]) for x in row))
    return ok

# ---- canonical sets of bottom positions (Section 4), as sets of numbers 0 .. r^k - 1
def canonical(X, k, r):
    n = r ** k
    if len(X) in (0, n): return True
    M = n // r; part = [{x - c * M for x in X if c * M <= x < c * M + M} for c in range(r)]; part = [p for p in part if 0 < len(p) < M]
    return len(part) <= 1 and all(canonical(p, k - 1, r) for p in part)
def first(n): return set(range(n))
def lemma5(n, m, k, r):
    """incomparable canonical sets of sizes n, m, 0 < n, m < r^k, constructed as in the proof"""
    M = r ** (k - 1); i, a = divmod(n, M); j, b = divmod(m, M); blk = lambda c: set(range(c * M, c * M + M)); U = lambda cs: set().union(*map(blk, cs))
    if a and b:
        x, y = lemma5(a, b, k - 1, r); return x | U(range(1, i + 1)), y | U(range(1, j + 1))
    if a: y, x = lemma5(m, n, k, r); return x, y
    if b == 0: return U(range(i)), U(range(r - j, r))
    if j >= 1: return U(range(i)), first(b) | U(range(r - j, r))
    return U(range(1, i + 1)), first(b)

if __name__ == '__main__':
    rng = random.Random(1)
    for r, W in ((2, 14), (3, 12), (4, 11), (5, 10)):
        h = Hist(r); S = all_shapes(r, W); n = 0
        for w in S:
            for v in S[w]: assert le(v, h.F(w)); n += 1
            assert h.F(w) in S[w]
        # control: H_w is not dominated by the caterpillar
        cat = (1,)
        for _ in range(W): cat = (0,) + cat
        assert not le(h.F(W), cat)
        print('all shapes: r =', r, 'up to', W * (r - 1) + 1, 'leaves,', n, 'vectors, all dominated by the Huffman shape')
    n = 0
    for r in (2, 3):
        for w in range(1, 7):
            for t in [H(w, r)] + [random_tree(rng, r, w) for _ in range(4)]: assert direct(t) == vector(t, r); n += 1
    print('recursion compared with direct counting:', n, 'trees')
    # H_w against the algorithm of Huffman and against the recursion of Dickey and Rosenberg for r = 2
    for r in (2, 3, 4, 5):
        for w in range(1, 120):
            q = [(1, 0)] * (w * (r - 1) + 1); last = None
            for _ in range(w):
                last = [heapq.heappop(q) for _ in range(r)]; heapq.heappush(q, (sum(x[0] for x in last), 1 + sum(x[1] for x in last)))
            assert sorted(x[1] for x in last) == balanced(w - 1, r, r)
    for n in range(3, 400):
        t = 1
        while 3 * t <= n - 1: t *= 2
        assert sorted((t - 1, n - t - 1)) == balanced(n - 2, 2, 2)
    assert Hist(2).F(12)[4] == 2
    print('H_w is the Huffman shape (w < 120, r = 2..5) and the shape U*_n (n < 400)')
    n = 0
    for r, W in ((2, 40), (3, 36), (4, 34)):
        h = Hist(r); F, p = h.F, h.P; Q = [0]
        while Q[-1] < W: Q.append(1 + r * Q[-1])
        for a in range(2, W):
            for b in range(0, W - a):
                for l, q in enumerate(Q):
                    if not b < q < a: continue
                    m = a + b - q; n += 1
                    assert le(mul(F(a), F(b)), mul(F(q), F(m)))
                    if b:
                        assert le(mul(p(a), p(b)), mul(p(q), p(m))) and le(mul(F(a), p(b)), mul(F(q), p(m)))
                        if m >= Q[l - 1]: assert le(mul(F(a), p(b)), mul(F(m), p(q)))
                    assert le(mul(p(a), F(b)), mul(F(m), p(q)) if m <= q else mul(F(q), p(m)))
    print('Proposition 6 and the steps (a)-(c) of its proof:', n, 'cases')
    n = inc = 0
    def rt(r, d): return None if d == 0 or rng.random() > .75 else tuple(rt(r, d - 1) for _ in range(r))
    while n < 400:
        r = rng.choice((2, 2, 3)); a, b = rt(r, 3), rt(r, 3)
        if size(a) + size(b) > 12 or not linked(a, b): continue
        n += 1; inc += not (sub(a, b) or sub(b, a)); assert all(lemmaA2(a, b, r))
    k = unl = 0
    while k < 400:
        r = rng.choice((2, 2, 3)); a, b = rt(r, 4), rt(r, 4)
        if size(a) + size(b) > 24 or sub(a, b) or sub(b, a): continue
        k += 1; unl += not linked(a, b)
        assert le(mul(vector(a, r), vector(b, r)), mul(vector(cap(a, b), r), vector(cup(a, b), r)))
    print('Lemma 3:', k, 'random pairs, neither containing the other,', unl, 'of them not linked')
    # control: with union and intersection exchanged the inequality must fail
    a, b = ((None, None), None), (None, (None, None)); c, d = cap(a, b), cup(a, b)
    assert not le(mul(vector(c, 2), vector(d, 2)), mul(vector(a, 2), vector(b, 2)))
    print('Lemma A.2:', n, 'random linked pairs,', inc, 'of them incomparable')
    n = 0
    for r, k in ((2, 1), (2, 2), (2, 3), (2, 4), (3, 1), (3, 2), (3, 3), (4, 2), (5, 2)):
        N = r ** k; h = Hist(r); q = (N - 1) // (r - 1)
        for x in range(1, N):
            for y in range(1, N):
                X, Y = lemma5(x, y, k, r); assert len(X) == x and len(Y) == y and not X <= Y and not Y <= X
                assert all(canonical(s, k, r) for s in (X, Y, X & Y, X | Y)); n += 1
                if N <= 16:
                    s = x + y; u = min(s, N); assert le(mul(h.F(q + x), h.F(q + y)), mul(h.F(q + u), h.F(q + s - u)))
    print('Lemma 5 and Proposition 4:', n, 'pairs of sizes')
    print('ALL ASSERTIONS HOLD')
