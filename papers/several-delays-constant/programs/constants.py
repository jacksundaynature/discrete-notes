"""Constants c_n of Theorem 1 and the exact equation for c_2.  Needs mpmath and sympy."""
from mpmath import mp, mpf, factorial, inf, findroot, e as E
import sympy as sp
mp.dps = 40
def y(u, M):                       # solution of y'=-y(u-M), y=1 for u<=0 (method of steps)
    s, k = mpf(1), 1
    while u-(k-1)*M > 0:
        s += (-1)**k*(u-(k-1)*M)**k/factorial(k); k += 1
    return s
def first_zero(M):
    if M <= 1/E: return inf
    u, h = mpf(0), mpf(1)/50
    while y(u+h, M) > 0: u += h
    a, b = u, u+h
    for _ in range(130):
        m = (a+b)/2
        if y(m, M) > 0: a = m
        else: b = m
    return (a+b)/2
def kappa(M):
    U = first_zero(M)
    return mpf(0) if U == inf else -y(U+M, M)
def c(n):
    lo, hi = mpf(0), mpf(2)
    for _ in range(120):
        m = (lo+hi)/2
        if (n-1)*m+kappa(m) > 1: hi = m
        else: lo = m
    return lo
if __name__ == "__main__":
    for n in range(1, 8):
        v = c(n); U = first_zero(v)
        print("n=%d  c_n=%s  U/c_n=%s" % (n, mp.nstr(v, 20), mp.nstr(U/v, 8)))
    # c_2 by hand computation: y on the second step, s=sqrt(2M-1)
    M, u, s = sp.symbols('M u s', positive=True)
    y1, y2 = 1-u, 1-u+(u-M)**2/2
    Ms = (1+s**2)/2; U = Ms+1-s
    print("y2(U)=0:", sp.simplify(y2.subs(u, U).subs(M, Ms)) == 0)
    k = sp.integrate(y1, (u, U-Ms, Ms))+sp.integrate(y2.subs(M, Ms), (u, Ms, U))
    p = sp.Poly(sp.expand(-24*(Ms+k-1)), s)
    print("equation for s:", p.as_expr(), "= 0")
    r = [x for x in p.nroots(n=25) if x.is_real and 0 < x < 1]
    print("roots in (0,1):", r, " c_2 =", (1+r[0]**2)/2)
    # monotonicity and continuity of kappa on a grid (proved in the text)
    g = [kappa(mpf(i)/200) for i in range(70, 320)]
    print("kappa nondecreasing on grid:", all(a <= b for a, b in zip(g, g[1:])))
