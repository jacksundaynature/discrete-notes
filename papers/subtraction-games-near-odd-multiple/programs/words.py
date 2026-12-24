"""Notation, words and formulas of paper.md. Standard library only.

A class is a tuple (a, N, s, D, I, e) with s = sigma, D = delta:
  b = (2N-1)a + sD,  h = a+b,  r = (2I+1)a + se  (c = r mod h),
  D <= e <= a, r != b     (region C), or
  s = +1, I = N-1, e = a+D   (then r = h, that is c = 0 mod h).
"""
from math import gcd


def mex(*v):
    x = 0
    while x in v:
        x += 1
    return x


def base(a, b):
    """One period (length a+b) of the Grundy sequence of {a, b}."""
    h, g = a + b, []
    for n in range(4 * h):
        g.append(mex(*[g[n - d] for d in (a, b) if d <= n]))
    assert all(g[n] == g[n + h] for n in range(3 * h))
    return g[:h]


def classes(D, H, amax=10**9, coprime=True, zero=True):
    """All classes with this D and h <= H. zero: also the class c = 0 mod h for s = +1."""
    for a in range(D + 1, min(H, amax)):
        if coprime and gcd(a, D) > 1:
            continue
        for N in range(2, H):
            if 2 * N * a - D > H:
                break
            for s in (1, -1):
                if 2 * N * a + s * D > H:
                    continue
                for I in range(N):
                    for e in range(D, a + 1):
                        if not (I == N - 1 and e == D):
                            yield a, N, s, D, I, e
                if zero and s > 0:
                    yield a, N, s, D, N - 1, a + D


def abhr(x):
    a, N, s, D, I, e = x
    b = (2 * N - 1) * a + s * D
    return a, b, a + b, (2 * I + 1) * a + s * e


