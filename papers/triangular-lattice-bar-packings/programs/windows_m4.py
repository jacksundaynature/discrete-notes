"""The certificates with 111 and 141 windows (m = 4), integers and fractions only.
1. Theorem 6 on known maximal packings: for every translate the weight is >= T, the average is q^2 S per bar. Control: one weight changed.
2. Comparison of the explicit bounds of Theorem 1 and Theorem 6.
Usage: windows_m4.py ; windows_m4.py control DIR writes a certificate with 3000 units moved between two positions (the sums stay S) and pruning numbers that are valid for it."""
import os
import sys
from fractions import Fraction as F
DATA = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data')
from packings import load, square
from lemma import hits, V
rows = lambda name: [tuple(map(int, l.split())) for l in open(os.path.join(DATA, name)) if l.strip()]
def load_certificate(n):
    global L, m, S, W, DU, Q, T
    L = rows('windows_%d.txt' % n); m, nw, S = L[0]; W = {l[:4]: l[4] for l in L[1:]}; DU = rows('windows_%d_dual.txt' % n); Q = {l[:3] for l in DU[1:]}; T = {111: 106975, 141: 108682}[n]
    N = lambda a, b: a*a-a*b+b*b; far = {111: {(9, 3), (9, 6)}, 141: {(9, 3), (9, 6), (12, 0), (13, 2), (13, 5)}}[n]     # the sets of Section 4
    assert m == 4 and len(Q) == nw == n and Q == {(t, a-2*V[t][0], b-2*V[t][1]) for t in V for a in range(-9, 10) for b in range(-9, 10)
        if N(a, b) <= 7 or (N(a, b), abs(N(a+V[t][0], b+V[t][1])-N(a, b)-1)) in far}
if sys.argv[1:2] == ['control']:
    load_certificate(111); a, b = (1, 0, -2, -1), (1, 0, -8, -4); W2 = {**W, a: W[a]-3000, b: W[b]+3000}; H = hits(a[0], a[2], a[3], a[1], m, range(-12, 13))
    open(os.path.join(sys.argv[2], 'moved'), 'w').write('%d %d %d\n' % L[0]+''.join('%d %d %d %d %d\n' % (*k, w) for k, w in W2.items()))
    open(os.path.join(sys.argv[2], 'moved_dual'), 'w').write('%d\n' % DU[0]+''.join('%d %d %d %d\n' % (*l[:3], l[3]*W2[a]//W[a] if l[:3] in H else l[3]) for l in DU[1:]))
    sys.exit()
def run(W, k, N, a, B):
    q = -(-k//m); K = m*q; g = lambda x, y: (x+a*y) % N; tot = 0; low = None; R = range(-12, 13); cnt = {}
    for d, x in B: cnt[d, x % N] = cnt.get((d, x % N), 0)+1
    for p in range(N):
        s = 0; got = set()
        for d in V:
            for x in range(-12*q-K, 12*q+1):
                for y in range(-12*q-K, 12*q+1):
                    if (d, (p+g(x, y)) % N) in cnt:
                        if d == 1: X, Y = -(-x//q), -(-y//q)-1; e = -(-x//q)+(-y//q)-(x-y)//q
                        elif d == 2: X, Y = -(-y//q), x//q; e = X-Y+(-(y-x-1)//q)
                        else: X, Y = (x-y)//q, -(-y//q); e = -(-x//q)-X-Y
                        s += W.get((d, e, X, Y), 0); got |= hits(d, X, Y, e, m, R) & Q
        miss = sum(lam[w] for w in Q-got); tot += s; low = s+miss if low is None else min(low, s+miss)
    return low, tot == q*q*S*len(B)
P = [p for p in load()+[square(k) for k in range(2, 9)] if p[0] <= 8]; LA = {}
for c in (111, 141):
    load_certificate(c); G = range(-25, 26); lam = {w: 10**9 for w in Q}
    for d in V:
        for e in (0, 1):
            for x in G:
                for y in G:
                    for w in hits(d, x, y, e, m, range(-12, 13)) & Q: lam[w] = min(lam[w], W.get((d, e, x, y), 0))
    LA[c] = [sum(v for w, v in lam.items() if w[0] == t) for t in V]; print('windows_%d.txt: Lambda' % c, LA[c]); n = bad = 0
    for p in P: low, ok = run(W, *p); n += 1; bad += not (ok and low >= T)
    print('windows_%d.txt: packings %d wrong %d' % (c, n, bad))
    k, N, a, B = next(p for p in P if p[0] == 4); key = next(iter(W)); print('control for %d: one weight larger by 1, average correct:' % c, run({**W, key: W[key]+1}, k, N, a, B)[1])
def bound(k, T, La): q = -(-k//4); return F(k*T, q*q*10**6+La*(4*q+k-1))
new = lambda k: bound(k, 106975, 150111)
new2 = lambda k: bound(k, 108682, 190426)
def old(k): q = -(-k//2); return F(210*k, 510*q*q+187*(2*q+k-1))
A = lambda k: F(3*k, 2*k*k+1)
def dk(k):
    f = [1, 1]; D = k-1
    while f[-1] <= k: f.append(f[-1]+f[-2])
    return D+sum(k+1-x for x in f[2:] if x <= k)
d = lambda k: F(3*k, 2*k*k+2*k-1-dk(k)); four = range(4, 3000, 4); R = range(10, 61)
print('111 windows, k divisible by 4: larger than (a) exactly from', [k for k in four if new(k) > A(k)] == list(range(36, 3000, 4)) and 36, 'and larger than the bound for even k exactly from', [k for k in four if new(k) > old(k)] == list(range(48, 3000, 4)) and 48)
print('Theorem 1(d) is the largest for', [k for k in R if d(k) > max(A(k), old(k), new(k), new2(k))] == [*range(10, 52), 53, 54, 55, 57, 59] and '10 to 51, 53, 54, 55, 57, 59')
print('111 windows: the largest for', [k for k in R if new(k) > max(A(k), old(k), d(k), new2(k))], 'up to 60')
print('141 windows, k divisible by 4: larger than the other three exactly from', [k for k in four if new2(k) > max(A(k), old(k), new(k))] == list(range(76, 3000, 4)) and 76)
print('Theorem 6, k = 10, 20, ..., 60:', *['%.4f' % float(k*max(old(k), new(k), new2(k))) for k in range(10, 61, 10)])
