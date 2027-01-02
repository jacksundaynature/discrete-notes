"""Theorems 1 and 2: the alternating sign matrix A of size 6 with mu(A, I) = -2. Python 3, exact integers, standard library only.
Works with corner-sum matrices as in the definition; the description by words is not used for the order."""
import sys
from itertools import combinations
A = [[0,0,0,0,1,0],[0,0,1,0,-1,1],[0,0,0,0,1,0],[0,1,0,0,0,0],[1,-1,0,1,0,0],[0,1,0,0,0,0]]
I1 = [[1]]; S2 = [[0,1],[1,0]]
def oplus(A, B):
    p, q = len(A), len(B)
    return [r+[0]*q for r in A]+[[0]*p+r for r in B]
def is_asm(A):
    for L in A+[list(c) for c in zip(*A)]:
        nz = [v for v in L if v]
        if any(abs(v) > 1 for v in L) or sum(L) != 1 or nz[0] != 1 or any(a == b for a, b in zip(nz, nz[1:])): return False
    return True
def corner(A):
    n = len(A)
    return tuple(tuple(sum(A[a][b] for a in range(i) for b in range(j)) for j in range(n+1)) for i in range(n+1))
def pi(f, i):
    row = tuple(min(a+1, b) for a, b in zip(f[i-1], f[i+1]))
    return f[:i]+(row,)+f[i+1:]
def upset(f):
    el, idx, up = [f], {f: 0}, []
    for g in el:
        u = []
        for i in range(1, len(f)-1):
            h = pi(g, i)
            if h not in idx: idx[h] = len(el); el.append(h)
            u.append(idx[h])
        up.append(u)
    return el, idx, up
def closure(el, up):
    """U[a] = bit mask of all elements >= a"""
    order = sorted(range(len(el)), key=lambda a: -sum(map(sum, el[a]))); U = [0]*len(el)
    for a in order:
        m = 1 << a
        for b in up[a]:
            if b != a: assert U[b]; m |= U[b]
        U[a] = m
    return order, U
def bits(m):
    while m:
        l = m & -m; yield l.bit_length()-1; m ^= l
def mu_to_top(el, up):
    order, U = closure(el, up); mu = [None]*len(el); mu[order[0]] = 1
    for a in order[1:]: mu[a] = -sum(mu[b] for b in bits(U[a]) if b != a)
    return mu, order[0]
def act(f, J):
    """f . w_J : apply pi_i, i in J, until nothing changes"""
    while True:
        g = f
        for i in J: g = pi(g, i)
        if g == f: return f
        f = g
def sets(f):
    n = len(f)-1
    return '|'.join(''.join(str(i) for i in range(1, n+1) if f[i][j] > f[i-1][j]) for j in range(1, n))
def main():
    assert is_asm(A); f = corner(A); n = 6
    el, idx, up = upset(f); mu, top = mu_to_top(el, up)
    assert el[top] == corner([[int(i == j) for j in range(n)] for i in range(n)])
    print("A:", sets(f)); print("elements of [A,I]:", len(el), " mu(A,I) =", mu[0])
    D = [i for i in range(1, n) if pi(f, i) != f]; print("D(A) =", D)
    order, U = closure(el, up); K = [set() for _ in el]
    for r in range(len(D)+1):
        for J in combinations(D, r):
            for z in bits(U[idx[act(f, J)]]): K[z].add(frozenset(J))
    table = {}; bad = []
    for z in range(len(el)):
        F = sorted(''.join(map(str, sorted(J))) for J in K[z] if not any(J < L for L in K[z]))
        cone = any(all(J | {i} in K[z] for J in K[z]) for i in D)
        table.setdefault((cone, tuple(F)), []).append(z)
        if not cone and z: bad.append(z)
    print("complexes K(z), by facets, and number of z:")
    for (cone, F), zs in sorted(table.items(), key=lambda t: (-t[0][0], -len(t[1]), t[0][1])):
        print("  %-22s %3d  %s" % (','.join(F) or '(empty set only, z=A)', len(zs), "cone" if cone else "NOT A CONE"))
    print("z > A whose complex is not a cone:", [sets(el[z]) for z in bad])
    z0, = bad; e = sum((-1)**len(J) for J in K[z0])
    above = [sets(el[b]) for b in bits(U[z0])]; print("z0 =", sets(el[z0]), " e(z0) =", e, " elements >= z0:", sorted(above), " mu(z0,I) =", mu[z0])
    assert mu[0] == (-1)**len(D) - e*mu[z0] == -2
    for name, B, want in (("A+I1", oplus(A, I1), -2), ("A+S2", oplus(A, S2), 2), ("S2+A", oplus(S2, A), 2)):
        assert is_asm(B); e2, _, u2 = upset(corner(B)); m = mu_to_top(e2, u2)[0][0]; print(name, len(e2), m); assert m == want
if __name__ == "__main__": main()
