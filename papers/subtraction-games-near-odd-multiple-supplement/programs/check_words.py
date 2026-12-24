"""Checks the words and the statements of Sections 2 to 8 of paper.md for all classes in a range.
Every check that must fail on a modified input is printed as "control"."""
import random
from collections import Counter
from math import gcd
from words import (abhr, allexp, anchor, classes, exponents, first_turn, kind, mex, standard, star, state,
                   turns, Impossible)

C, bad = Counter(), {}


def rec(key, ok, x):
    C[key, ok] += 1
    if not ok:
        bad.setdefault(key, x)


def rows(a, N, s, D, pattern):
    U, W = [0] * a + [1] * a, [0] * (a - D) + [2] * D + [1] * (a - D)
    w = []
    for n in pattern:                 # n = N (long) or N-1 (short)
        w += [2] * D + U * n if s > 0 else U * (n - 1) + W
    return w


def units(x, t):
    """(E, mu, first unit, tail index) for the inequalities (H)."""
    a, N, s, D, I, e = x
    E, Z, tau, i = allexp(x, t)
    K = Z + N - 1
    lo = min(0, *E)
    G = {k: E.get(k, 0) for k in range(lo - 3, K)}
    G[K] = tau

    def mu(k):
        if s > 0:
            return D * (k >= 0 and k % (N - 1) == 0)
        return D * (k >= -1 and k < K and k % (N - 1) == N - 2) if k >= 0 else D * (k == -1)
    return G, mu, lo, K, Z, tau, i


def H(x, t):
    """Units where (H) fails."""
    a, N, s, D, I, e = x
    G, mu, lo, K, Z, tau, i = units(x, t)
    n = lambda k: min(0, G[k])
    f = []
    for k in range(lo, K + 1):
        if s > 0:
            if mu(k) + G[k] - n(k - 1) > a:
                f.append((1, k))
        else:
            if mu(k) + G[k] - n(k - 1) > a:
                f.append((1, k))
            if mu(k) + G[k] + mu(k - 1) - n(k - 2) > a:
                f.append((2, k))
    return f


def one(x):
    a, N, s, D, I, e = x
    a, b, h, r = abhr(x)
    T, k, rho = turns(x), kind(x), -e % D
    X = [state(x, t) for t in range(T + 1)]
    # first word
    v, A, (w, o) = first_turn(x, 3 * h), anchor(x), X[0]
    same = lambda d: all(w[o + j - A - d] == v[j] for j in range(-2 * h, 3 * h) if 0 <= o + j - A - d < len(w))
    rec('first word, ' + k, same(0), x)
    C['control: anchor moved by 1', same(1)] += 1
    # one turn, and the last word
    for t in range(T):
        rec('(R) from X_t to X_(t+1), ' + k, star(x, X[t], X[t + 1]) is None, x + (t,))
        if t < T - 1:
            C['control: (R) from X_t to X_(t+2)', star(x, X[t], X[t + 2]) is None] += 1
    rec('(R) from X_T to X_T, ' + k, star(x, X[T], X[T]) is None, x)
    if k in ('E1', 'zero'):
        C['control: first word without the exchange, ' + k, star(x, state(x, 0, False), X[1]) is None] += 1
    # phase: the right long rows start at r+a mod h after the anchor
    for t in range(T + 1):
        w, o = X[t]
        n = 6 if k == 'one' else 5
        rec('phase', (len(w) - n * h - o - r - a) % h == 0, x + (t,))
        rec('length below (t+2)h', len(w) - n * h - o < (t + 2) * h, x + (t,))
    # propagation from the far left only
    for t in range(T):
        (p, op), (y, oy) = X[t], X[t + 1]
        for shift in (0, 1):
            z = {m: y[(m + oy + shift) % h] for m in range(-3 * h, -2 * h)}
            ok = True
            for m in range(-2 * h, min(len(y) - oy, len(p) - op - a)):
                z[m] = mex(z[m - a], z[m - b], p[op + m + a])
                if z[m] != y[oy + m]:
                    ok = False
                    break
            if shift:
                C['control: propagation from a wrong phase', ok] += 1
            else:
                rec('propagation from the far left', ok, x + (t,))
    if T == 0 or k == 'E2':
        return
    # Lemma 3 (exponents), Lemma 4 (negative units), (H), identities (F)
    neg = {}
    for t in range(T + 1):
        Z, ev, tau, i = exponents(x, t)
        rec('Lemma 3: lower bound', min(ev + [tau]) >= -rho and all(q >= 0 or q == -rho for q in ev + [tau]), x + (t,))
        if t < T:
            rec('Lemma 3: a positive exponent before T', max(ev) > 0, x + (t,))
        else:
            rec('Lemma 3: all equal to -rho at T', set(ev) == {-rho}, x + (t,))
        if t == T - 1:
            rec('Lemma 3: one exponent delta-rho at T-1', sorted(ev) == [-rho] * (N - 2) + [D - rho], x + (t,))
        for q, e1 in enumerate(ev):
            neg[Z + q] = e1 < 0
        f = H(x, t)
        if t == 0 and k == 'E1':
            rec('(H) at t=0, E1: exactly the second inequality at unit 0 fails', f == [(2, 0)], x)
        elif t == 0 and k == 'zero':
            rec('(H) at t=0, c = 0 mod h: exactly unit 0 fails', f == [(1, 0)], x)
        else:
            rec('(H)', f == [], x + (t, f))
        ss = N - 1 - Z % (N - 1)
        for j in range(0, N - 1):                 # identities (F)
            E = lambda q: ev[q - 1]
            th = D * (j + 1 > ss)
            if s > 0:
                ok = E(j + 1) == tau + D * (j + 1 >= i) - th
                if j:
                    ok &= E(j) - D * (j == ss) == tau + D * (j >= i) - th
            else:
                ok = E(j + 1) + D * (j + 1 == ss) == tau + D * (j >= i) - th
                if j:
                    ok &= E(j) == tau + D * (j > i) - th
            rec('identities (F)', ok, x + (t, j))
    mk = (lambda q: q % (N - 1) == 0) if s > 0 else (lambda q: q % (N - 1) == N - 2)
    ok = all((not neg.get(q - N + 1, 0) or neg[q])
             and (not neg[q] or mk(q) or (neg.get(q - 1, 0) and neg.get(q - N, 0))) for q in neg)
    rec('Lemma 4', ok, x)
    # control: move the negative exponents to -rho-1
    if rho:
        f = lambda q: -rho - 1 if q == -rho else q
        for t in range(1 if k in ('E1', 'zero') else 0, T):
            if min(exponents(x, t + 1)[1]) < 0:
                try:
                    ok = star(x, X[t], standard(x, t + 1, f)) is None
                except Impossible:
                    ok = 'impossible'
                C['control: negative exponents -rho-1', ok] += 1
    # Section 8: right of the last 3 of X_(T-1) both words agree; cyclic gaps of the marks
    (w, o), (y, oy) = X[T - 1], X[T]
    K = T + (I == N - 2)
    last = max(m for m in range(-h, min(len(w) - o, len(y) - oy)) if w[o + m] != y[oy + m])
    if not (T == 1 and k == 'E1'):
        q = b - a
        rec('last difference of X_(T-1) and X_T', last + 1 == K * q - (a - D + rho if s > 0 else 2 * a - D), x)


