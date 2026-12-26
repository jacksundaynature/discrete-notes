"""Which of the upper bounds below already follow from Roman's inequality, used (a) as it
stands, (b) after exchanging rows and columns, (c) after deleting one or more rows or columns
and averaging: z(m,n) <= floor(m z(m-1,n)/(m-1)) and z(m,n) <= floor(n z(m,n-1)/(n-1))."""
from functools import lru_cache
from math import comb

@lru_cache(None)
def rom(m, n, s, t):            # s rows and t columns forbidden; minimum over k
    if m < s or n < t: return m*n
    best = None; k = s-1
    while True:
        c = comb(k, s-1)
        v = ((t-1)*comb(m, s)*s + (k+1)*(s-1)*n*c)//(s*c)
        if best is None or v <= best: best = v
        elif k > s+1: break
        if k > m+1: break
        k += 1
    return min(best, m*n)

def direct(m, n, s, t): return min(rom(m, n, s, t), rom(n, m, t, s))

def averaged(m, n, s, t, depth):
    """best bound from at most `depth` deletions of rows or columns, then Roman either way"""
    @lru_cache(None)
    def U(a, b, d):
        v = direct(a, b, s, t)
        if d:
            if a > s: v = min(v, a*U(a-1, b, d-1)//(a-1))
            if b > t: v = min(v, b*U(a, b-1, d-1)//(b-1))
        return v
    return U(m, n, depth)

def T(m, s, lam): return lam*comb(m, s)//(s+1)

def report(label, m, n, s, t, claimed, depth=12):
    d, a = direct(m, n, s, t), averaged(m, n, s, t, depth)
    print(f"{label} z({m},{n};{s},{t}): claimed <= {claimed}; Roman both ways {d}; with deletions {a}; "
          + ("ALREADY KNOWN" if a <= claimed else "not from these"), flush=True)

if __name__ == "__main__":
    print("family z(m,T-8;3,2) <= 4(T-8)+3")
    for m in range(8, 65):
        if m % 6 in (2, 4):
            n = T(m, 3, 1)-8
            report(" ", m, n, 3, 2, 4*n+3, depth=6)
    print("s=4, t=3, m = 1 mod 3: z(m,T-c;4,3) <= 5n+c/2-1")
    for m in (7, 10, 13, 16, 19):
        if 2*comb(m, 4) % 5 == 0:
            top = 2*T(m, 4, 2)//3
            for c in sorted({2, 4, 6, top - top % 2}):
                if c <= top:
                    n = T(m, 4, 2)-c
                    report(" ", m, n, 4, 3, 5*n+c//2-1, depth=6)
    report("point", 7, 12, 4, 3, 60)
    report("point", 11, 130, 4, 3, 650)
    report("c=3  ", 8, 25, 3, 3, 101)
    print("t=2, c=3: z(m,T-3;3,2) <= 4(T-3)+1")
    for m in (8, 10, 14, 16, 20):
        n = T(m, 3, 1)-3
        report(" ", m, n, 3, 2, 4*n+1, depth=6)
