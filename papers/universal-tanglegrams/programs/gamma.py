#!/usr/bin/env python3
"""S(r,g)=sum_{i=1}^{r-1} C(r,i) b_i^{1+g}, b_i=(i/r)^i(1-i/r)^{r-i}. Condition of the proof: S(r,g)>2.
Prints exact/decimal checks for the two cases used, and the root g(r) of S=2 (decimal arithmetic) for r<=120."""
from fractions import Fraction as F
from decimal import Decimal as X, getcontext
from math import comb
getcontext().prec=50
def b(r,i): return F(i,r)**i*F(r-i,r)**(r-i)
def S(r,g):
    s=X(0)
    for i in range(1,r):
        q=b(r,i); s+=comb(r,i)*((X(q.numerator)/X(q.denominator)).ln()*(1+g)).exp()
    return s
e=sum(comb(8,i)*b(8,i) for i in range(1,8)); print('r=8, g=0: S =',e,'= %.6f'%float(e)); assert e>2
print('r=8, g=0.02: S = %.10f'%S(8,X('0.02'))); assert S(8,X('0.02'))>X('2.001')
print('r=21, g=0.084: S = %.10f'%S(21,X('0.084'))); assert S(21,X('0.084'))>X('2.0001')
print('control r=21, g=0.0841: S = %.10f'%S(21,X('0.0841'))); assert S(21,X('0.0841'))<2
R=[]
for r in range(3,121):
    lo,hi=X(-1),X(1)
    for _ in range(40):
        m=(lo+hi)/2; lo,hi=(m,hi) if S(r,m)>2 else (lo,m)
    R.append((lo,r))
for g,r in R:
    if r in (3,5,6,7,8,10,15,18,19,20,21,22,23,25,30,40,60,120): print('r=%d root %.6f'%(r,g))
print('largest root for r<=120: %.7f at r=%d'%max(R))
