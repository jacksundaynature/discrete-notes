"""Checks each step of the proof of Theorem A of paper.md on words (sigma = +1, I = N-1, a < e < a+D).
words.py and check_words.py are those of AMR-2026-046; here only the first word is replaced.
A class is (a, N, 1, D, N-1, e). "control" marks inputs that were made wrong on purpose."""
from collections import Counter
import words
import check_words as cw

C, bad = cw.C, cw.bad
U = lambda a: [0] * a + [1] * a


def first(x, u=None):
    """X_0 with 2 and 3 exchanged at the last u = e-a places of the blocks named in Lemma 1."""
    a, N, s, D, I, e = x
    w, o = words.standard(x, 0)
    u = e - a if u is None else u
    put = []
    for q in range(N - 1):
        org = o + D + 2 * a * q                      # place of the coordinate 1 of unit q
        put += [(org + e - D - u + j, 3) for j in range(u)] + [(org + a + e - D - u + j, 2) for j in range(u)]
    org = o + 2 * D + 2 * a * (N - 1)                # the tail, which is marked
    put += [(org + e - 2 * D - u + j, 3) for j in range(u)] + [(org + e - D + 2 * a - u + j, 3) for j in range(u)]
    for m, ch in put:
        assert w[m] == 5 - ch, (x, m, ch)
        w[m] = ch
    return w, o


def explicit(x):
    """The word (3), from the anchor on."""
    a, N, s, D, I, e = x
    u, f = e - a, a + D - e
    V = [2] * (a - D) + [3] * u + [0] * f + [3] * (a - D) + [2] * u + [1] * f
    return [2] * D + V * (N - 1) + [2] * (a - D) + [3] * u + U(a) + [2] * f + [3] * u + (U(a) * N + [2] * D) * 3


def one(x):
    a, N, s, D, I, e = x
    T, rho, h, b = words.turns(x), -e % D, 2 * N * a + D, (2 * N - 1) * a + D
    X = [first(x)] + [words.standard(x, t) for t in range(1, T + 1)]
    v, A = words.first_turn(x, 3 * h), words.anchor(x)
    same = lambda w, o, d: all(w[o + j - A - d] == v[j] for j in range(-2 * h, 3 * h) if 0 <= o + j - A - d < len(w))
    w, o = X[0]
    y = explicit(x)
    n = min(len(y), len(w) - o)
    cw.rec('the word (3) is X_0 with the exchange', w[o:o + n] == y[:n], x)
    cw.rec('first word', same(w, o, 0), x)
    C['control: anchor moved by 1', same(w, o, 1)] += 1
    C['control: first word without the exchange', same(*words.standard(x, 0), 0)] += 1
    C['control: exchange of u-1 letters', same(*first(x, e - a - 1), 0)] += 1
    for t in range(T):
        cw.rec('(R) from X_t to X_(t+1)', words.star(x, X[t], X[t + 1]) is None, x + (t,))
        if t < T - 1:
            C['control: (R) from X_t to X_(t+2)', words.star(x, X[t], X[t + 2]) is None] += 1
    cw.rec('(R) from X_T to X_T', words.star(x, X[T], X[T]) is None, x)
    for t in range(T + 1):
        w, o = X[t]
        Z, ev, tau, i = words.exponents(x, t)
        f = cw.H(x, t)
        cw.rec('(H), t=0: exactly unit 0 fails' if t == 0 else '(H), t>=1', f == ([(1, 0)] if t == 0 else []), x + (t, f))
        cw.rec('phase, length below (t+2)h', (len(w) - 5 * h - o - 2 * N * a - e) % h == 0 and len(w) - 5 * h - o < (t + 2) * h, x + (t,))
        cw.rec('Lemma 3 of Part I', min(ev + [tau]) >= -rho and all(q >= 0 or q == -rho for q in ev + [tau])
               and (max(ev) > 0 if t < T else set(ev) == {-rho})
               and (t != T - 1 or sorted(ev) == [-rho] * (N - 2) + [D - rho]), x + (t,))
    (w, o), (y, oy) = X[T - 1], X[T]
    last = max(m for m in range(-h, min(len(w) - o, len(y) - oy)) if w[o + m] != y[oy + m])
    want = 4 * a + e + D if T == 1 else T * (b - a) - (a - D + rho)
    cw.rec('last difference of X_(T-1) and X_T, ' + ('T=1' if T == 1 else 'T>=2'), last + 1 == want, x)
    cw.rec('the gaps smaller than N are consecutive', gaps(X[T][0], N), x)


def gaps(w, N):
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
    return max(g) == N and bool(small) and small[-1] - small[0] + 1 == len(small)


n = Counter()
for D in range(2, 10):
    for a in range(D + 1, 4 * D + 4):
        for N in range(2, 6):
            if 2 * N * a + D <= 150:
                for e in range(a + 1, a + D):
                    x = (a, N, 1, D, N - 1, e)
                    n['classes'] += 1
                    n['T=1' if words.turns(x) == 1 else 'T>=2'] += 1
                    one(x)
print(*('%s: %d' % k for k in n.items()), sep=', ')
for k in sorted(C, key=str):
    print(*k, C[k], sep=' | ')
print('failures:', len(bad), dict(list(bad.items())[:3]))
