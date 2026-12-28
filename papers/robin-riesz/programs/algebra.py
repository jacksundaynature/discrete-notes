"""Exact checks of the side changes, averaging, and endpoint estimates."""
from fractions import Fraction as F
from math import comb, prod, isqrt

def require(truth):
    if not truth:
        raise ArithmeticError("check failed")

def pi_partial(n):
    return 4*sum(F((-1)**i, (2*i+1)*a**(2*i+1))
                 for i in range(n) for a in (2, 3))

require(F(25,8) < pi_partial(4) < pi_partial(5) < F(22,7))
require(2*21**2 < 3**2*10**2)
require(sum(F((-1)**i, (2*i+1)*3**(2*i+1)) for i in range(4)) > F(9,28))
for n in range(1, 20001):
    require(n*(n+1)*(2*n+1) > 2*(n+F(3,7))**3)
require(2*F(3,2)/3 - 1 + F(4,9) < F(1,2))
print("Interval minima 1..20000 and square phase bounds passed")
print("Control rejected: interval loss 1/2 at x=3/2")

# Integrate in z=sqrt(t) by expanding (1-z^2)^(q-1).
def integral(k,q):
    return sum(F((-1)**j*comb(q-1,j), k+2*j+1) for j in range(q))

cases = 0
for d in range(2,13):
    for twice_s in range(7):
        k = d+twice_s+1
        for q in range(1,9):
            eta = F(2*q,k+1+2*q)
            mass = integral(k,q)
            actual = (mass-integral(k+2,q))/mass
            require(actual == eta)
            require((mass-integral(k+1,q))*2 > eta*mass)
            for B in (F(1,2*d), F(1), F(21,10), F(16*d)):
                c = B/(1+B*B)
                h = c*eta/d
                require(h/2 >= 8*q/F((1+256*d*d)*(F(k+1,2)+q)))
                for m in (2*c,3*c,F(10**7)):
                    for sides in ([m]*d, [m*10**j for j in range(d)]):
                        ratio = prod(1-h/x for x in sides)
                        require(ratio >= 1-c*actual/m)
                        cases += 1
                require((1-2*h/(3*c))**d < 1-eta/3)
print("Exact beta moments and volume comparisons:",cases)
print("Control rejected: double extension on every test cube of side 3c")

# Rational bounds for the derivative of twice the phase angle divided by u.
samples = 0
for B in (F(1,8),F(1,2),F(1),F(3),F(20)):
    c = B/(1+B*B)
    for j in range(1,32):
        r = F(j,32)
        for i in range(1,17):
            u = r*i/16
            slope = 2/(1+(u/(B*r))**2)
            require((1/(B*r)-1/B)*slope >= c*(1-r*r))
            samples += 1
require(F(2,1)/(1+F(1,16)) > 1)
print("Phase lower bounds:",samples)
print("Control rejected: derivative bounded above by 1 at u*v=1/4")

# For side lengths equal to pi times a positive rational, the disk test
# involves only integers after clearing the mesh denominator.
rows = 0
for a in range(1,121):
    for b in range(a,121):
        count = sum(isqrt((b*b*(a*a-64*i*i))//(64*a*a))
                    for i in range(1,a//8+1))
        lower = max(0, pi_partial(4)*a*b/256 - F(b,128))
        require(count <= lower)
        rows += 1
require(2 < F(3,2)**2 and pi_partial(5)*9/16 - 1 < 1)
print("Inclusive Dirichlet disk counts:",rows)
print("Control rejected: area loss 1 on the disk of radius 3/2")
