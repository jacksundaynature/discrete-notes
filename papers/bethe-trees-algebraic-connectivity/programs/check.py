"""Checks for: Bethe trees maximise the algebraic connectivity among trees with given maximum degree b+1.
Standard library only.  m=(b^h-1)/(b-1), n=(b+1)m+1, mu=smallest eigenvalue of the rooted b-ary tree C_h with
one more edge at the root (Dirichlet)."""
import random, math
from fractions import Fraction as F
random.seed(1)

def below(par, q, extra=None):
    """number of eigenvalues < q of the Laplacian (exact if q is a Fraction); par[i]<i, par[0]=-1;
    extra: diagonal addition at the root"""
    n = len(par); deg = [0] * n
    for i in range(1, n): deg[i] += 1; deg[par[i]] += 1
    p = [d - q for d in deg]
    if extra: p[0] += extra
    neg = 0
    for i in range(n - 1, -1, -1):
        if p[i] == 0: raise ZeroDivisionError
        neg += p[i] < 0
        if i: p[par[i]] -= 1 / p[i]
    return neg
def cary(b, h):
    par = [-1]; lev = [0]
    for _ in range(h - 1):
        new = []
        for x in lev:
            for _ in range(b): par.append(x); new.append(len(par) - 1)
        lev = new
    return par
def bethe(b, h):
    c = cary(b, h); par = [-1]
    for _ in range(b + 1):
        o = len(par); par += [0 if x < 0 else x + o for x in c]
    return par
def phi(b, h, mu):
    f = [0, 1]
    for j in range(1, h + 1): f.append(((b + 1 - mu) * f[j] - f[j - 1]) / b)
    return f                                   # eigenvalue condition f[h+1]=f[h]
def mu_of(b, h):
    """first zero of f[h+1]-f[h] (positive for small mu)"""
    lo, hi = 0.0, 1.0
    for _ in range(200):
        x = (lo + hi) / 2; f = phi(b, h, x)
        if all(f[j + 1] > f[j] for j in range(1, h + 1)): lo = x
        else: hi = x
    return (lo + hi) / 2

print("1. identities and the final inequality, b=2..12")
wm = 1e9
for b in range(2, 13):
    for h in range(2, 13 if b < 5 else 8):
        mu = mu_of(b, h); f = phi(b, h, mu); m = (b**h - 1) // (b - 1); P = f[h]; d = P - 1; th = 1 - mu * m
        if m < 3000:
            assert below(cary(b, h), mu * (1 - 1e-9), 1) == 0 and below(cary(b, h), mu * (1 + 1e-9), 1) >= 1
        u = b**(1 - h); t = (b - 1) * d; s = (d / P)**2; E = th - b * s
        assert abs(mu * P * P / u - 1) < 1e-7
        assert abs((b - 1) * P * P * E - (u - (1 - t)**2)) < 1e-7
        assert abs((b - 1) * P * P * (th - s) - (2 * t - 1 + u)) < 1e-7 and 0 < t < 1 and 2 * t - 1 + u > 0
        K = b * b * (1 - u); assert K * (2 * t - 1 + u) >= 1 - (1 - t)**2 / u
        for x in {b, b + 1, (b**h) // 3, b**h // 2}:
            y = b**h - x
            if x < b or y < b: continue
            X, Y = mu * x, mu * y; r1, r2 = th - X * d * d, th - Y * d * d
            if r1 > 0 and r2 > 0: wm = min(wm, (X * P * P * th / r1) * (Y * P * P * th / r2))
print("   ok; smallest product P_A*P_B:", wm)

def trees(n, D):
    """all free trees with n vertices and maximum degree <= D, each at least once: rooted trees at a centroid"""
    from functools import lru_cache
    @lru_cache(None)
    def rooted(k, c):                          # rooted trees, root has <= c children, others <= D-1
        return tuple(tuple(x) for x in forests(k - 1, k - 1, c))
    def forests(tot, big, c):
        if tot == 0: yield (); return
        if c == 0: return
        for k in range(min(tot, big), 0, -1):
            L = rooted(k, D - 1)
            def rec(start, left, cc, acc, k=k, L=L):
                yield acc, left, cc
                if left >= k and cc > 0:
                    for i in range(start, len(L)): yield from rec(i, left - k, cc - 1, acc + (L[i],))
            for acc, left, cc in rec(0, tot, c, ()):
                if acc:
                    for rest in forests(left, k - 1, cc): yield acc + rest
    yield from forests(n - 1, n // 2, D)
def flat(t):
    par = [-1]
    def go(ch, me):
        for c in ch: par.append(me); go(c, len(par) - 1)
    go(t, 0); return par
def canon(t): return tuple(sorted(map(canon, t)))
print("2. all trees with maximum degree <= b+1 and n vertices, exact arithmetic")
for b, h, extra in ((2, 1, 3), (2, 2, 4), (3, 1, 3), (3, 2, 0), (4, 1, 3)):
    mu = mu_of(b, h); m = (b**h - 1) // (b - 1); n0 = (b + 1) * m + 1; B = None
    C = ()
    for _ in range(h - 1): C = (C,) * b
    for n in range(n0, n0 + extra + 1):
        lo, hi = F(mu).limit_denominator(10**9) - F(1, 10**7), F(mu).limit_denominator(10**9) + F(1, 10**7)
        cnt = 0; at = 0
        for t in trees(n, b + 1):
            cnt += 1; par = flat(t)
            k = below(par, lo)
            if k < 2:                            # algebraic connectivity > mu-1e-7
                assert n == n0 and canon(t) == (C,) * (b + 1) and below(par, hi) >= 2, (b, h, n, t); at += 1
        assert at == (n == n0); print("   b=%d h=%d n=%d: %d trees (some twice), %d with value > mu-1e-7 (the Bethe tree)" % (b, h, n, cnt, at))
print("3. hill climbing for larger cases")
def adj_from(par):
    A = [set() for _ in par]
    for i in range(1, len(par)): A[i].add(par[i]); A[par[i]].add(i)
    return A
def order(A):
    par = [-1]; ids = [0]; seen = {0}; i = 0
    while i < len(ids):
        for y in A[ids[i]]:
            if y not in seen: seen.add(y); ids.append(y); par.append(i)
        i += 1
    return par
def alpha(par):
    lo, hi = 0.0, 1.5
    for _ in range(40):
        x = (lo + hi) / 2
        if below(par, x) >= 2: hi = x
        else: lo = x
    return hi
for b, h in ((2, 3), (2, 4), (3, 3), (4, 2)):
    mu = mu_of(b, h); A = adj_from(bethe(b, h)); n = len(A); best2 = 0; hits = 0
    for rep in range(25):
        X = [set(a) for a in A]
        def move(X):
            Y = [set(a) for a in X]
            leaf = random.choice([i for i in range(n) if len(Y[i]) == 1]); q = next(iter(Y[leaf]))
            w = random.choice([i for i in range(n) if i != leaf and i != q and len(Y[i]) <= b])
            Y[leaf] = {w}; Y[q].discard(leaf); Y[w].add(leaf); return Y
        for _ in range(random.choice((1, 2, 5, 40))): X = move(X)
        cur = alpha(order(X))
        for _ in range(120):
            Y = move(X); v = alpha(order(Y)); assert v <= mu + 1e-9
            if v > mu - 1e-9: hits += 1; continue
            best2 = max(best2, v)
            if v >= cur: X, cur = Y, v
    print("   b=%d h=%d n=%d mu=%.9f best other tree found %.9f" % (b, h, n, mu, best2))
print("ALL CHECKS PASSED")
