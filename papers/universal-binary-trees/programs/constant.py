#!/usr/bin/env python3
"""A certified lower bound for 1 + sum_k d(k) (k^-rho - (k+1)^-rho), zeta(rho) = 2, in Corollary 5.
Decimal.ln and Decimal.exp are correctly rounded. With 50 digits every value computed here has an error far below EPS = 1e-30,
which is added to or subtracted from each result in the safe direction.
For s > 1:  sum_{j<=N} j^-s + (N+1)^(1-s)/(s-1)  <=  zeta(s)  <=  sum_{j<=N} j^-s + N^(1-s)/(s-1)."""
from decimal import Decimal as D,getcontext
getcontext().prec=50;EPS=D('1e-30');N=10000
LN={j:D(j).ln() for j in range(1,N+2)}
def pw(j,e): return (e*LN[j]).exp() # j^e
def zeta(s):
    p=sum((pw(j,-s) for j in range(1,N+1)),D(0));return p+pw(N+1,1-s)/(s-1)-EPS,p+pw(N,1-s)/(s-1)+EPS
lo,hi=D('1.7286472'),D('1.7286473')
zl,zh=zeta(lo)[0],zeta(hi)[1];assert zl>2>zh # zeta decreases, so lo < rho < hi
print('zeta(%s) > %.12f > 2 > %.12f > zeta(%s)'%(lo,zl,zh,hi))
u=[0,1,2,3,5,6,9,10,14,16,19,21,28,30,34,36,44,47]        # exact values, n <= 17
low={18:54,19:56,20:64,21:66,22:71,23:73,24:89,25:92}      # lower bounds
d={}
for k in range(1,26):
    # only the exact values u(1),...,u(12) occur in the sum
    v=(u[k] if k<=17 else low[k])-1-sum(u[k//s] for s in range(2,k+1));assert v>=0 and k//2<=12
    if v: d[k]=v
print('lower bounds d(k) for the defects',d)
a=1+sum((v*(pw(k,-hi)-pw(k+1,-lo)) for k,v in d.items()),D(0))-EPS
b=1+sum((v*(pw(k,-lo)-pw(k+1,-hi)) for k,v in d.items()),D(0))+EPS
print('the sum is between %.10f and %.10f (rounded)'%(a,b));assert a>D('1.0179')
print('larger than 1.0179: OK')