def gaps(x):
    """Numbers of 0-runs between consecutive 2-runs in X_T with one long row block closing the circle."""
    a, N, s, D, I, e = x
    w, o = state(x, turns(x))
    seq, prev = [], None
    for ch in w:
        if ch != prev and ch in (0, 2):
            seq.append(ch)
        prev = ch
    g, n = [], 0
    for ch in seq:
        if ch == 2:
            g.append(n)
            n = 0
        else:
            n += 1
    g = g[1:]
    small = [j for j, z in enumerate(g) if z < N]
    return max(g) == N and small and small[-1] - small[0] + 1 == len(small)


if __name__ == '__main__':
    RANGE = ((1, 34), (2, 44), (3, 48), (4, 52), (5, 54), (6, 56), (7, 58), (8, 58), (9, 58))
    for D, H1 in RANGE:
        for x in classes(D, H1, coprime=False):
            C['classes, ' + ('coprime' if gcd(x[0], D) == 1 else 'gcd > 1')] += 1
            one(x)
            if kind(x) != 'E2':
                rec('Section 8: the gaps smaller than N are consecutive', bool(gaps(x)), x)
            else:
                w, o = state(x, turns(x))
                n = sum(1 for j in range(1, len(w)) if w[j] == 3 != w[j - 1])
                rec('Section 8: one run of 3 (E2)', n == 1, x)
    # Lemma 2: rows with random patterns
    random.seed(1)
    for a in range(2, 9):
        for D in range(1, a):
            for N in range(2, 6):
                for s in (1, -1):
                    b = (2 * N - 1) * a + s * D
                    for _ in range(5):
                        w = rows(a, N, s, D, [N] + [random.choice((N, N - 1)) for _ in range(9)] + [N])
                        ok = all(w[m] == mex(w[m - a], w[m - b], w[m + a]) for m in range(a + b, len(w) - a))
                        if s < 0 and N == 2 and 2 * D > a:
                            C['rows, N=2, s=-1, 2D>a (excluded in Lemma 2)', ok] += 1
                        else:
                            rec('Lemma 2, random rows', ok, (a, N, s, D))
    for k in sorted(C, key=str):
        print(*k if isinstance(k, tuple) else (k,), sep=' | ', end=' | %d\n' % C[k])
    print('failures:', bad)
