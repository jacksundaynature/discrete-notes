"""Theorem 1, Propositions 2, 3 against the least preperiod and period computed from the definition by direct.c.
  python3 check_theorem.py path/to/direct"""
import random
import subprocess
import sys
from collections import Counter
from math import gcd
from formula import locate, predict
from words import abhr, base, classes, kind, mex, theorem, turns

EXE, C, bad = sys.argv[1], Counter(), []


def direct(L):
    o = subprocess.run([EXE], input='\n'.join('%d %d %d' % q for q in L), capture_output=True, text=True).stdout
    R = [tuple(map(int, z.split())) for z in o.splitlines()]
    assert [z[:3] for z in R] == L
    return [z[3:] for z in R]


def smallest(x, extra=0):
    a, b, h, r = abhr(x)
    return (turns(x) + 6 + extra) * h + r % h


def run(tag, P, extra=0):
    L = [(*abhr(x)[:2], smallest(x, extra)) for x in P]
    for x, (a, b, c), v in zip(P, L, direct(L)):
        w, T, k, h = theorem(x, c), turns(x), kind(x), a + b
        C[tag, k, 'T=%d' % T if T < 2 else 'T>=2', v == w] += 1
        C['control: l+1', v == (w[0] + 1, w[1])] += 1
        if v != w:
            bad.append((tag, x, c, v, w))
        if T == 1 and k in ('E1', 'E2'):
            a, N, s, D, I, e = x
            z = c + h + (a - D if k == 'E1' else D) - (a - e)
            C['control: formulas of E1 and E2 exchanged' + (', a = 2D' if a == 2 * D else ''), v[0] == z] += 1
            C['control: general formula in the exceptional case', v[0] == T * (b + c) - (a - e) + (
                -3 * a if I <= N - 3 else b - 4 * a) + D] += 1


# Theorem 1
allc = [x for D in range(1, 44) for x in classes(D, 44, coprime=False)]
run('h<=44, all classes with gcd(a,D)=1', [x for x in allc if gcd(x[0], x[3]) == 1])
run('h<=44, all classes with gcd(a,D)>1', [x for x in allc if gcd(x[0], x[3]) > 1])
random.seed(1224)
big = [x for D in range(2, 20) for x in classes(D, 190, 40, coprime=False) if abhr(x)[2] > 130]
run('130<h<=190, D<20, a<40, sample', random.sample(big, 900))
run('130<h<=190, D<20, a<40, E1 and E2 with T<=1', [x for x in big if kind(x) in ('E1', 'E2') and turns(x) <= 1])
mid = [x for D in range(1, 30) for x in classes(D, 130, 45, coprime=False) if abhr(x)[2] > 44]
run('44<h<=130, E1 and E2 with T<=1, sample, c larger by 3h',
    random.sample([x for x in mid if kind(x) in ('E1', 'E2') and turns(x) <= 1], 700), 3)
run('44<h<=130, c = 0 mod h, sample', random.sample([x for x in mid if kind(x) == 'zero'], 300))

# Propositions 2 and 3 with Corollary 4 (every residue for D = 1)
L, W = [], []
for a in range(2, 24):
    for b in range(2 * a + 1, 72 - a):
        h, m = a + b, b % (2 * a)
        if m == 0 or m == a:
            continue
        for r in range(h) if m in (a - 1, a + 1) else (a, b):
            for n in range(3):
                c0 = b + 1 if r in (a, b) else b + 2 * h
                x = locate(a, b, r)
                if x:
                    c0 = (turns(x[0]) + 6) * h
                    if n:
                        break
                c = c0 + (r - c0) % h + n * h
                L.append((a, b, c))
                W.append(predict(a, b, c))
for q, v, w in zip(L, direct(L), W):
    ok = w is not None and v == w[2:]
    D = 'D=1' if q[1] % (2 * q[0]) in (q[0] - 1, q[0] + 1) else 'D>1'
    C['h<72, ' + D, w and ' '.join(w[0].split()[:2]), ok] += 1
    if not ok:
        bad.append((q, v, w))
# first step of Proposition 3
for a in range(2, 14):
    for N in range(2, 7):
        for s in (1, -1):
            b = (2 * N - 1) * a + s
            h = a + b
            for r in range(h):
                w = predict(a, b, 9 * h + r)
                if w and w[0] == 'Proposition 3':
                    g0 = base(a, b)
                    v = {j: g0[(j + r) % h] for j in range(-b, 0)}
                    for j in range(5 * h):
                        v[j] = mex(v[j - a], v[j - b], g0[j % h])
                    C['Proposition 3, v(b+j) = g0(j)', all(v[b + j] == g0[j % h] for j in range(5 * h - b))] += 1


def manabe(a, b, r):
    """Manabe, arXiv:2609.05358, Table 1, rows with b > 2a, a not a divisor of b: least period, or None if not pure."""
    k, e = divmod(b, a)
    if r in (a, b):
        return 'a+b'
    if r == b - 2 * a:
        return 'a+c'
    if (k % 2 and e <= r % (2 * a) <= a) or (k % 2 == 0 and a <= r % (2 * a) <= a + e and r <= b + e):
        return 'b+c'


for D in range(1, 20):
    for x in classes(D, 190, 40, coprime=False):
        a, b, h, r = abhr(x)
        if gcd(gcd(a, b), r) == 1:
            C['Table 1 of [M], classes of Theorem 1', manabe(a, b, r % h) == ('a+c' if turns(x) == 0 else None)] += 1
pairs = set()
for a in range(2, 24):
    for b in range(2 * a + 1, 72 - a):
        if b % (2 * a) in (a - 1, a + 1):
            pairs.add((a, b))
            for r in range(a + b):
                w = predict(a, b, 10 ** 6 * (a + b) + r)
                C['Table 1 of [M], D=1, h<72, all residues',
                  manabe(a, b, r) == ('a+b' if w[0] == 'Proposition 2' else 'b+c' if w[0] == 'Proposition 3'
                                      else 'a+c' if w[1] == 0 else None)] += 1
for a in range(2, 16):                    # the residues that remain open, end of Section 1
    for N in range(2, 6):
        for D in range(1, a):
            for s in (1, -1):
                b = (2 * N - 1) * a + s * D
                h = a + b
                for r in range(h):
                    m = r % (2 * a)
                    left = (0 < m < D or a < m < a + D) if s > 0 else (a - D < m < a or 2 * a - D < m or r > h - D)
                    known = bool(locate(a, b, r)) or manabe(a, b, r) is not None
                    C['open residues as listed in Section 1', left and r not in (a, b), left != known or r in (a, b)] += 1
print('pairs (a, b) with D=1, h<72:', len(pairs))
for k in sorted(C, key=str):
    print(*k if isinstance(k, tuple) else (k,), sep=' | ', end=' | %d\n' % C[k])
print('games:', sum(v for k, v in C.items() if k[0].startswith(('h<', '44', '130'))), ' differences:', len(bad), bad[:5])
