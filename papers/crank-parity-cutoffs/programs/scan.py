"""Exact sign witnesses for success, Hankel determinants for failure."""
from math import comb
from gmpy2 import mpz
import numpy as np


def counts(limit):
    # Euler's pentagonal expansion, and E(q) times the alternating theta series.
    euler = [(0, 1)]
    for i in range(1, limit + 1):
        if i*(3*i-1)//2 > limit:
            break
        for j in (i*(3*i-1)//2, i*(3*i+1)//2):
            if j <= limit:
                euler.append((j, (-1)**i))
    rhs = [0]*(limit+1)
    for j, a in euler:
        rhs[j] += a
        r = 1
        while j+r*r <= limit:
            rhs[j+r*r] += 2*a*(-1)**r
            r += 1
    p, diff = [], []
    for n in range(limit+1):
        u, v = mpz(n == 0), mpz(rhs[n])
        for j, a in euler[1:]:
            if j > n:
                break
            u -= a*p[n-j]
            if 2*j <= n:
                v -= a*diff[n-2*j]
        assert (u-v) % 2 == 0
        p.append(u)
        diff.append(v)
    return [[(u+s*v)//2 for u,v in zip(p,diff)] for s in (1,-1)]


def literal(n, largest, parts=()):
    if n == 0:
        ones = parts.count(1)
        crank = sum(t > ones for t in parts)-ones if ones else parts[0]
        return (int(crank % 2 == 0), int(crank % 2 == 1))
    pairs = [literal(n-t,t,parts+(t,)) for t in range(1,min(n,largest)+1)]
    return tuple(map(sum,zip(*pairs)))


def determinant_sign(a):
    # Monic polynomial for leading coefficient times each root.
    d = len(a)-1
    c = [mpz(1)] + [a[d-i]*a[d]**(i-1) for i in range(1,d+1)]
    s = [mpz(d)]
    for h in range(1,2*d-1):
        s.append(-sum(c[i]*s[h-i] for i in range(1,min(h,d)+1)))
        if h <= d:
            s[h] += (d-h)*c[h]
    mat = [s[i:i+d] for i in range(d)]
    prev = 1
    for i in range(d-1):
        pivot = mat[i][i]
        assert pivot > 0
        for j in range(i+1,d):
            for k in range(i+1,d):
                value = pivot*mat[j][k]-mat[j][i]*mat[i][k]
                mat[j][k], rem = divmod(value,prev)
                assert rem == 0
        prev = pivot
    return (mat[-1][-1] > 0)-(mat[-1][-1] < 0)


def signs(a):
    # Translate by -1 and clear the dyadic denominator before root estimation.
    d = len(a)-1
    b = a[:]
    for j in range(d):
        for i in range(d-1,j-1,-1):
            b[i] -= b[i+1]
    b = [v << (20*(d-i)) for i,v in enumerate(b)]
    center = -b[-2]//(d*b[-1])
    for j in range(d):
        for i in range(d-1,j-1,-1):
            b[i] += center*b[i+1]
    roots = sorted(float(z.real) for z in np.roots([float(v) for v in b[::-1]]))
    points = [-center] + [round((x+y)/2) for x,y in zip(roots,roots[1:])] + [(1<<20)-center]
    if any(x >= y for x,y in zip(points,points[1:])):
        return False
    sign = (-1)**d
    for t in points:
        value = b[-1]
        for v in reversed(b[:-1]):
            value = value*t+v
        if sign*value <= 0:
            return False
        sign = -sign
    return True


def scan():
    M = counts(20020)
    for n in range(2,41):
        assert literal(n,n) == (M[0][n], M[1][n])
    assert determinant_sign([1,0,1]) == -1
    assert determinant_sign([1,2,1]) == 0
    assert determinant_sign([1,5,6]) == 1
    assert not signs([1,0,1]) and not signs([1,2,1])
    assert signs([1,5,6])
    print("Literal parity checks 2..40 and three quadratic controls passed")
    print("parity degree last_failure cutoff direct_successes")
    for k in range(2):
        top = 19999
        for d in range(20,1,-1):
            row = [comb(d,i) for i in range(d+1)]
            for m in range(top,4,-1):
                a = [w*M[k][m+i] for i,w in enumerate(row)]
                if signs(a):
                    continue
                assert determinant_sign(a) == -1, (k,d,m)
                successor = [w*M[k][m+1+i] for i,w in enumerate(row)]
                assert determinant_sign(successor) == 1 and signs(successor)
                print(k,d,m,m+1,top-m,flush=True)
                top = m
                break
            else:
                raise AssertionError("no failure")


if __name__ == "__main__":
    scan()
