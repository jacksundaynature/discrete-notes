#!/usr/bin/env python3
"""Checks for paper.md (exact arithmetic, standard library).
python3 check_sq.py            all checks
python3 check_sq.py control    (Q) for a-b>=2, the weight 1/n^2 in Theorem 1, and a wrong factor in Lemma 5; all must be reported"""
import random,sys
from collections import Counter
from fractions import Fraction as F
CONTROL=sys.argv[1:]==['control'];c=Counter();bad=Counter()
def ck(name,ok,*info):
    c[name]+=1
    if not ok:
        if not bad[name]:print('FAIL',name,*info)
        bad[name]+=1
# 1. Lemma 4 and every case of its proof
N=50 if CONTROL else 130
for s in range(3,N+2):
    M=[F(0)]*(N+2)
    for n in range(s,N+2):M[n]=M[n//2]+M[(n+1)//2]+F(n%2,n)
    S=lambda a,b:M[a]+M[b]+(F((a-b)**2,a+b) if a+b else 0)-M[a+b]
    g=lambda m:F(1,m) if m>=s else F(0)
    for n in range(1,N+1):
        for b in range(n//2+1):
            a=n-b;x,y=a//2,b//2;D=x-y;T=x+y;v=S(a,b);small=b<s and a-b>=3
            ck('(P)',v>=0,s,a,b)
            if b<s and a-b>=(2 if CONTROL else 3):ck('(Q)',v>=F(4,n),s,a,b)
            if b+1<s and a-b>=2:ck("(Q')",v>=F(4,n),s,a,b)
            if n<s:continue
            L=lambda z:(1+F(4*z*z,T*(T+1)))/n
            if a%2==b%2==0:ck('identity even,even',v==2*S(x,y),s,a,b)
            elif a%2==b%2==1:
                if D:ck('identity odd,odd',v==S(x+1,y)+S(x,y+1)+g(a)+g(b)-F(4,n),s,a,b)
                else:ck('identity odd,odd',v==0,s,a,b)
                if b>=s:ck('gain odd,odd',g(a)+g(b)>=F(4,n),s,a,b)
                if b<s and D==1:ck('M=0 odd,odd, a=b+2',M[n]==0,s,a,b)
            elif a%2:
                ck('identity odd,even',v==S(x,y)+S(x+1,y)+g(a)-L(y),s,a,b)
                ck('gain odd,even',F(1,a)>=L(y),s,a,b)
                if small:ck('bound odd,even',L(y)<=F(2,n) and F(4,T+1)>=F(6,n),s,a,b)
            else:
                ck('identity even,odd',v==S(x,y)+S(x,y+1)+g(b)-L(x),s,a,b)
                ck('gain even,odd',F(1,b)>=L(x),s,a,b)
                if small and D==2:ck('bound even,odd, D=2',L(x)<=F(4,n) and F(4,T)>=F(8,n),s,a,b)
                if small and D>=3:ck('bound even,odd, D>=3',L(x)<=F(5,n) and F(4,T)+F(4,T+1)>=F(9,n),s,a,b)
            if a-b==1:ck('MB split',v==0,s,a,b)
# 2. Theorem 1 on the generating weights, by the minimum over all splits
def tab(h,N):
    """least cost, optimal root splits, cost of the MB tree"""
    L=[0,0];R=[None,None];B=[0,0]
    for n in range(2,N+1):
        v=[L[n-b]+L[b]+h(n-2*b,n) for b in range(1,n//2+1)];m=min(v)
        L.append(m);R.append([b+1 for b,z in enumerate(v) if z==m]);B.append(B[n//2]+B[n-n//2]+h(n%2,n))
    return L,R,B
if CONTROL:
    L,R,B=tab(lambda d,n:F(d*d,n*n),40);ck('Theorem 1 with the weight 1/n^2',B==L,'first n',next(n for n in range(41) if B[n]>L[n]))
else:
    K=100
    for s in range(3,K+1):
        L,R,B=tab(lambda d,n:F(d*d,n) if n>=s else F(0),K);ck('Theorem 1, weight 1/n from s on',B==L,s)
        ck('only the MB split at n=s',R[s]==[s//2] ,s)
    # 3. pseudorandom weights and costs
    rnd=random.Random(20261224)
    for trial in range(200):
        n=rnd.randint(4,36);strict=trial%2;u=[0]*(n+1);h={}
        for j in range(3,n+1):u[j]=u[j-1]+(1 if strict else 0)+rnd.choice((0,0,1,rnd.randint(0,9)))
        L,R,B=tab(lambda d,j:F(d*d*u[j],j),n);ck('Theorem 1, pseudorandom',B==L,trial)
        if strict:ck('Theorem 1, only the MB tree',all(R[t]==[t//2] for t in range(2,n+1)),trial)
        for j in range(2,n+1):
            for d in range(j%2,j-1,2):h[d,j]=0 if d==0 else F(u[j],j) if d==1 else F(d*d*u[j],j)+strict+rnd.choice((0,rnd.randint(0,20)))
        L,R,B=tab(lambda d,j:h[d,j],n);ck('Theorem 2, pseudorandom',B==L,trial)
        if strict:ck('Theorem 2, only the MB tree',all(R[t]==[t//2] for t in range(2,n+1)),trial)
    # remarks in Section 1
    L,R,B=tab(lambda d,n:F(d*d,n),6);ck('1/n, n=6: two optimal splits',R[6]==[2,3] and L[6]==F(2,3))
    for w3 in range(0,30):
        for w5 in range(0,5):
            L,R,B=tab(lambda d,n:d*d*{2:0,3:w3,4:rnd.randint(0,9),5:w5}[n],5);ck('n=5: optimal iff w(3)<=8w(5)',(B[5]==L[5])==(w3<=8*w5),w3,w5)
# 4. Lemma 5: the splits (m+1,m-1), m=m0*2^k
def mb(w,f1,N):
    B=[0]*3
    for n in range(3,N+1):B.append(B[n//2]+B[n-n//2]+(n&1)*f1*w(n))
    return B
def delta(w,f1,f2,m0,k):
    return f2*w(m0*2**(k+1))+f1*(sum(w(m0*2**i+1)+w(m0*2**i-1) for i in range(1,k+1))-(1 if CONTROL else 2)*w(m0))
rnd=random.Random(5)
for trial in range(10):
    W=[F(rnd.randint(0,99),rnd.randint(1,9)) for _ in range(900)];f1,f2=rnd.randint(1,9),rnd.randint(0,50);B=mb(lambda n:W[n],f1,840)
    for m0 in range(3,40,2):
        for k in range(6):
            m=m0*2**k
            if 2*m<=840:ck('Lemma 5',B[m+1]+B[m-1]+f2*W[2*m]-B[2*m]==delta(lambda n:W[n],f1,f2,m0,k),trial,m0,k)
if CONTROL:print('control:',dict(bad));sys.exit(1 if bad else 0)
# 5. Proposition 3, exact examples with q=2
w2=lambda n:F(1,n*n)
for p in (2,4,10):
    for m0 in (3,5):
        k=next(k for k in range(40) if delta(w2,1,2**p,m0,k)<0)
        print('q=2, f(d)=d^%d, m0=%d: first k=%d, n=%d, split (%d,%d), difference %s'%(p,m0,k,m0*2**(k+1),m0*2**k+1,m0*2**k-1,delta(w2,1,2**p,m0,k)))
        bound=2*(1-F(m0,m0-1)**2/3)
        for j in range(20):
            if F(2**p,4**(j+1))<=bound:ck('Proposition 3, condition implies negative',delta(w2,1,2**p,m0,j)<0,p,m0,j)
# 6. q=101/100 with rigorous integer bounds: v <= 10^30 n^(-q) < v+1
def iroot(n,k):
    x=1<<(n.bit_length()//k+1)
    while True:
        y=((k-1)*x+n//x**(k-1))//k
        if y>=x:return x
        x=y
K=4608;P=10**3000;W=[0,0]+[iroot(P//n**101,100) for n in range(2,K+1)]
for n in range(2,K+1):ck('integer bounds',W[n]**100*n**101<=P<(W[n]+1)**100*n**101,n)
lo=[0]*3;hi=[0]*3
for n in range(3,K+1):
    a,b=n//2,n-n//2;lo.append(lo[a]+lo[b]+(n&1)*W[n]);hi.append(hi[a]+hi[b]+(n&1)*(W[n]+1))
def first(p):
    """smallest n with a root split (MB parts) strictly better than the MB tree; all comparisons decided by the bounds"""
    for n in range(3,K+1):
        r=[]
        for d in range(2+n%2,n-1,2):
            a=(n+d)//2;b=n-a;f=d**p
            if f*W[n]>=hi[n]:break
            if lo[a]+lo[b]+f*W[n]>=hi[n]:continue
            if hi[a]+hi[b]+f*(W[n]+1)<lo[n]:r.append((a,b));continue
            ck('undecided comparison',False,p,n,a,b)
        if r:return n,r
for p,want in ((3,(1280,[(641,639)])),(4,(4608,[(2305,2303)]))):
    r=first(p);print('q=1.01, f(d)=d^%d: smallest n for which the MB tree is not optimal: %s'%(p,r));ck('q=1.01',r==want,p,r)
# 2^(101/100)<2.014 and the bound (2) for f(2)=16, q=1.01
x=F(2014,1000);ck('2^1.01<2.014',2**101<x**100);b=(7*x-8)/(x-2);ck('bound (2)',b>435 and 2**808<435**100,b)
print('ALL OK' if not bad else 'FAILURES',sum(c.values()));print(dict(c));sys.exit(bool(bad))
