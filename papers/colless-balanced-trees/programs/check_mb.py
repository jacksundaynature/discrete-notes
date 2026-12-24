#!/usr/bin/env python3
"""Checks for paper.md (exact arithmetic, standard library).
python3 check_mb.py            all checks
python3 check_mb.py control    (Q) for a-b>=2, a decreasing weight, and a wrong list in Proposition 4(a); all must be reported"""
import random,sys
from collections import Counter
from fractions import Fraction as F
CONTROL=sys.argv[1:]==['control'];c=Counter();bad=Counter()
def ck(name,ok,*info):
    c[name]+=1
    if not ok:
        if not bad[name]:print('FAIL',name,*info)
        bad[name]+=1
# 1. the lemma and every case of its proof
N=60 if CONTROL else 130
for s in range(3,N+2):
    M=[0]*(N+2)
    for n in range(s,N+2):M[n]=M[n//2]+M[(n+1)//2]+n%2
    S=lambda a,b:M[a]+M[b]+a-b-M[a+b]
    for n in range(N+1):
        for b in range(n//2+1):
            a=n-b;x,y=a//2,b//2;d=x-y;small=b<s and a-b>=3
            ck('(P)',S(a,b)>=0,s,a,b)
            if b<s and a-b>=(2 if CONTROL else 3):ck('(Q)',S(a,b)>=1,s,a,b)
            if n<s:continue
            if a%2==b%2==0:
                ck('identity even,even',S(a,b)==2*S(x,y),s,a,b)
                if small and d==2:ck('(Z) even,even',S(x,y)>=2,s,a,b)
            elif a%2==b%2==1:
                if d:ck('identity odd,odd',S(a,b)==S(x+1,y)+S(x,y+1)+(a>=s)+(b>=s),s,a,b)
                else:ck('identity odd,odd',S(a,b)==0,s,a,b)
            elif a%2:
                ck('identity odd,even',S(a,b)==S(x,y)+S(x+1,y)-1+(a>=s),s,a,b)
                if a<s:ck('(P) odd,even, a<s',M[n]==1,s,a,b)
                if small and d<=2:ck('(Z) odd,even',(S(x+1,y) if d==1 else S(x,y))>=2,s,a,b)
            else:
                ck('identity even,odd',S(a,b)==S(x,y)+S(x,y+1)-1+(b>=s),s,a,b)
                if a==b+1:ck('(P) even,odd, a=b+1',S(a,b)==0,s,a,b)
                if small and d<=3:ck('(Z) even,odd',(S(x,y) if d==2 else S(x,y+1))>=2,s,a,b)
# 2. Theorem 1 on the generating weights, by the minimum over all splits; Proposition 4
def gfb(n):
    p=2**(n.bit_length()-1);r=n-p
    return (n//2,n//2) if r==0 else (max(r,p),min(r,p)) if 2*r>=p else (n-p//2,p//2)
def tab(h,N):
    """least cost, optimal root splits, cost of the MB tree and of the GFB tree"""
    L=[0,0];R=[None,None];B=[0,0];G=[0,0]
    for n in range(2,N+1):
        v=[L[n-b]+L[b]+h(n-2*b,n) for b in range(1,n//2+1)];m=min(v)
        L.append(m);R.append([b+1 for b,z in enumerate(v) if z==m]);B.append(B[n//2]+B[n-n//2]+h(n%2,n));a,p=gfb(n);G.append(G[a]+G[p]+h(a-p,n))
    return L,R,B,G
K=80 if CONTROL else 200;up=set(range(3,K+1));down=set(up)
for s in range(3,K+1):
    L,R,B,G=tab(lambda d,n:d if n>=s else 0,K);ck('Theorem 1, weight 1 from s on',B==L,s);up-={n for n in up if G[n]>L[n]}
    L,R,B,G=tab(lambda d,n:d if n<=s else 0,K);down-={n for n in down if B[n]>L[n]}
near={2**k+e for k in range(1,9) for e in ((0,1) if CONTROL else (-1,0,1))}
ck('Proposition 4(a)',up=={n for n in range(3,K+1) if n in near},sorted(up));ck('Proposition 4(b)',down=={n for n in range(3,K+1) if n==3 or n&(n-1)==0},sorted(down))
print('3<=n<=%d: GFB optimal for all nondecreasing w>=0:'%K,sorted(up));print('3<=n<=%d: MB optimal for all nonincreasing w>=0:'%K,sorted(down))
if CONTROL:
    L,R,B,G=tab(lambda d,n:d*F(1,n),40);ck('Theorem 1 with the weight 1/n',B==L,'first n',next(n for n in range(41) if B[n]>L[n]))
    print('control:',dict(bad));sys.exit(1 if bad else 0)
# 3. Theorem 2 with pseudorandom costs
rnd=random.Random(20261224)
for trial in range(300):
    n=rnd.randint(4,40);strict=trial%2;w=[0]*(n+1);h={}
    for j in range(3,n+1):w[j]=w[j-1]+rnd.choice((0,0,1,rnd.randint(0,9)))
    for j in range(2,n+1):
        for d in range(j%2,j-1,2):h[d,j]=0 if d==0 else w[j] if d==1 else d*w[j]+strict+rnd.choice((0,rnd.randint(0,20)))
    L,R,B,G=tab(lambda d,j:h[d,j],n);ck('Theorem 2',B==L,trial)
    if strict:ck('Theorem 2, only the MB tree',all(R[t]==[t//2] for t in range(2,n+1)),trial)
# 4. examples and remarks
L,R,B,G=tab(lambda d,n:min(d,2),9);ck('min(d,2), n=9',L[9]==2 and B[9]==3 and 1 in R[9] and L[8]==0)
L,R,B,G=tab(lambda d,n:F(d*d,n),300);ck('(a-b)^2/n, n<=300',B==L)
L,R,B,G=tab(lambda d,n:F(d*d,n*n),6);ck('(a-b)^2/n^2, n=6',L[6]==F(1,9) and B[6]==F(2,9))
print('ALL OK' if not bad else 'FAILURES',sum(c.values()));print(dict(c));sys.exit(bool(bad))
