#!/usr/bin/env python3
"""Small exact checks, independent of the C++ programs. Standard library only."""
import math, random
def rec(m, A, B):                       # C_m(a,b) for -1<=a<=A, 0<=b<=B, straight from the recurrence
    C = {(a, 0): m for a in range(A + 1)}
    C.update({(-1, b): 0 for b in range(B + 1)})
    for b in range(1, B + 1):
        for a in range(A + 1): C[a, b] = (C[a, b - 1] + C[a - 1, b]) // 2
    return C
def mu(a, b):
    m = 1
    while rec(m, a, b)[a, b] == 0: m += 1
    return m
# 1. the game itself: consecutive pairing with 2^K chips; exhaustive play with few chips
K = 12
level = {(0, 0): list(range(1, 2**K + 1))}
MU = {(a, b): mu(a, b) for a in range(9) for b in range(9) if a + b <= 8}
for s in range(K):
    for (a, b), L in level.items():
        if a + b <= 8: assert min(L) == MU[a, b]
    new = {}
    for (a, b), L in level.items():
        L.sort(); new.setdefault((a + 1, b), []).extend(L[0::2]); new.setdefault((a, b + 1), []).extend(L[1::2])
    level = new
print("consecutive pairing of 2^12 chips gives min{m: C_m>0} at all (a,b) with a+b<=8")
for N in range(2, 7):
    start = ((0, 0),) * N; seen = {start}; todo = [start]; low = {}
    while todo:
        S = todo.pop()
        for i, p in enumerate(S): low[p] = min(low.get(p, N), i + 1)
        for i in range(N):
            for j in range(i + 1, N):
                if S[i] == S[j]:
                    (a, b) = S[i]; R = list(S); R[i] = (a + 1, b); R[j] = (a, b + 1); R = tuple(R)
                    if R not in seen: seen.add(R); todo.append(R)
    assert all(low[p] >= MU[p] for p in low)
    assert all(low[a, b] == MU[a, b] for (a, b) in MU if 2**(a + b) <= N)
    print(f"all plays with {N} chips: {len(seen)} positions, {len(low)} vertices reached, no label below min{{m: C_m>0}}")
# 2. h(a) by the definition for a<=60
h = []
CC = {m: rec(m, 60, m) for m in range(2, 90)}
for a in range(61): h.append(max(m - 1 for m in CC if CC[m][a, m - 1] > 0))
print("h(0..60) =", *h); print("jumps of 2:", *[a for a in range(1, 61) if h[a] - h[a - 1] == 2])
# 3. exact solutions: T of Lemma 2 and the quadratic profiles of Lemma 6
T = lambda p, q: (p + q) // 2
rnd = random.Random(1)
for _ in range(300):
    k = rnd.randint(-6, 7); kap = k + rnd.uniform(0.01, 0.99); beta = rnd.uniform(-5, 5); R = 40
    j = (k + 1) // 2; even = k % 2 == 0
    th = kap - 2 * j if even else 2 * j - kap; be = beta if even else -beta
    q = {0: 0}
    for y in range(0, R): q[y + 1] = q[y] + math.floor(th * y + be)
    for y in range(0, -R, -1): q[y - 1] = q[y] - math.floor(th * (y - 1) + be)
    w = (lambda n, y: q[y] + j * (y * y + n)) if even else (lambda n, y: j * (y * y + n) - (n + y) // 2 - q[y])
    for n in range(-R, R):
        for y in range(-R + 1, R):
            if (n - y) % 2 == 0:
                assert w(n, y) == T(w(n - 1, y - 1), w(n - 1, y + 1))
                assert abs(w(n, y) - (kap * y * y / 2 + beta * y + k * n / 2)) <= 3 * abs(y) + 2
print("Lemma 6: 300 random quadratic profiles are exact solutions within 3|y|+2 of the quadratic")
# 4. Lemma 5: one antidiagonal decides
cnt = 0
for m in range(2, 61):
    C = rec(m, 2 * m, m)
    for n1 in range(1, 2 * m - 1):
        pts = [(n1 - b, b) for b in range(0, min(m, n1) + 1)]
        y0 = 0
        while y0 + 1 <= n1 and all(C[a, b] >= min(m - b, y0 + 1 - (b - a)) for a, b in pts): y0 += 1
        if y0 >= 1:
            for b in range(1, m):
                for a in range(max(0, b - y0 + 1, n1 - b), 2 * m + 1): assert C[a, b] >= 1
            cnt += 1
print("Lemma 5 tested for", cnt, "pairs (m, n1)")
# 5. the constants
Q = lambda z: 0.5 * math.erfc(z / math.sqrt(2))
def Qinv(p):
    a, b = -9.0, 9.0
    for _ in range(80):
        c = (a + b) / 2; a, b = (c, b) if Q(c) > p else (a, c)
    return a
c0, t0 = max((math.sqrt(t) * Qinv(t / 2), t) for t in (i / 10000 for i in range(1, 10000)))
print(f"c0 = {c0:.6f} at tau = {t0}")
E = lambda u: (1 + 2 * u * u) * math.erfc(u) - 2 / math.sqrt(math.pi) * u * math.exp(-u * u)
up = lambda t, x: Q(x / math.sqrt(t)) - t / 4 * E(x / math.sqrt(2 * t))
lo = lambda t, x: Q(x / math.sqrt(t)) + t / 4 * E(x / math.sqrt(2 * t)) - t / 2
M, tm = max((up(i / 50000, 0.06), i / 50000) for i in range(1, 100001))
print(f"max over t of Z(t,0.06) = {M:.6f} at t = {tm}; 0.06+sqrt(2 max) = {0.06 + math.sqrt(2 * M):.6f}")
print(f"z(0.273,0.591) = {lo(0.273, 0.591):.6f}")
Zt = lambda t, x: x * math.exp(-x * x / t / 2) / math.sqrt(2 * math.pi) / (2 * t**1.5) - Q(x / math.sqrt(t)) / 2
print(f"Z_t(t,0.06) at t=0.143: {Zt(0.143, 0.06):.6f}, at t=0.1431: {Zt(0.1431, 0.06):.6f}; Z(0.143,0.06) = {up(0.143, 0.06):.6f}")
assert Zt(0.143, 0.06) > 0 > Zt(0.1431, 0.06) and abs((up(0.1431, .06) - up(0.1429, .06)) / 0.0002 - Zt(0.143, .06)) < 1e-4
# 6. the two monotonicities at the end of Section 2
for m in range(1, 41):
    C, C1 = rec(m, 2 * m + 2, m + 2), rec(m + 1, 2 * m + 2, m + 3)
    for a in range(2 * m + 2):
        for b in range(m + 2): assert C[a, b] <= C[a + 1, b] and C1[a, b + 1] <= C[a, b]
print("C_m(a,b) <= C_m(a+1,b) and C_{m+1}(a,b+1) <= C_m(a,b) for m <= 40")
