"""Rational endpoint, shell and remainder checks. Run with assertions enabled."""
from fractions import Fraction as Q
from math import factorial


def derivative(x2, n):
    # h(x) = sin(x)/x - cos(x). Differentiate both Taylor polynomials.
    return sum(Q(3*i*(-x2)**(i-1), 1) *
               (Q(1, factorial(2*i))-Q(1, factorial(2*i+1)))
               for i in range(1,n+2))


lo, hi = Q(7), Q(31,4)
assert derivative(lo,3) == Q(37,1080)
assert derivative(hi,4) == -Q(1094143,68124672)
assert derivative(lo,3)>0>derivative(hi,4)
assert derivative(8,4)<0  # negative control for a putative lower endpoint
print("root test", derivative(lo,3), derivative(hi,4), "wrong lower endpoint 8 rejected")

weights = {5:Q(6,13), 7:Q(7,13)}
b = {5:-5, 7:8}
L = {l:l*(l+1) for l in weights}
lower = lo*6/2-2
for l in weights:
    top = max(abs(2*L[l]-x*b[l]) for x in (lo,8))
    lower -= weights[l]*top**2/(2*L[l]*l)
assert lower == Q(19,13)
coefficient = Q(8,3)*Q(9,104)*lower
assert coefficient > Q(1,3)
print("lower bounds for S and shift",lower,coefficient)

# Each shell expression is quadratic in K and linear in each admittance.
for K in (Q(0),Q(3),Q(8)):
    for d6 in (Q(1),Q(7)):
        for d5,d7 in ((1,1),(2,1),(1,2),(2,2)):
            d = {5:d5,7:d7}
            mixed = -K**2*d6/4
            interior = K**2*d6/4
            S = K*d6/2-2
            for l,w in weights.items():
                c = 1-K*b[l]/(2*L[l])
                mixed += w*K*c*(L[l]-K*b[l]/2)/d[l]
                interior -= w*K*c*c*L[l]/d[l]
                S -= w*(2*L[l]-K*b[l])**2/(2*L[l]*d[l])
            energy = K+2*mixed+interior
            assert energy == -K*S/2
            if K and d6 == 7:
                assert K-2*mixed+interior != -K*S/2
print("shell identity at 24 tuples, reversed mixed term rejected")

e = Q(1,10**9)
assert (1+100*e)**3/(1-100*e)**2 <= 1+2000*e
assert (1-100*e)**3/(1+100*e)**2 >= 1-2000*e
assert 72*2000*12+2000 < 2*10**6
assert 10**22*100**3/(1-100*e) < 10**30
assert (100+10**6+20*2*10**6)*10**30 < 10**40
assert 10**42*Q(1,10**50) < coefficient-Q(1,4)
print("remainder margins passed")
