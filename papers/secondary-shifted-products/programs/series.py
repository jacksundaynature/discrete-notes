"""Exact Taylor checks from the differential equation of the dominant term."""
from fractions import Fraction as Q
from math import comb, factorial


def product(a, b):
    c = [0] * len(a)
    for i, v in enumerate(a):
        if v:
            for j in range(len(a)-i):
                c[i+j] += v*b[j]
    return c


def shifts(y, limit, support):
    # b=x/(4K), y=K^2. D_j=(1-4b) H^(j)(u)/H(u).
    d = [[1, -4] + [0]*(limit-1), [0, 2*y, -24*y, 96*y] + [0]*(limit-3)]
    for j in range(limit-1):
        d.append([0, 0] + [4*y*(y*a-(4*j+10)*c)
                            for a, c in zip(d[j][:-2], d[j+1][:-2])])
    scale = factorial(limit)
    return {s: [sum(d[j][k] * s**j * (scale//factorial(j))
                    for j in range(k+1)) for k in range(limit+1)] for s in support}


def expansion(rows, jets, limit):
    out = [0]*(limit+1)
    for w, row in rows:
        a = [w]+[0]*limit
        for s in row:
            a = product(a, jets[s])
        out = [u+v for u, v in zip(out, a)]
    for _ in rows[0][1]:
        for j in range(1, limit+1):
            out[j] += 4*out[j-1]
    return [Q(v, factorial(limit)**len(rows[0][1])) for v in out]


def check(a, target):
    assert a[:max(target)+1] == [target.get(i, 0) for i in range(max(target)+1)]


def wrong(a, target):
    try:
        check(a, target)
    except AssertionError:
        return
    raise RuntimeError("a false identity passed")


def run():
    for n in range(1, 9):
        L = max(7, 3*n+1)
        pairs = [(s, [((-1)**i*comb(2*n, i), (i-n, s+n-i))
                      for i in range(2*n+1)]) for s in (-3, 0, 2, 5)]
        forward = [((-1)**(n-i)*comb(n, i), (i,)) for i in range(n+1)]
        skew = [(w, row+(0,)) for w, row in pairs[1][1]]
        skew += [(1, (-1,-1,2)), (-1, (1,1,-2))]
        for y in range(1, L+2):
            jets = shifts(y, L, range(-n-3, n+6))
            f = expansion(forward, jets, L)
            check(f, {n:(2*y)**n, n+1:(2*y)**n*(n*y-2*n*(n+3))})
            for s, rows in pairs:
                D = sum(w*sum(v*v for v in row)**n for w,row in rows)
                assert D == 2**n*factorial(2*n)
                A = (-16*y*y)**n * (factorial(2*n)//factorial(n))
                a = expansion(rows, jets, L)
                check(a, {3*n:A, 3*n+1:A*(2*y*s-n*(5*n+11))})
                if n == 2 and s == 0:
                    wrong(a, {6:A, 7:-32*A})
            if n >= 2:
                c = expansion(skew, jets, L)
                check(c, {5:768*y**3, 6:4096*y**3*(-4+(Q(3,4)*y if n==2 else 0))})
                wrong(c, {5:0})
            if n == 1:
                j = expansion([(2,(0,0,0)), (1,(-1,-1,2)), (-3,(-1,0,1))], jets, L)
                check(j, {5:384*y**3, 6:256*y**3*(3*y-32), 7:512*y**3*(60-63*y)})
                wrong(j, {5:0})
                unequal = expansion([(1,(2,0)),(-1,(0,0))], jets, L)
                check(unequal, {1:4*y, 2:8*y*(y-4)})
                wrong(unequal, {1:0})
        print("N", n, "degree", L, "values of y", L+1, "OK")
    print("Rejected missing fourth moment, quadratic-only leading orders and missing linear term.")


if __name__ == "__main__":
    run()
