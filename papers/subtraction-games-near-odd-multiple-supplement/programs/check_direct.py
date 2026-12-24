"""Theorem A and Proposition B against the least preperiod and period from the definition (direct.c).
  python3 check_direct.py path/to/direct"""
import random
import subprocess
import sys
from collections import Counter
from formula import predict

EXE, C, bad = sys.argv[1], Counter(), []


def direct(L):
    o = subprocess.run([EXE], input='\n'.join('%d %d %d' % q for q in L), capture_output=True, text=True, check=True).stdout
    R = [tuple(map(int, z.split())) for z in o.splitlines()]
    assert [z[:3] for z in R] == L
    return [z[3:] for z in R]


def value(a, N, D, f, c):
    """(T, l, p) from the second form of the formula, without a condition on c."""
    h = 2 * N * a + D
    Q = -(-(a - f) // D)
    T = N * Q - 1
    return T, c + a + h if T == 1 else T * (a + c) + ((N - 1) * Q - 1) * h + a, a + c


def run(tag, P, extra):
    J = []
    for a, N, D, f in P:
        T, h = value(a, N, D, f, 0)[0], 2 * N * a + D
        J += [(a, N, D, f, T, (T + 7 + k) * h - f) for k in extra]
    for (a, N, D, f, T, c), v in zip(J, direct([(a, (2 * N - 1) * a + D, c) for a, N, D, f, T, c in J])):
        b, h = (2 * N - 1) * a + D, 2 * N * a + D
        _, l, p = value(a, N, D, f, c)
        w = predict(a, b, c)
        ok = v == (l, p) and w == (N, D, f, T, l, p)
        C[tag, 'T=1' if T == 1 else 'T>=2', ok] += 1
        C['control: l+1', v[0] == l + 1] += 1
        if T == 1:
            C['control: the general formula for T=1', v[0] == a + c + h * ((N - 1) - 1) + a] += 1
        if not ok:
            bad.append((a, b, c, v, w))


run('Theorem A, a<=16, N<=5', [(a, N, D, f) for a in range(3, 17) for D in range(2, a) for N in range(2, 6)
                               for f in range(1, D)], (0, 1))
random.seed(59)
P = []
while len(P) < 500:
    N, D = random.randint(2, 8), random.randint(2, 30)
    a = random.randint(D + 1, 5 * D + 5)
    if a > 16 and a * N < 200:
        P.append((a, N, D, random.randint(1, D - 1)))
run('Theorem A, random', P, (0, 3))

# the smallest c: last M with c = Mh-f > b for which the formula is wrong, compared with T
J = []
for N in (2, 3, 4):
    for D in range(2, 8):
        for a in range(D + 1, 4 * D + 2):
            for f in range(1, D):
                T, h = value(a, N, D, f, 0)[0], 2 * N * a + D
                J += [(a, N, D, f, T, M, M * h - f) for M in range(1, T + 9)]
last = {}
for (a, N, D, f, T, M, c), v in zip(J, direct([(a, (2 * N - 1) * a + D, c) for a, N, D, f, T, M, c in J])):
    k = a, N, D, f
    last.setdefault(k, (T, 0))
    if v != value(a, N, D, f, c)[1:]:
        last[k] = T, M
print('classes for the smallest c:', len(last), ' last wrong M minus T:', dict(sorted(Counter(m - T for T, m in last.values()).items())))

# Proposition B
J = [(a, D, f, M) for a in range(3, 41) for D in range(2, a) for f in range(-1, D + 1) for M in (1, 2, 5)
     if M * (2 * a + D) - f > a + D]
for (a, D, f, M), v in zip(J, direct([(a, a + D, M * (2 * a + D) - f) for a, D, f, M in J])):
    c = M * (2 * a + D) - f
    ok = v == (0, a + c)
    if 0 < f < D:
        C['Proposition B', ok and predict(a, a + D, c) == (1, D, f, None, 0, a + c)] += 1
        if not ok:
            bad.append((a, a + D, c, v))
    elif f < 0:
        C['control: Proposition B with f=-1', ok] += 1
for k in sorted(C, key=str):
    print(*k if isinstance(k, tuple) else (k,), C[k], sep=' | ')
print('differences:', len(bad), bad[:5])
