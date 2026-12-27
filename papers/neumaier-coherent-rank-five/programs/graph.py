"""Construct the graph via two-subset choices and independently check the tables."""
from itertools import combinations
from collections import Counter
from search import generate, combine, I, nullity, multiplicities


def common(A):
    return [[len(U & V) for V in A] for U in A]


def parameters(A, C):
    if {len(U) for U in A} != {45}:
        raise ValueError("degrees")
    D = common(A)
    edge = {D[x][y] for x,U in enumerate(A) for y in U}
    if edge != {28}:
        raise ValueError("edge counts " + str(sorted(edge)))
    if any(len(A[x] & C) != (9 if x in C else 6) for x in range(70)):
        raise ValueError("clique")


def switch(A,C):
    for x,y,z,t in combinations(sorted(set(range(70))-C),4):
        if y in A[x] and t in A[z] and z not in A[x] and t not in A[y]:
            B = [set(row) for row in A]
            for i,j in ((x,y),(z,t)):
                B[i].remove(j)
                B[j].remove(i)
            for i,j in ((x,z),(y,t)):
                B[i].add(j)
                B[j].add(i)
            return B


def check_graph(T):
    pts = set(range(7))
    V = []
    for a in sorted(pts):
        first = min(pts-{a})
        for i,j in combinations(sorted(pts-{a,first}),2):
            S = {first,i,j}
            V.append((a,(S,pts-S-{a})))
    assert len(V)==70
    def rel(v,u):
        a,P = v
        b,Q = u
        if a == b:
            return 0 if P==Q else 2
        if any(S==U for S in P for U in Q):
            return 3
        return 1 if all(S & U for S in P for U in Q) else 4
    color = [[rel(v,u) for u in V] for v in V]
    cells = [[{j for j,t in enumerate(row) if t==i} for row in color] for i in range(5)]
    A = [x|y for x,y in zip(cells[1],cells[2])]
    for a in sorted(pts):
        C = {x for x,v in enumerate(V) if v[0]==a}
        parameters(A,C)
    D = common(A)
    for i,row in enumerate(color):
        for j,t in enumerate(row):
            for a in range(5):
                for b in range(5):
                    assert len(cells[a][i] & cells[b][j]) == T[a][t][b]
            # Check shortest distances in the line graph using walks up to length 3.
            dist = 0 if i==j else 1 if j in cells[3][i] else (
                2 if cells[3][i] & cells[3][j] else
                3 if any(cells[3][k] & cells[3][j] for k in cells[3][i]) else 4)
            assert (dist==3)==(j in A[i])
    print("70 vertices, 7 cliques, 4900 ordered pairs, 122500 product entries")
    print("common neighbors by relation", [sorted({D[i][j] for i in range(70)
          for j in cells[t][i]}) for t in range(5)])
    print("edge walks of length three", [sorted({sum(D[i][u] for u in A[j])
          for i in range(70) for j in cells[t][i]}) for t in (1,2)])
    for B in (switch(A,C),[x|y for x,y in zip(cells[2],cells[4])]):
        try:
            parameters(B,C)
        except ValueError as err:
            print("rejected:", err)
        else:
            raise RuntimeError("bad graph passed")


def verify():
    S = sorted(generate(Counter()))
    assert [a[0][:2] for a in S] == [(35,10),(35,18),(45,28),(63,32),(70,45)]
    for data,mult,T in S:
        n,k,lam,e,s,d,f,b,c = data[:9]
        A = combine((1,T[1]),(1,T[2]))
        # Integer roots of the regular action; use orthogonality for dimensions.
        roots = [a for a in range(-k,k+1) if nullity(combine((1,A),(-a,I)))]
        print(n,k,"integer eigenvalues",roots)
        eigenvectors = {18: [(4,[12,5,-2,-2,-9])],
                        28: [(-6,[8,-2,-1,7,-2]), (3,[4,-1,4,-1,-1])]}
        for a,b1 in eigenvectors.get(k,[]):
            assert [sum(x*y for x,y in zip(row,b1)) for row in A]==[a*x for x in b1]
        if k==10:
            # u + sqrt(10) v
            u,v = [12,2,-3,2,-3],[0,2,0,-1,0]
            assert [sum(x*y for x,y in zip(row,u)) for row in A]==[10*x for x in v]
            assert [sum(x*y for x,y in zip(row,v)) for row in A]==u
        if k==45:
            check_graph(T)
            for i in range(1,5):
                # Alter a single diagonal of a multiplication matrix.
                bad = [[row[:] for row in U] for U in T]
                bad[i][i][i] += 1
                roots = multiplicities(bad,[1,d,f,b,c],n)
                if len(roots)==5 and sum(roots)==n:
                    raise ValueError("spectral control passed")
                print("rejected: altered trace",i,roots)


if __name__=='__main__':
    verify()
