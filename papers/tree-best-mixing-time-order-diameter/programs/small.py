"""Diameter five, with ordered sides for the minimum."""
from itertools import groupby


def packed(N, p):
    k, r = divmod(N, p)
    return (p,)*k + ((r,) if r else ())


def defect(N, p):
    return N%p*(p-N%p)


def cost(m, A, p, q):
    B = m-1-A
    e = q-p-A
    base = 2*(p-1+defect(A, p)+defect(B, q))
    return base + (m-2*B*e if e <= 0 else 2*(A+1)*e)


def triples(m, full):
    for A in range(2, m-2 if full or m < 19 else 9):
        for p in range(2, A+1):
            B = m-1-A
            for q in range(2, B+1) if full or m < 19 else range(A+p+1, min(B, A+p+3)+1):
                yield A, p, q


def winners(m, full=False):
    values = [(cost(m, *s), s) for s in triples(m, full)]
    low = min(values)[0]
    return low, [s for x, s in values if x == low]


def nearest(m):
    return [t for t in range(2, (m-1)//2+1)
            if abs(4*t-m-2) == min(abs(4*i-m-2) for i in range(2, (m-1)//2+1))]


def maximum(m):
    t = nearest(m)[0]
    return 4*m*t+m*m-int(m%2 == 0)-(m-1)-8*t*(t-1)


if __name__ == '__main__':
    for A, group in groupby(triples(14, True), lambda s: s[0]):
        pairs = [(p, q-p-A, cost(14, A, p, q)//2) for _, p, q in group
                 if q > p+A and p-1+(A+1)*(q-p-A) <= 8]
        if pairs:
            print("A", A, "(p,e,Q/2)", pairs, "minimum", min(x[2] for x in pairs))
    assert winners(14) == (16, [(2, 2, 5), (4, 4, 9), (5, 2, 8)])
    for m in range(19, 101):
        assert winners(m, True) == winners(m)
    print("All winning triples agree with full search, m=19..100")
    fixed = [(A, p, A+p+e) for A in range(2, 9) for p in range(2, A+1)
             for e in range(1, 4) if p-1+(A+1)*e < 10]
    assert max(A+q+1 for A, p, q in fixed) <= 19
    assert all(2520%q == 0 for A, p, q in fixed)
    for m in range(19, 19+2520):
        assert winners(m)[0] == min(cost(m, *s) for s in fixed) == winners(m+2520)[0]
    print("Fixed list and periodic values agree, m=19..2538, shift 2520")
