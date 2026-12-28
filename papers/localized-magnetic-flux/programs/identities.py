"""Rational spot checks from differential equations and disk integrals."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import product


def check(actual, expected, mutant):
    if actual != expected or actual == mutant:
        raise ArithmeticError((actual, expected, mutant))


def level(x, f, df, ddf, alpha, q, w):
    # x = r^2. Differentiate the quotient without the Riccati equation.
    lam = (alpha**2*f - 4*x*(df + x*ddf))/(x*f)
    slope = 2*x*df/f
    slope_x = 2*df/f + 2*x*(ddf/f - (df/f)**2)
    k = slope/alpha
    raw = lam*w + 2*(w*slope_x + 2*slope*k) - 2*(1+k*k)*q
    overlap = 2*(1+k*k)*(alpha-q)
    shape = (1-k*k)*alpha*(alpha*w/x-2)
    check(raw, overlap+shape, overlap+shape-8*slope*k)
    if abs(k) < 1 and raw < (1-k*k)*(alpha**2*w/x-2*q):
        raise ArithmeticError("deficit")


def annulus(r, eps, z, cot):
    # Differentiate J directly, using z = kappa*r and d(cot z)/dz.
    h = z*cot-F(1, 2)
    g = (r-eps)/(r+eps)
    j = g*h
    derivative = 2*eps*h/(r+eps)**2 + g*z/r*(cot-z*(1+cot*cot))
    raw = F(1, 4)-j*j-r*derivative
    extra = (1-g)*(F(1, 2)-h)*(F(1, 2)-g*h)
    check(raw, g*z*z+extra, g*z*z+2*extra)


def moment(n, cx, cy, a, b):
    # Mean of (x+i*y)^n on the translated ellipse via real monomials.
    re = im = F(0)
    for i in range(n//2+1):
        for j in range(n//2-i+1):
            k = i+j
            disk = F(factorial(2*i)*factorial(2*j),
                     4**k*factorial(i)*factorial(j)*factorial(k+1))
            for t in range(2*j, n-2*i+1):
                ways = comb(n, t)*comb(t, 2*j)*comb(n-t, 2*i)
                term = ways*disk*a**(2*i)*b**(2*j)*cx**(n-t-2*i)*cy**(t-2*j)
                if t % 2:
                    im += (-1)**(t//2)*term
                else:
                    re += (-1)**(t//2)*term
    return re, im


grid = [F(j, 7) for j in range(1, 6)]
count = 0
for x, f, df, ddf, alpha in product(grid, repeat=5):
    for sign in (-1, 1):
        for ratio, excess in ((1, 1), (F(2, 3), 1), (F(1, 3), 2)):
            q = ratio*alpha
            level(x, f, sign*df, ddf, alpha, q, 2*x*excess/q)
            count += 1
print("level identity and reversed cross-term control", count)
count = 0
for r, e, z, cot in product(grid, repeat=4):
    annulus(r, e/8, z, cot)
    count += 1
print("annular factorization and doubled remainder control", count)
for x, y in ((F(1, 4), F(1, 3)), (F(-2, 5), F(1, 7))):
    real, imag = F(1), F(0)
    for n in range(1, 15):
        real, imag = real*x-imag*y, real*y+imag*x
        for a in (F(1, 8), F(1, 2)):
            check(moment(n, x, y, a, a), (real, imag), (real+1, imag))
    if moment(2, x, y, F(1, 2), F(1, 4)) == (x*x-y*y, 2*x*y):
        raise ArithmeticError("ellipse control")
print("disk harmonic moments 1..14, two centers and two radii")
print("both unequal-axis controls rejected at order 2")
