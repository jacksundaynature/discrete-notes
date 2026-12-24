#!/usr/bin/env python3
"""Exact check of Corollary 2 with integers only (no logarithms, no floating point; no code shared with gamma.py).
For r=21 and 1+gamma=u/w let t_i=k_i/10^12 be the largest such fraction with t_i^w <= b_i^u, b_i=i^i(r-i)^(r-i)/r^r. Then
sum C(r,i) t_i <= sum C(r,i) b_i^(u/w) < sum C(r,i) (t_i+10^-12). Prints both bounds as exact decimals.
control: gamma=0.0841 must give an upper bound below 2."""
from math import comb
M=10**12
def low(p,q,u,w):                       # largest k with (k/M)^w <= (p/q)^u, by bisection with exact integers
    P=p**u*M**w; Q=q**u; lo,hi=0,M      # condition: k^w * Q <= P
    while hi-lo>1:
        m=(lo+hi)//2
        if m**w*Q<=P: lo=m
        else: hi=m
    assert lo**w*Q<=P<(lo+1)**w*Q
    return lo
def bounds(r,u,w):
    k=[low(i**i*(r-i)**(r-i),r**r,u,w) for i in range(1,r)]; c=[comb(r,i) for i in range(1,r)]
    a=sum(x*y for x,y in zip(c,k)); return a,a+sum(c)
s=lambda a:'%d.%012d'%divmod(a,M)
a,b=bounds(21,271,250); print('r=21, gamma=21/250:   ',s(a),'< sum <',s(b)); assert a>2*M
n=sum(comb(8,i)*i**i*(8-i)**(8-i) for i in range(1,8)); print('r=8, gamma=0: sum =',n,'/',8**8,'larger than 2.24:',100*n>224*8**8); assert n*131072==294259*8**8
a,b=bounds(21,10841,10000); print('control gamma=0.0841:  ',s(a),'< sum <',s(b),'below 2:',b<2*M); assert b<2*M
