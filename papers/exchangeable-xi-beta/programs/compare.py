"""Compares the bounds of enclosure.py with the parametric formula of Section 6 (6.1):
beta = 4k(A-1/4), x = 6 pi k^2 (A-1/2), A = log(R/sqrt k) + gamma.  Prints the value of gamma that each bound would give."""
import sys, math
from enclosure import grid, primal, dual, R0
def formula(beta, g):
    h = beta/4; a, b = 0., R0**2*math.exp(2*g-1.5)          # k(A-1/4) increases on this interval
    for _ in range(200):
        k = (a+b)/2
        if k*(math.log(R0)-.5*math.log(k)+g-.25) < h: a = k
        else: b = k
    return 6*math.pi*k*k*(math.log(R0)-.5*math.log(k)+g-.5)
def inv(beta, x):
    a, b = 1.5, 3.
    for _ in range(60):
        c = (a+b)/2
        if formula(beta, c) > x: a = c
        else: b = c
    return a
def outward(x, d, up):                       # round to d decimals of the mantissa, outward
    e = math.floor(math.log10(x)); m = x/10**e*10**d; m = math.ceil(m-1e-9*(not up)) if up else math.floor(m)
    return f'{m/10**d:.{d}f}e{e:+03d}'
if __name__ == '__main__':
    n = int(sys.argv[1]); g = float(sys.argv[2])
    for b in map(float, sys.argv[3:]):
        h = b/4; t = grid(n, min(.5, 1.3*math.sqrt(h/3.5)))
        E, v, H, s1 = primal(t, h); D, res, lam, s2 = dual(t, h)
        # Both bounds are valid whatever the solver reports, if v and res are tiny.  primal returns the energy of H/(1+v),
        # a copula with beta/(1+v); since x is convex with moderate slope, the factor 1+1e-7 covers this (for beta = 1, x = 1/2 is known).
        ok = v < 1e-9 and res < 1e-15 and D <= E*(1+1e-9)
        print(f'{b:<6g} {outward(3*D*(1-1e-7),4,False)} {outward(3*E*(1+1e-7),4,True)} {3*D/b**2:8.4f} {inv(b,3*E):7.3f} {inv(b,3*D):7.3f}  {formula(b,g):.4e}  {"ok" if ok else "NOT OK"}', flush=True)
        if not ok: sys.exit(1)
