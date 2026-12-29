"""Check similarity to a disjoint cluster of disks by integer products."""
import numpy as np
import sys
from pathlib import Path

U = 1 << 288
D = 10**14

def matrix(a):
    return [[(round(z.real * D), round(z.imag * D)) for z in row] for row in a]

def product(A, B):
    columns = list(zip(*B))
    def dot(row, col):
        s = t = 0
        for (a,b),(c,d) in zip(row,col):
            s += a*c-b*d
            t += a*d+b*c
        return s,t
    return [[dot(row,col) for col in columns] for row in A]

def norm(A):
    return max(sum(abs(a)+abs(b) for a,b in row) for row in A)

def check(W, stable, bad=False):
    n = len(W)
    lam, V = np.linalg.eig(np.array(W,dtype=float)/float(U))
    if stable:
        assert max(abs(lam.imag)) == 0
    X, Y = matrix(V), matrix(np.linalg.inv(V))
    centers = matrix([lam])[0]
    if bad:
        centers[0]=(3*D,0)
    residual = product(Y,X)
    for i in range(n):
        a,b=residual[i][i]
        residual[i][i]=a-D*D,b
    assert 2*norm(residual)<D*D
    assert norm(Y)<10**5*D and norm(X)<100*D
    R = product([[(w,0) for w in row] for row in W],X)
    for i in range(n):
        for j in range(n):
            u,v=R[i][j]
            a,b=X[i][j]
            c,d=centers[j]
            R[i][j]=(u*D-U*(a*c-b*d),v*D-U*(a*d+b*c))
    assert norm(R)*10**11 < U*D*D
    radius=D//100000
    if stable:
        roots=sorted(a for a,b in centers)
        assert all(b==0 and abs(a)+radius<2*D for a,b in centers)
        assert all(b-a>2*radius for a,b in zip(roots,roots[1:]))
    else:
        assert any(abs(b)>n*2*radius for a,b in centers)
    print(n, "real interior" if stable else "nonreal", "certified")

with open(sys.argv[1]) as f:
    for i,n in [(207,12),(207,25),(207,50),(217,12),(217,25)]:
        assert list(map(int,next(f).split()))==[n,i]
        W=[list(map(int,next(f).split())) for _ in range(n)]
        assert all(len(row)==n for row in W)
        check(W,(i,n) in [(207,50),(217,25)])
        try:
            check(W,(i,n) in [(207,50),(217,25)],True)
        except AssertionError:
            print("rejected displaced center")
        else:
            raise RuntimeError("failed control")
    assert not f.read().strip()
