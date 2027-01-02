"""Random lists satisfying the Parry condition (P): checks of Lemma 1, Theorems 3 and 4 and Corollary 5. Exact rationals."""
import random
from fractions import Fraction as F
random.seed(20270102)
Z = (0,) * 40
pad = lambda w: (tuple(w) + Z)[:40]   # lexicographic comparison of finite words, all of length <= 20

def random_list(n, maxdigit, maxlen, period=None):
    """a_0..a_{n-1}: finite words with (P0) and a^{(j)} < a_{l+j}; indices beyond n-1 (or mod period) also have admissible words."""
    while True:
        if period:
            a = [[random.randint(0, maxdigit) for _ in range(random.randint(1, maxlen))] for _ in range(period)]
            ok = all(pad(w) > pad([1]) and w[0] >= 1 and w[-1] for w in a) and all(
                pad(a[i][j:]) < pad(a[(i + j) % period]) for i in range(period) for j in range(1, len(a[i])))
            if ok: return [a[i % period] for i in range(n)]
        else:
            a = [None] * n
            for l in range(n - 1, -1, -1):
                while True:
                    w = [random.randint(0, maxdigit) for _ in range(random.randint(1, maxlen))]
                    if w[0] >= 1 and w[-1] and pad(w) > pad([1]) and all(l + j >= n or pad(w[j:]) < pad(a[l + j]) for j in range(1, len(w))): break
                a[l] = w
            return a

def solve(a, M, end):                 # x_l = sum a_{l,j} x_{l+j} for l < M from given values at M, M+1, ...
    x = {M + i: F(v) for i, v in enumerate(end)}
    for l in range(M - 1, -1, -1): x[l] = sum(d * x.get(l + j + 1, 0) for j, d in enumerate(a[l]) if d)
    return x

def greedy_ok(a, x, upto):
    for l in range(upto):
        r = F(1)
        for j, d in enumerate(a[l]):
            r *= x[l + j] / x[l + j + 1]
            if r.numerator // r.denominator != d: return False
            r -= d
        if r: return False
    return True

lists = tails = 0; worst = {}
for maxdigit, maxlen in ((1, 4), (2, 3), (3, 4), (5, 5)):
    w0 = 0.0
    for _ in range(60):
        n = 60; a = random_list(n, maxdigit, maxlen); M = n - maxlen
        x = solve(a, M, [1])                                # the truncated vector g of Section 5
        for l in range(M):                                  # Lemma 1 for the tails
            for i in range(1, len(a[l])):
                if l + i <= M:
                    assert sum(a[l][j - 1] * x.get(l + j, 0) for j in range(i + 1, len(a[l]) + 1)) <= x[l + i]; tails += 1
        vals = []                                           # contraction: all unit vectors as end
        for e in range(maxlen):
            z = solve(a, M, [int(i == e) for i in range(maxlen)])
            if z[0]: vals.append(z[1] / z[0])          # (an index that no word reaches gives 0)
        w0 = max(w0, float(max(vals) - min(vals)))
        # the truncated vector gives the prescribed greedy expansions far from the end
        x = solve(a, n - 1, [1]); assert greedy_ok(a, x, 20)
        lists += 1
    worst[maxdigit, maxlen] = w0
print(lists, "random non-periodic lists:", tails, "tail inequalities of Lemma 1 hold; prescribed greedy expansions of 1 at positions 0..19 in every case")
for k, v in worst.items(): print("digits <= %d, length <= %d: after 55 or more positions the value x_1/x_0 is determined up to %.1e" % (k + (v,)))
cnt = 0
for p in (1, 2, 3, 4):
    for _ in range(25):
        a = random_list(200, 3, 4, p); x = solve(a, 190, [1])
        b = [x[i] / x[i + 1] for i in range(3 * p)]
        assert all(abs(b[i] - b[i + p]) < F(1, 10 ** 12) for i in range(2 * p)) and min(b) > 1; cnt += 1
print(cnt, "random periodic lists (p <= 4): the base is p-periodic up to 1e-12, as in Corollary 5")
# Theorem 4 (b): 2 0^w for l >= 0 and 1 0^{2n-1} 1 0^w at l = -n
x = {l: F(1, 2 ** l) for l in range(0, 200)}
for n in range(1, 150): x[-n] = x[-n + 1] + x[n + 1]
assert x[-149] < F(3, 2)
for n in range(1, 40):
    r = F(1); out = []
    for i in range(-n, n + 1):
        r *= x[i] / x[i + 1]; d = r.numerator // r.denominator; r -= d; out.append(d)
    assert r == 0 and out == [1] + [0] * (2 * n - 1) + [1]
print("Theorem 4 (b): expansions as prescribed for n < 40; 3/2 - x_{-149} = 2^-150:", F(3, 2) - x[-149] == F(1, 2 ** 150))
