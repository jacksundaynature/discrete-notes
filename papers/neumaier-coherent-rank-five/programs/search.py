"""Enumerate potential multiplication tables. All arithmetic is exact."""
from math import lcm
from collections import Counter

R = range(5)
I = [[int(i == j) for j in R] for i in R]


def multiply(a, b):
    cols = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in cols] for row in a]


def combine(*terms):
    return [[sum(a*T[i][j] for a, T in terms) for j in R] for i in R]


def divide(T, q):
    if any(x % q for row in T for x in row):
        return None
    return [[x//q for x in row] for row in T]


def tables(A, r, n, k, lam, m, p, x, y, z, w):
    J = [r]*5
    N = divide(combine((1, multiply(A, A)), (p-k, I), (p-lam, A), (-p, J)), m-p)
    if N is None:
        return
    F = divide(combine((1, multiply(A, N)), (-x, A), (-z, N),
                       (-w, combine((1, J), (-1, I), (-1, A), (-1, N)))), y-x)
    if F is None:
        return
    E = combine((1, A), (-1, F))
    M = combine((1, J), (-1, I), (-1, A), (-1, N))
    T = [I, E, F, N, M]
    for a in range(1, 5):
        if n*r[a]*T[a][a][a] % 6:
            return
        for i in R:
            if r[i]*T[a][i][i] % 2:
                return
            for j in R:
                if not 0 <= T[a][i][j] <= r[j] - int(i == j):
                    return
    return T


def nullity(matrix):
    rows = list(matrix)
    for j in R:
        pivot = next((v for v in rows if v[j]), None)
        if pivot is not None:
            rows.remove(pivot)
            rows = [[pivot[j]*x-v[j]*y for x,y in zip(v,pivot)] for v in rows]
    return len(rows)


def multiplicities(T, r, n):
    L = lcm(*r)
    W = combine(*[(sum(U[i][i] for i in R)*(L//a), U) for a,U in zip(r,T)])
    return [a for a in range(1,n)
            for _ in range(nullity(combine((a,W),(-n*L,I))))]


def edge_splits(n, s, e, k):
    for d in range(1, k):
        for g in range(min(d,(s-1)//2)+1):
            if s*(d-g) % (n-s):
                continue
            i = s*(d-g)//(n-s)
            if i <= e and g*k != d*(s-1):
                yield d, k-d, g, i


def generate(count):
    for n in range(4,71):
        for s in range(2,n):
            for k in range(s,n-1):
                if n*k % 2 or s*(k-s+1) % (n-s):
                    continue
                e = s*(k-s+1)//(n-s)
                if (k-s+1)*(e-1) % (s-1):
                    continue
                lam = s-2 + (k-s+1)*(e-1)//(s-1)
                if n*k*lam % 6:
                    continue
                count['basic'] += 1
                h = k-1-lam
                cuts = list(edge_splits(n,s,e,k))
                for j in range(1,s-e):
                    if (n-s)*j % s:
                        continue
                    b = (n-s)*j//s
                    c = n-1-k-b
                    # The larger count exceeds the weighted mean.
                    for m in range(k*h//(b+c)+1, k+1):
                        if (k*h-b*m) % c:
                            continue
                        p = (k*h-b*m)//c
                        if p < e:
                            continue
                        count['nonedge'] += 1
                        for d,f,g,i in cuts:
                            # Solve the two equations using y first.
                            delta = d*(s-1)-k*g
                            num = b*(d*e-g*m)
                            if num % delta:
                                continue
                            y = num//delta
                            if (b*m-f*y) % d:
                                continue
                            x = (b*m-f*y)//d
                            if x == y or min(x,y) < 0 or max(x,y) > h:
                                continue
                            if f*y % b or f*(h-y) % c:
                                continue
                            G = m-f*y//b
                            H = p-f*(h-y)//c
                            if min(G,H) < 0:
                                continue
                            count['split'] += 1
                            r = [1,d,f,b,c]
                            for w in range(min(b,k-p)+1):
                                if c*w % b:
                                    continue
                                z = k-m-c*w//b
                                if not 0 <= z < b or k-p-w >= c:
                                    continue
                                for u in range(min(d,lam)+1):
                                    if f*u % d:
                                        continue
                                    t = lam-f*u//d
                                    if not 0 <= t < d or lam-u >= f:
                                        continue
                                    A = [[0,d,f,0,0], [1,t,lam-t,x,h-x],
                                         [1,u,lam-u,y,h-y], [0,G,m-G,z,k-m-z],
                                         [0,H,p-H,w,k-p-w]]
                                    T = tables(A,r,n,k,lam,m,p,x,y,z,w)
                                    if T is None:
                                        continue
                                    count['tables'] += 1
                                    mult = multiplicities(T,r,n)
                                    if len(mult)==5 and sum(mult)==n:
                                        count['spectral'] += 1
                                        yield (n,k,lam,e,s,d,f,b,c,m,p,x,y,z,w,g,i,t,u), mult, T


if __name__ == '__main__':
    counts = Counter()
    for data, mult, T in sorted(generate(counts)):
        print(data, mult)
        for j in range(1,5):
            print('IEFNM'[j], 'squared', [row[j] for row in T[j]])
    print(dict(counts))
