#!/usr/bin/env python3
"""Checks for paper.md (exact integer arithmetic, standard library).
python3 check_kary.py            all checks
python3 check_kary.py control    the claims for k=3,4 tested for k=5, and F(-1)=0; all lines must be FAIL"""
import sys
from collections import Counter
from itertools import combinations,product,combinations_with_replacement as cw
CONTROL=sys.argv[1:]==['control'];c=Counter();bad=Counter()
def ck(name,ok,*info):
    c[name]+=1
    if not ok:
        if not bad[name]:print('FAIL',name,*info)
        bad[name]+=1
def parts(t,k,mx):
    if k==1:
        if t<=mx:yield (t,)
        return
    for a in range(min(t,mx),-(-t//k)-1,-1):
        for r in parts(t-a,k-1,a):yield (a,)+r
kids=lambda m,k:tuple((m-1+i)//k for i in range(k))[::-1]
rng=lambda p:p[0]-p[-1]
sq=lambda p:len(p)*sum(x*x for x in p)-sum(p)**2
pairs=lambda p:sum((len(p)-1-2*i)*x for i,x in enumerate(p))
mdm=lambda p:sum(abs(x-p[len(p)//2]) for x in p)
def dp(k,N,cost):
    """least cost, cost of the balanced tree, number of optimal root splits; all splits are tried"""
    f=[0];B=[0];U=[1]
    for m in range(1,N+1):
        v=[sum(f[x] for x in p)+cost(p) for p in parts(m-1,k,m-1)];b=min(v)
        f.append(b);U.append(v.count(b));q=kids(m,k);B.append(sum(B[x] for x in q)+cost(q))
    return f,B,U
# 1. Theorem 1 by the minimum over all splits
for k,N in ((5,20),) if CONTROL else ((3,250),(4,90)):
    f,B,U=dp(k,N,rng);ck('Theorem 1',f==B,'k=%d'%k,'first m',next((m for m in range(N+1) if f[m]<B[m]),None))
    if not CONTROL:print('k=%d, f(d)=d: root splits that give the least cost, from m=1:'%k,U[1:15])
    f,B,U=dp(k,N,lambda p:rng(p)**2);ck('Theorem 1, f(d)=d^2, only the balanced tree',f==B and set(U)=={1},'k=%d'%k)
# 2. Lemma 5, for all sets E_i with r_i elements
for k in (5,) if CONTROL else (3,4):
    S={r:[sum(1<<j for j in z) for z in combinations(range(k),r)] for r in range(k)};R=range(k);full=(1<<k)-1
    XY=[(t,b) for t in range(1,1<<k) for b in range(1,1<<k) if t&b==0]+[(full,full)]
    for r in product(R,repeat=k):
        if any(r[i]<r[i+1] for i in range(k-1)):continue
        if CONTROL and r not in ((2,2,0,0,0),(3,3,3,0,0)):continue
        p=sum(z>0 for z in r);d=sum(r)%k!=0
        for E in product(*[S[z] for z in r]):
            for t,b in XY:
                U=0;I=full
                for i in R:
                    if t>>i&1:U|=E[i]
                    if b>>i&1:I&=E[i]
                u=bin(U).count('1')-max(r[i] for i in R if t>>i&1);v=min(r[i] for i in R if b>>i&1)-bin(I).count('1')
                ck('Lemma 5',u+v+d<=p,'k=%d'%k,r,E,t,b)
# 3. Proposition 4 with the extension F(-1)=-1
for k,X in ((5,8),) if CONTROL else ((3,45),(4,20)):
    F={-1:0 if CONTROL else -1,0:0}
    for m in range(1,k*X+2):F[m]=sum(F[x] for x in kids(m,k))+((m-1)%k!=0)
    for n in (-1,0):ck('recursion for F(-1) and F(0)',F[n]==sum(F[x] for x in kids(n,k))+((n-1)%k!=0),k,n)
    for x in cw(range(-1,X+1),k):
        if sum(x)>=-2:ck('Proposition 4',F[sum(x)+1]<=sum(F[t] for t in x)+x[-1]-x[0],k,x)
# 3b. the formula with the generalized Takagi function, and Lev's inequality at integers
def t(k,j,n):M=k**j;x=n%M;return min(x,M-x,k**(j-1))
W=lambda k,r,n:sum(t(k,j,n) for j in range(1,r+1))
NN=lambda k,r:(k**r-1)//(k-1)
if not CONTROL:
    for k in range(3,13):
        F=[0]
        for m in range(1,5000):F.append(sum(F[x] for x in kids(m,k))+((m-1)%k!=0))
        for m in range(5000):
            h=next(h for h in range(20) if NN(k,h)>=m)
            for r in range(h,h+3):ck('Theorem 2',F[m]==m-NN(k,r)+W(k,r,m-NN(k,r)),k,m,r)
for k,r,X in ((5,3,10),) if CONTROL else ((3,4,27),(4,4,32)):
    for x in cw(range(X+1),k):ck('inequality (3) at integers',W(k,r,sum(x))<=sum(W(k,r-1,y) for y in x)+x[-1]-x[0],k,r,x)
if CONTROL:print('control:',dict(bad));sys.exit(1 if bad else 0)
# 4. Theorem 3, k>=5: the trees themselves, with numbers of leaves
def node(ch):return tuple(ch)
def bal(m,k):return node(bal(x,k) for x in kids(m,k)) if m else ()
def leaves(t):return sum(leaves(z) for z in t) if t else 1
def inn(t):return 1+sum(inn(z) for z in t) if t else 0
def cost(t):
    if not t:return 0
    l=[leaves(z) for z in t];return max(l)-min(l)+sum(cost(z) for z in t)
for k in range(5,21):
    a=(k+2)//2;b=(k+1)//2;T=node([bal(a,k),bal(b,k)]+[bal(1,k)]*(k-2));Z=bal(2*k,k)
    ck('Theorem 3',a+b==k+1 and inn(T)==inn(Z)==2*k and leaves(T)==leaves(Z)==(k-1)*2*k+1 and cost(Z)==(k-1)*k>cost(T)==(k-1)*(a+1),k)
    if k<=8:print('k=%d m=%d leaves=%d parts (inner vertices) %s: balanced tree %d=%d*%d, other tree %d=%d*%d'%(k,2*k,leaves(T),(a,b)+(1,)*(k-2),cost(Z),k-1,k,cost(T),k-1,a+1))
    ck('Theorem 3, from m to km+1',bal(2*k*k+1,k)==node([Z]*k) and cost(node([Z]*k))>cost(node([T]*k)),k)
for k,N,first in ((5,40,10),(6,30,11),(7,24,12)):
    f,B,U=dp(k,N,rng);l=[m for m in range(N+1) if f[m]<B[m]];print('k=%d, m<=%d: balanced tree not optimal for m ='%(k,N),l);ck('least m',l[0]==first,k,l[0])
# 5. Section 5
for k,N in ((2,80),(3,60),(4,40),(5,30),(6,26)):
    f,B,U=dp(k,N,sq);ck('squares, only the balanced tree',f==B and set(U)=={1},k)
for m in range(60):
    for p in parts(m,3,m):ck('k=3: mean deviation and pairs',mdm(p)==rng(p) and pairs(p)==2*rng(p),p)
f,B,U=dp(4,20,pairs);l=[m for m in range(21) if f[m]<B[m]];print('k=4, sum over pairs, m<=20: not optimal for',[(m,B[m],f[m]) for m in l]);ck('k=4 pairs',l[0]==16)
f,B,U=dp(4,20,mdm);l=[m for m in range(21) if f[m]<B[m]];print('k=4, deviation from the median, m<=20: not optimal for',[(m,B[m],f[m]) for m in l]);ck('k=4 median',l[0]==11)
print('ALL OK' if not bad else 'FAILURES',sum(c.values()));print(dict(c));sys.exit(bool(bad))