def turns(x):
    """The number T."""
    a, N, s, D, I, e = x
    Q = -(-e // D) - 1
    return N * Q + N - 2 - I if I <= N - 3 else max(0, N * Q - 1)


def kind(x):
    """std, one (sigma = +1, T = 0), E1, E2 (exceptional first words), zero (c = 0 mod h, sigma = +1)."""
    a, N, s, D, I, e = x
    if e > a:
        return 'zero'
    if s < 0 and I == 0 and e > a - D:
        return 'E2' if N == 2 and 2 * D > a else 'E1'
    if s > 0 and I == N - 2 and e == D:
        return 'one'
    return 'std'


def theorem(x, c):
    """(preperiod, period) from Theorem 1; c >= (T+6)h."""
    a, N, s, D, I, e = x
    a, b, h, r = abhr(x)
    T, k, rho = turns(x), kind(x), -e % D
    if T == 0:
        return 0, a + c
    if T == 1 and k == 'E1':
        return c + h + D - r, a + c
    if T == 1 and k == 'E2':
        return c + h + a - D - r, a + c
    j = max(0, I - (N - 3))
    kap = (-2 * a, b - 3 * a, b - a)[j] - rho if s > 0 else (-3 * a, b - 4 * a, b - 2 * a)[j] + D
    return T * (b + c) - r + kap, a + c


def exponents(x, t):
    """(Z_t, [e_1..e_{N-1}], tau_t, i_t): the table of Section 3."""
    a, N, s, D, I, e = x
    if s > 0:
        tau = (e - D if I <= N - 3 else e - 2 * D) - D * (t // N)
        i, Z = 1 + t % N, (I + 1 if I <= N - 2 else 0) + t * (N - 1)
    else:
        tau = e - D - D * (t // N)
        i, Z = t % N, (I if I <= N - 2 else -1) + t * (N - 1)
    ss = N - 1 - Z % (N - 1)
    if s > 0:
        ev = [tau + D * ((q >= i) - (q > ss)) for q in range(1, N)]
    else:
        ev = [tau + D * ((q > i) - (q >= ss)) for q in range(1, N)]
    return Z, ev, tau, i


def allexp(x, t):
    """Exponents of all units 0..K (K = tail) of X_t; units left of the window keep min(0, value)."""
    E = {}
    for u in range(t + 1):
        Z, ev, tau, i = exponents(x, u)
        for q, v in enumerate(ev):
            E[Z + q] = v if u == t else min(0, v)
    return E, Z, tau, i


class Impossible(Exception):
    pass


MARGIN = 4    # number of long rows written to the left of the anchor


def assemble(x, E, K, tau, i, right=5):
    """Write the word from the intervals of Section 3. Returns (list, index of the anchor)."""
    a, N, s, D, I, e = x
    h = 2 * N * a + s * D
    U = [0] * a + [1] * a
    row = [2] * D + U * N if s > 0 else U * (N - 1) + [0] * (a - D) + [2] * D + [1] * (a - D)
    o = MARGIN * h
    w = dict(enumerate(row * MARGIN))
    first = min(0, *E)
    if first < 0:                       # unit -1 is rewritten
        for m in range(o - 2 * a + D, o):
            del w[m]

    def put(lo, hi, ch, org):
        for y in range(lo, hi + 1):
            m = org + y - 1
            if m in w:
                raise Impossible
            w[m] = ch
    for k in list(range(first, K)) + [K]:
        org = o + (2 * a * k + D * (k // (N - 1) + 1) if s > 0 else 2 * a * k - D * (k // (N - 1)))
        prev = min(0, E.get(k - 1, 0))
        if k < K:
            v = E.get(k, 0)
            neg, pos = min(0, v), max(0, v)
            if s > 0:
                mu = D if k % (N - 1) == 0 else 0
                put(1 - mu + prev, v, 2, org)
                put(v + 1, a + neg, 0, org)
                put(a + 1, a + pos, 3, org)
                put(a + 1 + v, 2 * a + neg, 1, org)
            else:
                mu = D if k % (N - 1) == N - 2 else 0
                put(1 - prev, a - mu - v, 0, org)
                put(a - mu - v + 1, a - prev, 2, org)
                put(a + 1 - prev, 2 * a - mu - pos - neg, 1, org)
                put(2 * a - mu - pos + 1, 2 * a - mu, 3, org)
        elif s > 0:
            mu = D if k % (N - 1) == 0 else 0
            put(1 - mu + prev, tau, 2, org)
            end = org + tau
        else:
            put(1 - prev, a - tau, 0, org)
            put(a - tau + 1, a - prev, 2, org)
            put(a + 1 - prev, 2 * a - tau, 1, org)
            end = org + 2 * a - tau
    n = max(w) + 1
    if sorted(w) != list(range(n)) or n != end:
        raise Impossible
    tail = U * i if s > 0 else U * i + row[-(2 * a - D):]
    return [w[m] for m in range(n)] + tail + row * right, o


def standard(x, t, f=lambda v: v):
    """The word X_t of Section 3. f changes the exponents (used only for controls)."""
    N = x[1]
    E, Z, tau, i = allexp(x, t)
    return assemble(x, {k: f(v) for k, v in E.items()}, Z + N - 1, f(tau), i)


def runs(w, lo, hi, ch):
    i = lo
    while i < hi:
        if w[i] == ch:
            j = i
            while j < hi and w[j] == ch:
                j += 1
            yield i, j
            i = j
        else:
            i += 1


def state(x, t, swap=True):
    """The word after turn t, including the exceptional words of Lemmas 10 to 12."""
    a, N, s, D, I, e = x
    k, h = kind(x), 2 * N * a + s * D
    U = [0] * a + [1] * a
    W = [0] * (a - D) + [2] * D + [1] * (a - D)
    if k == 'one':
        row = [2] * D + U * N
        return row * MARGIN + [2] * D + U * (N - 1) + row * 6, MARGIN * h
    if k == 'E2':
        t0, g = e - D, 2 * D - a
        r = a - e
        if t == 0:
            G = ([0] * r + [3] * (D - r) + [2] * (a - D) + [1] * r + [2] * t0
                 + [0] * (a - t0) + [3] * t0 + [1] * (a - t0)
                 + [0] * (a - D) + [3] * t0 + [2] * (D - t0) + [1] * (a - D))
        else:
            G = [0] * (a - D) + [3] * g + [2] * (a - D) + [1] * (a - D) + [0] * (a - t0) + [2] * t0 + [1] * (a - t0) + W
        return (U + W) * MARGIN + G + (U + W) * 5, MARGIN * h
    w, o = standard(x, t)
    if t == 0 and swap and k == 'E1':
        # Lemma 10: exchange 2 and 3 at the first min(u, length) places of the blocks
        r, u = a - e, e + D - a
        put = []
        for q in range(N - 1):
            org = o + 2 * a * q
            m3 = e - D if q == N - 2 else e          # length of the block of 3 of unit q
            put += [(org + r + j, 3) for j in range(min(u, a - r))]
            put += [(org + a + r + j, 2) for j in range(min(u, m3))]
        org = o + 2 * a * (N - 1) - D                # tail
        put += [(org + a - (e - D) + j, 3) for j in range(min(u, e - D))]
        org += 2 * a - (e - D)                       # the unit W_0 after the tail
        put += [(org + a - D + j, 3) for j in range(u)]
        for m, ch in put:
            assert w[m] == 5 - ch
            w[m] = ch
    if t == 0 and swap and k == 'zero':
        # Lemma 11: exchange 2 and 3 at the last D places of the blocks, and in the mark after the tail
        put = []
        for q in range(N - 1):
            org = o + D + 2 * a * q
            put += [(org + a - D + j, 3) for j in range(D)] + [(org + 2 * a - D + j, 2) for j in range(D)]
        org = o + D + 2 * a * (N - 1)
        put += [(org + a - D + j, 3) for j in range(D)] + [(org + 3 * a + j, 3) for j in range(D)]
        for m, ch in put:
            assert w[m] == 5 - ch
            w[m] = ch
    return w, o


def anchor(x):
    """A_0: the anchor of the first word, relative to position c."""
    a, N, s, D, I, e = x
    a, b, h, r = abhr(x)
    return -r - (D if s > 0 else 0) + (h if I == N - 1 else 0)


def first_turn(x, L):
    """g(c+j) for -3h <= j < L, computed with the mex rule (large c)."""
    a, b, h, r = abhr(x)
    g0 = base(a, b)
    v = {j: g0[(j + r) % h] for j in range(-3 * h, 0)}
    for j in range(L):
        v[j] = mex(v[j - a], v[j - b], g0[j % h])
    return v


def star(x, X, Y):
    """First m where (R) fails for input X and output Y, or None."""
    a, b, h, r = abhr(x)
    (p, op), (q, oq) = X, Y
    for m in range(-2 * h, min(len(q) - oq, len(p) - op - a)):
        if q[oq + m] != mex(q[oq + m - a], q[oq + m - b], p[op + m + a]):
            return m
    return None
