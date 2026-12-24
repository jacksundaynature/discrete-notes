"""(1) Theorem 1 of the paper (table of p, and l<=(T+3)c) at the least c that satisfies condition (1); (2) the table for k=4 in Section 8"""
from math import gcd
from fractions import Fraction as Q
from verify import direct
from classify import F,minperiod
def ell(g,p):
    l=len(g)-p
    while l>0 and g[l-1]==g[l-1+p]: l-=1
    return l
n=b=0; mn=[]
for k,am in ((4,4),(6,3),(8,2),(10,2)):
    K=k+1;m=k//2
    for a in range(1,am+1):
        for r in range(K*a):
            j,s=divmod(r,a); N=a//gcd(a,s) if s else 1; T=N*(N+m); lo=2*a*((T+1)*(K+1)+(m+8)*K); c=lo+(r-lo)%(K*a)
            n0=(T+3)*c; g=direct(a,k*a,c,n0+2*(c+k*a)+4*K*a); x=minperiod(g,n0,(K*a,c+a,c+k*a)); f=F(k,a,j,s); n+=1
            w={'S':c+a,'O':c+k*a}.get(f); b+= not(x and (x[1]==w if w else x[0]==K*a))
print('(1) residues',n,'differences',b,flush=True)
def tab(a,j,s,c):
    h=5*a; S=Q(s)
    if j==0:
        if 2*s<a: return c+6*a-s,c+a
        if 2*s==a: return c+Q(11*a,2),c+a
        if 3*s<2*a: return 2*c+4*a-s,c+a
        if 3*s==2*a: return 2*c+Q(10*a,3),Q(h,3)
        return 2*c+4*a-s,h
    if j==1:
        if s==0: return 0,h
        if 2*s<=a: return c-2*a,(h if 2*s<a else Q(h,2))
        return c-a-2*s,c+a
    if j==2:
        if s==0: return 0,c+a
        if 3*s<a: return 3*c-2*s,c+a
        if 3*s==a: return 3*c-Q(2*a,3),Q(h,3)
        if 2*s<a: return 3*c-2*s,h
        if 2*s==a: return c+3*a,h
        if 3*s<=2*a: return 3*c+11*a,(h if 3*s<2*a else Q(h,3))
        return 3*c+13*a-3*s,c+4*a
    if j==3:
        if s==0: return 0,c+4*a
        if 2*s<a: return c+3*a-s,c+4*a
        if 2*s==a: return c+Q(5*a,2),Q(h,2)
        return c+3*a-s,h
    return (0,h) if s==0 else (c+6*a,c+a)
n=b=0
for a in range(1,16):
    for j in range(5):
        for s in range(a):
            c=5*a*6+j*a+s; g=direct(a,4*a,c,7*c); x=minperiod(g,4*c+20*a,(5*a,c+a,c+4*a)); n+=1
            if not x or (ell(g,x[1]),x[1])!=tab(a,j,s,c): b+=1; print(a,j,s,x and (ell(g,x[1]),x[1]),tab(a,j,s,c)) if b<6 else None
print('(2) table for k=4',n,'differences',b)
