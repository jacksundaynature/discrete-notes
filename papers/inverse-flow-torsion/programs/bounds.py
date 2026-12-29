"""Rational checks on the sufficient bounds. No PDE discretization."""
from fractions import Fraction as Q
from math import comb

def test(n, k):
    S = n - Q(3, 4)
    r = Q(1, 40*n)
    d = 5*r
    # Sufficient conditions for the inclusions and the outer Hessian.
    if n/Q(k+1) > r*r or n/(1+k*r*r) >= Q(1, 2):
        return False
    threshold = (1-(n+2)*r*r)/(n*S)
    cap = d/2 + (1+20*r*r/d)/(2*S*(1-8*r*r))
    negative = (threshold-cap**2) * k/(32*n*(n-1))
    positive = Q(64*n, n-1)
    return negative > positive

def mean_power(j):
    # Circle average of cos(theta)^(2j).
    return Q(comb(2*j, j), 4**j)

def moment(a, b, j):
    # v^2 = a^2 + (b^2-a^2) cos(theta)^2.
    return sum(comb(j,i)*a**(2*(j-i))*(b*b-a*a)**i*mean_power(i)
               for i in range(j+1))

dims = list(range(2,101)) + [1000, 10**6]
for n in dims:
    k = 2**14*n**4+1
    assert test(n, k)
    assert not test(n, 1)
    assert not test(n, 1600*n**3+1)  # adequate inclusion, insufficient weight
print('Bounds accepted and both undersized choices rejected: n=2..100, 1000, 1000000')
for a in range(1,13):
    for b in range(1,13):
        ratio = 4*moment(a,b,3)/((a*a+b*b)*moment(a,b,2))
        assert ratio == 2 + Q(4*(a*a-b*b)**2, 3*a**4+2*a*a*b*b+3*b**4)
        assert ratio >= 2 and (ratio == 2) == (a == b)
print('Negative sign rejected for all 144 integer axis pairs in [1,12]^2')
print('Ellipse (2,1): R =', 4*moment(2,1,3)/(5*moment(2,1,2)))
