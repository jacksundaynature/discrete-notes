"""Theorem 1.4 and Corollary 1.5. Rows of type (H) with kinks from the rule for wins and losses, all r with gcd(a,b,r)=1, delta>=1. w is the word of the signs of a cycle, w=v^k with v primitive.
usage: check_powers.py hmin hmax"""
import sys
from collections import Counter
from rowlib import *
C=Counter(); ex={}
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok: ex.setdefault(k,x)
for h in range(int(sys.argv[1]),int(sys.argv[2])+1):
    for a in range(1,(h+1)//2):
        b=h-a; d=delta(a,b)
        if not d: continue
        for r in range(h):
            if gcd(gcd(a,b),r)>1: continue
            T=min(h+8,40); c=(T+4)*h+r; Y=rows(seq(a,b,c,(T+1)*c),c,h,T); F=Y[T]; K=kinks(F,a,h)
            if F!=Y[T-1] or not K: continue
            q=least(F,h); X=(a,b,r); W=[w for _,w in cycles(F,a,r,h)]; ks=[power(w) for w in W]; k=ks[0]
            for w in W: rec('cycle: ell*r+sigma*a=0 mod h',(len(w)*r+sum(w)*a)%h==0,X)
            for k1 in ks: rec('cycle: h/q divides k',k1%(h//q)==0,X)
            rec('row: all cycles have the same k',len(set(ks))==1,X)
            rec('row: kinks of a class have distance at least 3',not any((x+a)%h in K or (x+2*a)%h in K for x in K),X)
            rec('control: k=1 for all rows',k==1,X); rec('not proved: h/q=k',k==h//q,X)
            if len({s for w in W for s in w})==2:
                rec('mixed: every cycle has both signs',all(len(set(w))==2 for w in W),X)
                rec('mixed, not proved: k=1',set(ks)=={1},X); rec('mixed: q=h',q==h,X)
                if d<=5 and (d<=r<=h-d or b>=3*a): rec('mixed, rows of Corollary 1.5: k=1',set(ks)=={1},X)
                rec('control: mixed rows have only cycles with at most 3 elements',len(W[0])<=3,X)
for k in sorted(C,key=str): print(*k,C[k])
print('first exceptions:',ex)
