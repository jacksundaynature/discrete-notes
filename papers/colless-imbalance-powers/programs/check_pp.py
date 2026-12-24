#!/usr/bin/env python3
"""Checks for paper.md (exact arithmetic, standard library).
python3 check_pp.py            all checks
python3 check_pp.py control    (Q) for a-b>=2 and the weight j^(1-p-1/r) (p=t/r); both must be reported"""
import sys
from collections import Counter
from fractions import Fraction as F
CONTROL=sys.argv[1:]==['control'];c=Counter();bad=Counter()
def ck(name,ok,*info):
    c[name]+=1
    if not ok:
        if not bad[name]:print('FAIL',name,*info)
        bad[name]+=1
# 1. Lemma 4 for K(d,n)=d^2/(d+u n), with every identity and estimate of the proof
N=50 if CONTROL else 90
for u in [F(z) for z in ('0 1/7 1 9' if CONTROL else '0 1/1000 1/50 1/10 1/4 1/2 1 2 5 20 1000').split()]:
    K=lambda d,n:F(d*d)/(d+u*n) if d else F(0)
    q=lambda n:4/(4+u*n)
    for n in range(3,N+1):                      # estimates that do not depend on s
        w=u*n
        for b in range(n//2+1):
            a=n-b;x,y=a//2,b//2;D=x-y;T=x+y;d=a-b
            if d>=2:ck('K(d,n)>=q(n)',K(d,n)>=q(n),u,a,b)
            if a%2==b%2==1 and D>=1:
                m=T+1;z=u*m;R=K(D+1,m)+K(D-1,m)-K(2*D,n)
                ck('R0 formula',R==(2*z*z/((D+z)*((D+z)**2-1)) if D+z>1 else 0),u,a,b)
                ck('R0<=2/(1+z)<=K(1,a)+K(1,b)',R<=2/(1+z)<=K(1,a)+K(1,b),u,a,b)
                if D>=2:ck('R0<=q(m)-q(n)',R<=q(m)-q(n),u,a,b)
            elif a%2==1 and b%2==0 and D>=1:
                A=D+u*T;B=D+1+u*(T+1);R=K(D,T)+K(D+1,T+1)-K(d,n)
                ck('R+ formula',R==4*u*u*y*y/(A*B*(A+B)),u,a,b)
                ck('AB odd,even',A*B-2*u*y*(1+u*a)==D*(D+1)+2*u*D*(T+1)+u*u*D*(D+1),u,a,b)
                ck('gain odd,even',K(1,a)>=K(1,n)+R,u,a,b)
                if D==1:
                    ck('odd,even D=1',K(3,n)-K(1,n)>=q(n),u,a,b)
                    if T>=3:ck('odd,even D=1, T>=s',K(1,T)<=3/(3+w) and 6/(3+w)>=q(n),u,a,b)
                if D>=2:ck('R bound',R<=4*w*w/((4+w)*(5+w)*(6+w)),u,a,b)
            elif a%2==0 and b%2==1 and D>=2:
                A=D+u*T;B=D-1+u*(T+1);R=K(D,T)+K(D-1,T+1)-K(d,n)
                ck('R- formula',R==4*u*u*x*x/(A*B*(A+B)),u,a,b)
                ck('AB even,odd',A*B-2*u*x*(1+u*b)==D*(D-1)+2*u*T*(D-1)+u*u*D*(D-1),u,a,b)
                ck('gain even,odd',K(1,b)>=K(1,n)+R,u,a,b)
                if D==2:ck('even,odd D=2',K(1,T+1)<=2/(2+w) and 9/(3+w)-1/(1+w)-2/(2+w)>=q(n),u,a,b)
                if D>=3:ck('R bound',R<=4*w*w/((4+w)*(5+w)*(6+w)),u,a,b)
        if n%2:
            T=n//2;ck('q convex',q(T)+q(T+1)>=16/(8+w),u,n)
        ck('last estimate',16/(8+w)-1/(1+w)-q(n)>=4*w*w/((4+w)*(5+w)*(6+w)),u,n)
    for s in range(3,min(N,60)+1):              # (P), (Q), the table
        M=[F(0)]*(N+1);g=lambda j:K(1,j) if j>=s else F(0)
        for n in range(s,N+1):M[n]=M[n//2]+M[n-n//2]+(K(1,n) if n%2 else 0)
        S=lambda a,b:M[a]+M[b]+K(a-b,a+b)-M[a+b]
        for n in range(1,N+1):
            for b in range(n//2+1):
                a=n-b;x,y=a//2,b//2;D=x-y;T=x+y;v=S(a,b)
                ck('(P)',v>=0,u,s,a,b)
                if b<s and a-b>=(2 if CONTROL else 3):ck('(Q)',v>=q(n),u,s,a,b)
                if b+1<s and a-b>=2:ck("(Q')",v>=q(n),u,s,a,b)
                if n<s or CONTROL:continue
                if a%2==b%2==0:ck('table',v==2*S(x,y),u,s,a,b)
                elif a-b<=1:ck('table',v==0,u,s,a,b)
                elif a%2==b%2==1:ck('table',v==S(x+1,y)+S(x,y+1)+g(a)+g(b)-(K(D+1,T+1)+K(D-1,T+1)-K(2*D,n)),u,s,a,b)
                elif a%2:ck('table',v==S(x,y)+S(x+1,y)+g(a)-K(1,n)-(K(D,T)+K(D+1,T+1)-K(2*D+1,n)),u,s,a,b)
                else:ck('table',v==S(x,y)+S(x,y+1)+g(b)-K(1,n)-(K(D,T)+K(D-1,T+1)-K(2*D-1,n)),u,s,a,b)
# 2. d^p n^(1-p) directly, p=t/r, with integer bounds v<=10^25*value<v+1
def iroot(n,k):
    if n==0:return 0
    x=1<<(n.bit_length()//k+1)
    while True:
        y=((k-1)*x+n//x**(k-1))//k
        if y>=x:return x
        x=y
L=40 if CONTROL else 110
for t,r in ((101,100),(21,20),(11,10),(5,4),(4,3),(3,2),(5,3),(7,4),(9,5),(19,10),(199,100)):
    Z=10**(25*r);ex=t-r+(1 if CONTROL else 0);f=[[0]*(n+1) for n in range(L+1)]
    for n in range(1,L+1):
        for d in range(n%2,n+1,2):f[n][d]=iroot(Z*d**t//n**ex,r)
    for s in range(3,L+1):
        lo=[0]*(L+1);hi=[0]*(L+1)
        for n in range(s,L+1):
            o=n&1;lo[n]=lo[n//2]+lo[n-n//2]+o*f[n][1];hi[n]=hi[n//2]+hi[n-n//2]+o*(f[n][1]+1)
        for n in range(s,L+1):
            for b in range(1,n//2+1):
                a=n-b
                if a-b<=1 or a%2==b%2==0:continue      # 0, or twice the value for (a/2,b/2)
                ck('d^p n^(1-p): split not better than the MB tree',lo[a]+lo[b]+f[n][a-b]>=hi[n],'p=%d/%d'%(t,r),'s=%d'%s,(a,b))
print('ALL OK' if not bad else 'FAILURES' if not CONTROL else 'control:',sum(c.values()) if not CONTROL else dict(bad))
if not CONTROL:print(dict(c))
sys.exit(bool(bad))
