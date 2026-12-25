"""Second check of the certificates with 111 and 141 windows (Section 4). The windows hit by a position are computed from the crossings of real segments
(exact fractions), not from the table of Lemma 5; the least weight is found by a separate program (windows_second.cpp: sorted lists, another order of the windows).
Usage: windows_second.py CERTIFICATE DUAL T PROGRAM.  Exit status 0 only if the input is valid and the search was completed."""
import subprocess, sys
from fractions import Fraction as F
from math import ceil, floor
V = {1: (1, 0), 2: (0, 1), 3: (1, 1)}
L = open(sys.argv[1]).read().split('\n'); m, nw, S = map(int, L[0].split()); C = {tuple(map(int, l.split()[:4])): int(l.split()[4]) for l in L[1:] if l}
Q = sorted(tuple(map(int, l.split()[:3])) for l in open(sys.argv[2]).read().split('\n')[1:] if l); assert len(Q) == nw == len(set(Q))
def name(d, a, b):
    if d == 1: x, y = ceil(a), floor(b); return d, x-y-ceil(a-b), x, y
    if d == 2: x, y = ceil(b), floor(a); return d, x-y-ceil(b-a), x, y
    x, y = floor(a-b), ceil(b); return d, ceil(a)-x-y, x, y
def crossed(d, a, b):      # a, b in thirds; open segments that cross in inner points
    r = []
    for n, (t, i, j) in enumerate(Q):
        if t == d: continue
        (p, q), (u, v) = V[t], V[d]; D = u*q-v*p; X, Y = 3*i-a, 3*j-b      # (a,b)+s(u,v) = 3(i,j)+z(p,q)
        s, z = X*q-Y*p, X*v-Y*u
        if D < 0: s, z = -s, -z
        if 0 < s < 3*m and 0 < z < 3*m: r.append(n)
    return r
R = 16; pos = {}
for d in V:
    for x in range(-R, R):
        for y in range(-R, R):
            for f, g in ((1, 2), (2, 1)):
                a, b = 3*x+f, 3*y+g; k = name(d, F(a, 3), F(b, 3)); assert k not in pos; pos[k] = crossed(d, a, b)
assert all(k in pos and pos[k] for k in C) and not any(pos[k] for k in pos if max(abs(k[2]), abs(k[3])) > 13 and max(map(abs, (k[2]-k[3], k[2]+k[3]))) > 26)
sums = {}
for (d, e, x, y), w in C.items(): assert w > 0; sums[d, e] = sums.get((d, e), 0)+w
assert len(sums) == 6 and set(sums.values()) == {S}
lam = [0, 0, 0]
for n, (t, i, j) in enumerate(Q): lam[t-1] += min(C.get(k, 0) for k in pos if n in pos[k])
print('patterns from the geometry:', sum(1 for k in pos if pos[k]), 'sums', set(sums.values()), 'Lambda', lam)
mid = lambda q: (q[1]+m//2*V[q[0]][0], q[2]+m//2*V[q[0]][1])
o = sorted(range(nw), key=lambda n: (mid(Q[n])[0]**2-mid(Q[n])[0]*mid(Q[n])[1]+mid(Q[n])[1]**2, Q[n][0], mid(Q[n]))); rk = {n: i for i, n in enumerate(o)}
Y = {tuple(map(int, l.split()[:3])): int(l.split()[3]) for l in open(sys.argv[2]).read().split('\n')[1:] if l}; M = int(open(sys.argv[2]).readline())
assert M > 0 and all(z >= 0 for z in Y.values()), 'invalid pruning numbers'
P = [(C.get(k, 0), [rk[n] for n in pos[k]]) for k in pos if pos[k]]; assert all(sum(Y[Q[o[n]]] for n in p) <= M*c for c, p in P)
inp = '%d %d %d %s\n' % (nw, len(P), M, sys.argv[3])+' '.join(str(Y[Q[n]]) for n in o)+'\n'+'\n'.join('%d %d %s' % (c, len(p), ' '.join(map(str, p))) for c, p in P)
r = subprocess.run([sys.argv[4]], input=inp, capture_output=True, text=True)
print(r.stdout.strip())
assert r.returncode == 0, 'the search was not completed'
