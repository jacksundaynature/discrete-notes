"""Exact checks of the two adversaries.  Standard library only, rational arithmetic, no floating point.
For every sequence of recipients (0/1 for each good) the program builds the true values that the adversary shows, checks that they depend
only on earlier decisions, that they are nonnegative and add up to 1, that the accuracy of both agents is EXACTLY the prescribed one, and
computes the largest a' for which the resulting allocation is a'-EFX."""
from fractions import Fraction as F
from itertools import product

def factor(v, al):
    r = None
    for i in (0, 1):
        own = sum((v[i][t] for t in range(len(al)) if al[t] == i), F(0))
        other = [v[i][t] for t in range(len(al)) if al[t] != i]
        if other:
            m = sum(other) - min(other)          # delete a good of least value (it may be 0)
            if m > 0: r = own / m if r is None else min(r, own / m)
    return r                                     # None: a'-EFX for every a'

def accuracy(p, v): return 1 - sum(abs(x - y) for x, y in zip(p, v)) / 2

def game(p, truth, T, eta):
    """truth(al) -> the two value vectors; returns (largest factor, number of sequences)"""
    worst = F(0); seen = {}; cnt = 0
    assert sum(p) == 1 and min(p) >= 0 and len(p) == T
    for al in product((0, 1), repeat=T):
        v = truth(al)
        for i in (0, 1):
            assert len(v[i]) == T and sum(v[i]) == 1 and min(v[i]) >= 0 and accuracy(p, v[i]) == eta
        for t in range(T):
            assert seen.setdefault(al[:t], (v[0][t], v[1][t])) == (v[0][t], v[1][t])      # online
        f = factor(v, al); assert f is not None
        worst = max(worst, f); cnt += 1
    return worst, cnt

# ---------- Theorem 1 ----------
def adversary1(b, m, eta):
    s = (1 - 2 * b) / m
    p1 = min(b, eta); z = eta - p1
    h = lambda j: max(F(0), z - (1 - b - j * s))
    p = [p1] + [h(j) - h(j - 1) for j in range(1, m + 1)] + [z]
    p.append(1 - sum(p))
    def truth(al):
        R = al[0]; j = next((k for k in range(1, m + 1) if al[k] != R), m)
        v = [None, None]
        v[R] = [b] + [F(0)] * m + [1 - b, F(0)]
        v[1 - R] = [b] + [s] * j + [F(0)] * (m - j) + [1 - b - j * s, F(0)]
        return v
    return p, truth, m + 3

def check1():
    games = seqs = 0
    for b, ms in [(F(1, 100), (4, 7)), (F(1, 10), (2, 5, 9)), (F(1, 4), (2, 4, 8)), (F(1, 3), (2, 6)), (F(2, 5), (1, 3)), (F(9, 20), (1, 4))]:
        for m in ms:
            s = (1 - 2 * b) / m
            bound = max(b, s) / (1 - b - s)
            for eta in (F(0), b / 2, b, b + F(1, 50), 2 * b, F(1, 3), F(1, 2), F(1, 2) + b / 2, F(1, 2) + b):
                w, c = game(*adversary1(b, m, eta), eta)
                assert w <= bound, (b, m, eta, w, bound)
                games += 1; seqs += c
    print(f"Theorem 1: {games} games, {seqs} sequences of recipients: accuracy exact, every allocation at most max(b,s)/(1-b-s)-EFX")
    # the example in the paper: a = 1/10, accuracy 1/2
    b, m = F(1, 20), 12
    w, c = game(*adversary1(b, m, F(1, 2)), F(1, 2))
    print(f"Example: b=1/20, m=12, accuracy 1/2: {c} sequences, best factor {w}, below 1/10: {w < F(1, 10)}")
    try:                                       # control: accuracy above 1/2+b is not possible with this construction
        game(*adversary1(F(1, 4), 4, F(4, 5)), F(4, 5)); bad = False
    except AssertionError: bad = True
    print(f"Control: accuracy 4/5 > 1/2+b with b=1/4 is rejected: {bad}")
    return w < F(1, 10) and bad

# ---------- Theorem 2 ----------
def adversary2(a, y):
    N = 2 + 3 * a
    p = [a - y * N, F(1), 1 + a, a, y * N]
    def truth(al):
        R = al[0]; v = [None, None]
        v[R] = [a, a, F(2), a, F(0)]
        v[1 - R] = [a, F(1), 2 * a, F(1), F(0)] if al[1] == R else [a, F(1), F(2), 2 * a - 1, F(0)]
        return [[x / N for x in w] for w in v]
    return [x / N for x in p], truth, 5

def check2():
    n = 0
    for a in sorted({F(p, q) for q in range(2, 31) for p in range(1, q) if 2 * p > q}):
        N = 2 + 3 * a
        for y in (F(0), a / N / 3, a / N):
            w, c = game(*adversary2(a, y), 1 - (1 - a) / N - y)
            assert w == a, (a, w); n += 1
    print(f"Theorem 2: {n} games with 32 sequences each: accuracy exact, best factor equal to a")
    return True

def compare():
    ok = True
    for i in range(1, 1000):
        a = F(i, 1000)
        suff = (1 - a) / (3 * (1 + a)); t1 = (1 - a) / (2 * (1 + a)); t2 = (1 - a) / (2 + 3 * a)
        ok &= suff < t1 and suff < t2 and t1 == 1 - (F(1, 2) + a / (1 + a))
        if a > F(1, 2):
            t9 = (1 - a) / min(6 * a, 4); ok &= t2 <= t9 and t2 < t1
    a = F(2, 3); ok &= (1 - a) / (2 + 3 * a) == (1 - a) / min(6 * a, 4)
    print(f"Comparison of the bounds for a = 1/1000, ..., 999/1000: {ok}")
    return ok

r = [check1(), check2(), compare()]
print('ALL OK' if all(r) else 'FAILED'); raise SystemExit(0 if all(r) else 1)
