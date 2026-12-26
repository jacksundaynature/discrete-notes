#!/usr/bin/env python3
"""Exact checks (fractions, standard library only).  Exit status 0 only if every check succeeds and every control behaves as stated.
F(rule,N,f): fixation probability of one mutant, averaged over the phase of introduction, when the relative fitness runs periodically through f."""
import sys, random
from fractions import Fraction as Q
from itertools import product
from math import comb
bad = 0
def check(ok, text):
    global bad
    print(("ok   " if ok else "FAIL ") + text); bad |= (not ok)
def row(rule, N, i, a):
    """distribution of the next number of mutants, from the definition of the rule"""
    d = [Q(0)] * (N + 1); w = a * i + N - i                       # w: total fitness
    if rule == "WF":
        p = a * i / w
        return [comb(N, k) * p ** k * (1 - p) ** (N - k) for k in range(N + 1)]
    if rule == "BD":    up, dn = a * i / w * Q(N - i, N), (N - i) / w * Q(i, N)
    elif rule == "BD*": up, dn = a * i / w * Q(N - i, N - 1), (N - i) / w * Q(i, N - 1)
    elif rule == "PC":  c = Q(2 * i * (N - i), N * (N - 1)); up, dn = c * a / (1 + a), c / (1 + a)
    elif rule == "EV":  up, dn = a / (1 + a), 1 / (1 + a)
    elif rule == "DB":  up, dn = Q(N - i, N) * a * i / (w - 1), Q(i, N) * (N - i) / (w - a)
    elif rule == "DBd": v = i / a + N - i; up, dn = (N - i) / v * Q(i, N - 1), i / a / v * Q(N - i, N - 1)
    d[i + 1], d[i - 1], d[i] = up, dn, 1 - up - dn
    return d
def solve(A, b):
    n = len(A); M = [r[:] + [x] for r, x in zip(A, b)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c]); M[c], M[p] = M[p], M[c]; z = M[c][c]; M[c] = [v / z for v in M[c]]
        for r in range(n):
            if r != c and M[r][c]: z = M[r][c]; M[r] = [x - z * y for x, y in zip(M[r], M[c])]
    return [M[r][n] for r in range(n)]
def averages(rule, N, f):
    n = N - 1; R = {a: [row(rule, N, i, a) for i in range(1, N)] for a in set(f)}
    back = lambda a, v: [R[a][i][N] + sum(R[a][i][j + 1] * v[j] for j in range(n)) for i in range(n)]
    def cycle(v):
        for a in reversed(f): v = back(a, v)
        return v
    c = cycle([Q(0)] * n); E = [cycle([Q(int(i == j)) for i in range(n)]) for j in range(n)]
    u = solve([[int(i == j) - (E[j][i] - c[i]) for j in range(n)] for i in range(n)], c); s = [Q(0)] * n
    for a in reversed(f): u = back(a, u); s = [x + y for x, y in zip(s, u)]
    return [x / len(f) for x in s]
def F(rule, N, f): return averages(rule, N, f)[0]
def W(w, p, m): return [p if c == "+" else m for c in w]
def effect(rule, N, f): return F(rule, N, f[::-1]) - F(rule, N, f)
RULES = ["BD", "BD*", "PC", "EV", "WF", "DB", "DBd"]; w0 = "++-+--"; two = Q(2); half = Q(1, 2)

check(all(any(w[::-1] == w[k:] + w[:k] for k in range(L)) for L in range(1, 6) for w in map("".join, product("+-", repeat=L))),
      "all binary words of length <= 5 are rotations of their reversals")
check(sum(all(w[::-1] != w[k:] + w[:k] for k in range(6)) for w in map("".join, product("+-", repeat=6))) == 12, "length 6: exactly the 12 rotations of ++-+-- and of its reversal are not")
x = [F("BD", 3, W(w, two, half)) for w in (w0, w0[::-1])]
check(x == [Q(137260506682, 404216942833), Q(137348574256, 404216942833)], "BD, N=3, r=2: the two exact values")
print("effect F(reversed)-F(word) for ++-+--, fitness 2 and 1/2:")
for rule in RULES:
    e = [effect(rule, N, W(w0, two, half)) for N in range(2, 9)]
    print("   %-4s" % rule, " ".join("N=%d: %.3e" % (N, float(v)) for N, v in zip(range(2, 9), e)))
    m = 4 if rule in ("DB", "DBd") else 3
    check(all((v != 0) == (N >= m) for N, v in zip(range(2, 9), e)), f"{rule}: effect for N={m}..8, none for smaller N")
