"""All intervals of ASM_n (n = 3..6) in the weak order, by monotone triangles of columns (M_1|...|M_{n-1}). Python 3, standard library only.
Compares mu(x,z) with the value predicted by the statement of Hamaker and Reiner; lists the complexes K_x(z) that are not cones."""
import sys
from itertools import combinations
from collections import Counter
def act(t, i): return tuple(m ^ (3 << i-1) if (m >> i & 1) and not (m >> i-1 & 1) else m for m in t)
def interlace(a, b, n):
    d = 0
    for i in range(n):
        d += (b >> i & 1)-(a >> i & 1)
        if d < 0 or d > 1: return False
    return d == 1
def longest(t, J):
    while True:
        u = t
        for i in J: u = act(u, i)
        if u == t: return t
        t = u
def show(t, n): return '|'.join(''.join(str(i+1) for i in range(n) if m >> i & 1) for m in t)
def run(n):
    T = [(1 << i,) for i in range(n)]
    for j in range(2, n): T = [t+(b,) for t in T for b in range(1 << n) if interlace(t[-1], b, n)]
    values = Counter(); differ = Counter(); notcone = Counter(); big = []; shapes = []
    for x in T:
        el = [x]; idx = {x: 0}; up = []
        for t in el:
            u = []
            for i in range(1, n):
                s = act(t, i)
                if s not in idx: idx[s] = len(el); el.append(s)
                u.append(idx[s])
            up.append(u)
        N = len(el); rank = [sum(i for m in t for i in range(n) if m >> i & 1) for t in el]
        order = sorted(range(N), key=lambda a: rank[a]); U = [0]*N
        for a in order:
            m = 1 << a
            for b in up[a]:
                if b != a: m |= U[b]
            U[a] = m
        mu = [0]*N; mu[0] = 1                       # mu(x, .): push values upwards
        for a in reversed(order):
            if mu[a]:
                m = U[a] ^ 1 << a
                while m: l = m & -m; mu[l.bit_length()-1] -= mu[a]; m ^= l
        D = [i for i in range(1, n) if up[0][i-1] != 0]; K = [set() for _ in el]; pred = [0]*N
        for r in range(len(D)+1):
            for J in combinations(D, r):
                z = idx[longest(x, J)]; pred[z] = (-1)**r; m = U[z]
                while m: l = m & -m; K[l.bit_length()-1].add(frozenset(J)); m ^= l
        for a in range(N):
            values[mu[a]] += 1
            if mu[a] != pred[a]: differ[(mu[a], pred[a])] += 1
            if abs(mu[a]) > 1: big.append((show(x, n), show(el[a], n), mu[a], N))
            if a and not any(all(J | {i} in K[a] for J in K[a]) for i in D):
                notcone[sum((-1)**len(J) for J in K[a])] += 1
                if n == 5: shapes.append(','.join(sorted(''.join(map(str, sorted(J))) for J in K[a] if not any(J < L for L in K[a]))))
    print("n=%d: %d matrices, %d intervals [x,z]; values of mu: %s" % (n, len(T), sum(values.values()), dict(sorted(values.items()))))
    print("  (mu, predicted) where they differ:", dict(sorted(differ.items())), " K_x(z), z>x, not a cone, by e_x(z):", dict(sorted(notcone.items())))
    for s, c in sorted(Counter(shapes).items()): print("  not a cone, facets", s, " times", c)
    for b in big: print("  x=%s z=%s mu=%d elements >= x: %d" % b)
for n in map(int, sys.argv[1:] or "3456"): run(n)
