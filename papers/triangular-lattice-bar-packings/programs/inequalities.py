"""The inequalities behind the lower bounds, tested on known maximal packings (integers and fractions only).
1. Lemma 2 (the identity) and the deficiency of each side >= d_k.
2. Theorem 6: for every translate p the weights of the bars that meet windows of Q, plus the weights for the missed windows, are >= T;
   the average of the first part is q^2 S per bar.
3. Proposition 8: the average weight per column of the strip, counted over one period and all heights, is S per bar, and at least mu in each strip.
Control: with one bar removed the packing is no longer maximal."""
import os
from fractions import Fraction as F
from packings import load, square, maximal, covered, HERE
from lemma import hits, V
DK = {2: 2, 3: 5, 4: 8, 5: 12, 6: 16, 7: 20, 8: 25, 9: 30}
PM = [(1, 0), (0, 1), (1, 1), (-1, 0), (0, -1), (-1, -1)]
add = lambda a, b: (a[0]+b[0], a[1]+b[1])
P = load() + [(4, 26, 3, [(1, 4), (2, 17), (3, 10)])] + [square(k) for k in range(2, 10)]

def sides(k, n, a, B):
    g = lambda z: (z[0]+a*z[1]) % n
    S = set(covered(k, n, a, B))
    def gap(z, w):
        for t in range(1, k+1):
            if g((z[0]+t*w[0], z[1]+t*w[1])) in S: return t-1
        raise ValueError
    tot = 0; low = []
    for d, x in B:
        u = V[d]; m = (-u[0], -u[1]); C = [(x+j*u[0], j*u[1]) for j in range(k)]
        tot += 2*(k-1)-gap(C[-1], u)-gap(C[0], m)
        for q in PM:
            if q not in (u, m) and add(u, q) in PM:
                low.append(sum(k-1-gap(z, w) for z in C for w in (q, add(u, q))))
    h = F(len(B), n)
    return 3 == h*(3*k*k-(k-1)**2-F(tot+sum(low), 2*len(B))), len(low) == 2*len(B) and min(low) >= DK[k]

bad = 0
for p in P: bad += sides(*p) != (True, True)
print('sides: packings %d wrong %d' % (len(P), bad))

def windows(name, T):
    L = [tuple(map(int, l.split())) for l in open(os.path.join(HERE, '..', 'data', name))]
    m, nn, S = L[0]; W = {l[:4]: l[4] for l in L[1:]}; h = m//2
    Q = {(t, i-h*V[t][0], j-h*V[t][1]) for t in V for i in range(-nn, nn+1) for j in range(-nn, nn+1) if abs(i-j) <= nn}
    R = range(-nn-m, nn+m+1); G = range(-nn-3*m-2, nn+3*m+3); tab = {}
    for d in V:
        for e in (0, 1):
            for x in G:
                for y in G:
                    H = frozenset(hits(d, x, y, e, m, R)) & Q
                    if H: tab[d, H] = W.get((d, e, x, y), 0)
    lam = {w: min(c for (d, H), c in tab.items() if w in H) for w in Q}
    n = bad = 0
    for k, N, a, B in P:
        if k % m or k > 6: continue
        q = k//m; g = lambda x, y: (x+a*y) % N; own = {}
        for i, (d, x) in enumerate(B):
            for u in range(k): own[g(x+u*V[d][0], u*V[d][1])] = (i, u)
        tot = 0; low = None
        for p in range(N):
            hit = {}; miss = 0
            for w in Q:
                t, i, j = w; x0, y0 = i*q, j*q+(t > 1); ok = False
                for u in range(k):
                    x, y = x0+u*V[t][0], y0+u*V[t][1]; o = own.get((p+g(x, y)) % N)
                    if o and B[o[0]][0] != t:
                        d = B[o[0]][0]; ok = True; hit.setdefault((d, x-o[1]*V[d][0], y-o[1]*V[d][1]), set()).add(w)
                if not ok: miss += lam[w]
            c = sum(tab[key[0], frozenset(H)] for key, H in hit.items()); tot += c; low = c+miss if low is None else min(low, c+miss)
        n += 1; bad += not (low >= T and tot == q*q*S*len(B))
    print('%s: packings %d wrong %d, Lambda %s' % (name, n, bad, [sum(v for w, v in lam.items() if w[0] == t) for t in V]))

def strip(k):
    L = [list(map(int, l.split())) for l in open(os.path.join(HERE, '..', 'data', 'strip_k%d.txt' % k))]; (K, H, S, mu), A, W = L; n = bad = 0
    assert K == k and len(A) == H and len(W) == H+k-1
    for kk, N, a, B in P:
        if kk != k: continue
        # the strip 0 <= y < H shifted by p: bars of direction 1 in row y, bars of directions 2, 3 with lowest row s, first cells in the columns 0..N-1
        v = [sum(A[y]*((1, (p+x+a*y) % N) in B) for x in range(N) for y in range(H))
             + sum(W[s+k-1]*((d, (p+x+a*s) % N) in B) for x in range(N) for s in range(1-k, H) for d in (2, 3)) for p in range(0, N*a, a)]
        n += 1; bad += not (all(c >= mu*N for c in v) and sum(v) == N*S*len(B))
    print('strip k %d: packings %d wrong %d' % (k, n, bad))

windows('windows_21.txt', 12); windows('windows_57.txt', 210)
strip(3); strip(4); strip(5)
c = [not maximal(k, n, a, B[:j]+B[j+1:]) for k, n, a, B in P for j in range(len(B))]
print('controls: removed bars detected %d of %d' % (sum(c), len(c)))