p, q = Q(3), Q(5, 7)
for rule, N in [(r, 2) for r in RULES] + [("DB", 3), ("DBd", 3)]:
    check(all(effect(rule, N, W(w, p, q)) == 0 for L in (6, 7, 8) for w in product("+-", repeat=L)), f"{rule}, N={N}, fitness 3 and 5/7: no effect for all words of length 6, 7, 8")
random.seed(5); ok = True
for _ in range(60):
    f = [Q(random.randint(1, 9), random.randint(1, 9)) for _ in range(random.randint(1, 8))]
    ok &= F("DB", 3, f) == Q(2, 3) * sum(a / (1 + a) for a in f) / len(f)
check(ok, "DB, N=3: F = (2/3) mean of a/(1+a), 60 random fitness sequences")
f3 = [half, Q(1), Q(3)]; e = {(r, N): effect(r, N, f3) for r in RULES for N in (2, 3, 4)}
check([k for k in e if e[k] == 0] == [("BD", 2), ("BD*", 2), ("PC", 2), ("EV", 2), ("DB", 2), ("DB", 3), ("DBd", 2)], "three fitness values 1/2, 1, 3, period 3: effect for WF from N=2, DBd from N=3, DB from N=4, the others from N=3")
def coefficient(w, N):
    """Theorem 3"""
    a = [1 if c == "+" else -1 for c in w]; L = len(a); mu, nu = 1 - Q(6, N * N), 1 - Q(2, N * N)
    C = lambda j, k: Q(sum(a[t] * a[(t + j) % L] * a[(t + j + k) % L] for t in range(L)), L)
    s = sum(mu ** (j - 1) * nu ** (k - 1) * (C(j, k) - C(k, j)) for j in range(1, L + 1) for k in range(1, L + 1))
    return Q((N - 1) ** 2 * (N - 2), N ** 6) * s / ((1 - mu ** L) * (1 - nu ** L))
def closed(N):
    mu, nu = 1 - Q(6, N * N), 1 - Q(2, N * N)
    g = lambda z: (1 + z) * (1 + z * z + z ** 4)
    return Q(16 * (N - 1) ** 2 * (N - 2), 3 * N ** 8) * (1 + mu ** 2 * nu ** 2) / (g(mu) * g(nu))
check(all(coefficient(w0, N) == closed(N) > 0 for N in range(3, 60)), "Corollary: closed form of the coefficient for ++-+--, N=3..59")
h = Q(1, 10 ** 8); words = [w0, "++++-+---", "++--++--+-", "++---+++-"]; ok = True
for w in words:
    for N in range(3, 8):
        c = coefficient(w, N); d = effect("BD", N, W(w, 1 + h, 1 / (1 + h))) / h ** 3; ok &= c != 0 and abs(d / c - 1) < Q(1, 10 ** 6)
        wrong = coefficient(w[::-1], N); ok &= abs(d / wrong - 1) > 1
check(ok, "Theorem 3: agrees with exact values at r=1+1e-8 within 1e-6, for 4 words and N=3..7; control: the reversed word does not")
ok = True
for rule in RULES:
    f = lambda s: [1 / (1 - s * a + s * s * a * a / 2) for a in (3, -4, 1, 5, -2)]
    ok &= abs(effect(rule, 4, f(Q(1, 10 ** 6)))) < Q(1, 10 ** 15) and abs(effect(rule, 4, f(Q(1, 10 ** 6)))) > 0
check(ok, "Theorem 2: five fitness values, N=4, s=1e-6: effect not 0 but below 1e-15, all rules")
ok = all((lambda u, v: v[0] - u[0] == 1 - u[0] - u[-1])(averages(r, N, W(w0, two, half)), averages(r, N, W(w0[::-1], two, half))) for r in RULES for N in (3, 4, 5))
check(ok, "Remark: for ++-+-- the effect is 1 - F_1 - F_{N-1}, all rules, N=3,4,5")
print("RESULT", "FAILED" if bad else "all checks passed"); sys.exit(1 if bad else 0)
