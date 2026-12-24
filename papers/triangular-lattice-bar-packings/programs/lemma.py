"""Lemma 5 and its continuous form in Section 5, compared with the definition (exact arithmetic).
Controls: the bit e reversed; the discrete formula for e used for real starting points."""
from fractions import Fraction as F
from math import floor, ceil
V = {1: (1, 0), 2: (0, 1), 3: (1, 1)}

def cl(a, b):
    return -((-a)//b)

def hits(d, x, y, e, m, R):
    S = set()
    for i in R:
        for j in R:
            if d == 1:
                if x <= i < x+m and y-m < j <= y: S.add((2, i, j))
                if y-m < j <= y and x-y-e <= i-j < x-y-e+m: S.add((3, i, j))
            if d == 2:
                if y-m < i <= y and x <= j < x+m: S.add((1, i, j))
                if y-m < i <= y and x-y-e <= j-i < x-y-e+m: S.add((3, i, j))
            if d == 3:
                if y <= j < y+m and x-m < i-j <= x: S.add((1, i, j))
                if x+y+e <= i < x+y+e+m and -x-1-m < j-i <= -x-1: S.add((2, i, j))
    return S

def discrete(d, a, b, q):
    if d == 1: x, y = cl(a, q), cl(b, q)-1; return x, y, cl(a, q)-cl(b, q)-(a-b)//q
    if d == 2: x, y = cl(b, q), a//q; return x, y, x-y-cl(b-a-1, q)
    x, y = (a-b)//q, cl(b, q); return x, y, cl(a, q)-x-y

def real(d, a, b):
    if d == 1: x, y = ceil(a), floor(b); return x, y, x-y-ceil(a-b)
    if d == 2: x, y = ceil(b), floor(a); return x, y, x-y-ceil(b-a)
    x, y = floor(a-b), ceil(b); return x, y, ceil(a)-x-y

def crossed(m, d, a, b, R):
    S = set()
    for t in V:
        if t == d: continue
        (p, q), (r, z) = V[t], V[d]; D = -p*z+q*r
        for i in R:
            for j in R:
                X, Y = a-i, b-j; u = (-X*z+Y*r)/D; w = (p*Y-q*X)/D
                if 0 < u < m and 0 < w < m: S.add((t, i, j))
    return S

if __name__ == '__main__':
    n = bad = ctl = 0
    for m, Q in ((2, range(1, 6)), (4, range(1, 4))):
        for q in Q:
            K = m*q; R = range(-2*m-3, 2*m+4)
            for d in V:
                for a in range(-q, q):
                    for b in range(-q, q):
                        B = {(a+u*V[d][0], b+u*V[d][1]) for u in range(K)}
                        H = {(t, i, j) for t in V if t != d for i in R for j in R
                             if any((i*q+u*V[t][0], j*q+(t > 1)+u*V[t][1]) in B for u in range(K))}
                        x, y, e = discrete(d, a, b, q)
                        n += 1; bad += not (e in (0, 1) and hits(d, x, y, e, m, R) == H); ctl += hits(d, x, y, 1-e, m, R) != H
    print('lemma 5: cases %d wrong %d, reversed bit detected %d' % (n, bad, ctl))
    n = bad = ctl = 0
    P = [(F(2*i+1, 14), F(2*j+1, 10)) for i in range(-14, 14) for j in range(-10, 10)]
    for m in (2, 4):
        R = range(-2*m-2, 2*m+3)
        for a, b in P if m == 2 else P[::7]:
            if (a-b).denominator == 1: continue   # excluded in the proof (measure zero)
            for d in V:
                x, y, e = real(d, a, b)
                n += 1; bad += not (e in (0, 1) and hits(d, x, y, e, m, R) == crossed(m, d, a, b, R))
    for a, b in P:
        ctl += ceil(b)-floor(a)-ceil(b-a-F(1, 2)) not in (0, 1)
    print('segments: cases %d wrong %d, discrete bit out of range %d of %d' % (n, bad, ctl, len(P)))
