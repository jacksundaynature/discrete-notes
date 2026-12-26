"""lambda: trees (lambda<m iff m>=Delta), K_{a,b} with b>a: (b-1)/a, comparison with spanning trees of small degree"""
from rc import *
def trees(n): return [g for g in graphs(n) if len(g) == n-1]
c = 0
for n in range(2, 7):
    for t in trees(n):
        l = lam(n, t)[0]; D = max(sum(v in e for e in t) for v in range(n)); c += 1
        assert D-1 <= l <= D-1+F(D+1, 1) and all((l < m) == (m >= D) for m in range(2, 9)), (t, l)
print('trees of order 2..6:', c, 'all agree with m>=Delta')
for a in range(1, 5):
    for b in range(a+1, 9-a+0):
        l = lam(a+b, [(i, a+j) for i in range(a) for j in range(b)])[0]; print('K', a, b, l); assert l == F(b-1, a)
def mindeg(n, g):
    best = n
    for t in combinations(g, n-1):
        if ncomp(n, t) == 1: best = min(best, max(sum(v in e for e in t) for v in range(n)))
    return best
for n in range(2, 7):
    G = graphs(n); q = 0; ex = None
    for g in G:
        l = lam(n, g)[0]; d = mindeg(n, g); m0 = max(2, l.numerator//l.denominator+1); assert m0 <= max(2, d)
        if m0 < d: q += 1; ex = ex or (g, str(l), d)
    print('order', n, 'graphs', len(G), 'threshold strictly below best spanning-tree degree:', q, ex)
