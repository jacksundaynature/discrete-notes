"""What is proved for a+b<=hmax: rows of type (H) with kinks, all r with gcd(a,b,r)=1, rows from the rule for wins and losses. 'AMR-2026-061' is the first applicable of Theorem C, Theorem 6.5, Proposition 6.6 there.
Condition (*) is tested in all laps and the words of the cycles are computed, so for these triples it is a finite proof. usage: check_cover.py hmax"""
import sys
from collections import Counter
from math import gcd
from rowlib import *
C=Counter(); left=[]
def conditions(a,b,r,N,P,q):
    h=a+b; d=gcd(a,b); dl=delta(a,b); l=q*d//gcd(q,d)
    if not(1<=N<=dl and (dl-N)%2==0 and N%d==0 and (N*r+(2*P-N)*a)%h==0 and P%(h//q)==0 and (N-P)%(h//q)==0): return False
    return (N//d*l)%h==0 and N//d*l//h>=1 and (N//d*l//h-l//d)%2==0
def candidate(a,b,r,kind):
    h=a+b; dl=delta(a,b); top=h if kind=='mixed' else gcd(h,r+a if kind=='+' else r-a); Q=[q for q in range(1,top) if top%q==0]
    return any(conditions(a,b,r,N,P,q) for N in range(1,dl+1) for P in ([N] if kind=='+' else [0] if kind=='-' else range(1,N)) for q in Q)
for h in range(3,int(sys.argv[1])+1):
    lam=next(p for p in range(2,h+1) if h%p==0)
    for a in range(1,(h+1)//2):
        b=h-a; d=delta(a,b)
        for r in range(h):
            if gcd(gcd(a,b),r)!=1: continue
            T=min(h+8,40); c=(T+4)*h+r; Y=rows(seq(a,b,c,(T+1)*c),c,h,T); K=kinks(Y[T],a,h)
            if Y[T]!=Y[T-1] or not K: continue
            s={(x+r)%h in Y[T] for x in K}; kind='mixed' if len(s)==2 else '+' if True in s else '-'; u='mixed' if kind=='mixed' else 'uniform'; pl='inner' if d<=r<=h-d else 'edge'; N=len(K)
            q=least(Y[T],h); want=h if kind=='mixed' else gcd(h,r+a if kind=='+' else r-a); assert q==want; st=star(Y,a,r,h); assert st
            C['condition (*) by Lemma 5.1' if covered(a,b,r) else 'condition (*) only by computation',u]+=1
            W=[w for _,w in cycles(Y[T],a,r,h)]; prim=any(power(w)==1 for w in W); cop=any(gcd(w.count(1),w.count(-1))==1 for w in W); one=len(set(comps(differ(Y[T],h),Y[T],a,r,h).values())); assert one==1
            if kind=='mixed': C['mixed',pl,'some kinks vanish' if N<d else 'all kinks survive']+=1
            how='AMR-2026-061' if d<lam or not candidate(a,b,r,kind) or Y[1]==Y[0] else 'Theorem 1.2 with Lemma 5.1' if kind!='mixed' and covered(a,b,r) else 'Theorem 1.2, (*) by computation' if kind!='mixed' else 'Theorem 1.3' if pl=='inner' and N==d else 'Theorem 1.4, coprime numbers of signs' if cop else 'Theorem 1.4, primitive word' if prim else 'left'
            C['proved by',how,u]+=1; C['proved by',how]+=1; C['rows']+=1
            if how=='left': C['left',pl]+=1; left.append((a,b,r))
for k in sorted(C,key=str): print(*((k,) if isinstance(k,str) else k),C[k])
print('left:',left)
