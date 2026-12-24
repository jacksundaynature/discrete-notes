"""Sections 2 to 4 on the rows of the game: all a<b with hmin<=a+b<=hmax, all r with gcd(a,b,r)=1 and delta>=1, laps 0..T with T=min(h+8,30). usage: check_plane.py hmin hmax"""
import sys
from collections import Counter
from math import gcd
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
            pl='inner' if d<=r<=h-d else 'edge'; T=min(h+8,30); c=(T+4)*h+r; Y=rows(seq(a,b,c,(T+1)*c),c,h,T); C['triples',pl]+=1
            rec('condition (*), '+pl,star(Y,a,r,h),(a,b,r))
            for t in range(T):
                y,n=Y[t],Y[t+1]; q=(a,b,r,t); K=kinks(y,a,h); C['laps',pl]+=1
                if pl=='inner': rec('6: next row by the local rule',step(y,a,r,h)==n,q)
                # Lemma 2.1
                for x in range(h):
                    v=(x+r)%h; w=(v+a)%h
                    if x in K:
                        if v not in K: rec('2.1(1)',(v in n)==(v in y) and (w in n)==(w in y),q)
                        else:
                            rec('control: every overlap has the sign +',v in n,q)
                            if v not in n: rec('2.1(5)',w in K and (x-a)%h not in K and (x+a)%h not in K,q)
                        if (x+a)%h in K:
                            rec('2.1(3)',v in n and (v+2*a)%h in n and w not in n,q); u=(x+a)%h; rec('2.1(4)',(u+r)%h not in K and (u-r)%h not in K,q)
                    elif (x-a)%h not in K: rec('2.1(2)',(v in n)==(x not in y),q)
                # Theorem 3.1 and its proof
                D,N=differ(y,h),differ(n,h); o=comps(D,y,a,r,h); w=comps(N,n,a,r,h); w0=comps(N,n,a,r,h,False)
                rec('3.1 number of components does not grow, '+pl,len(set(w.values()))<=len(set(o.values())),q); rec('4: at most one component, '+pl,len(set(w.values()))<=1,q)
                rec('control: without diagonal edges, '+pl,len(set(w0.values()))<=len(set(comps(D,y,a,r,h,False).values())),q)
                im={k:set() for k in o.values()}; hit=set(); KZ={(k-1)%h for k in K}
                for x in D:
                    v=(x+r)%h; T1=v in N and (v in n)!=(x in y); T2=(x-r)%h in D and ((x-r)%h in y)!=(x in y); R=x in N and (x in n)==(x in y)
                    if T2: rec('3 (V)',R,q)
                    if T1: im[o[x]].add(w[v]); hit.add(w[v])
                    if R:
                        hit.add(w[x])
                        if T2 or (x-a)%h not in D: im[o[x]].add(w[x])
                    u=(x+r+a)%h
                    if u in D and (x in y)==(u in y) and (x+a)%h not in D and v not in D:
                        S=x in K and v in K; rec('3 a bare diagonal edge comes from an overlap',S or (x in KZ and v in KZ),q)
                        C['bare diagonal edges with an overlap of sign +',((x if S else (x+1)%h)+r)%h in n]+=1
                rec('3 (1),(2): the points from one component are in one component',all(len(s)<=1 for s in im.values()),q)
                rec('3 (3): every new component is reached',hit==set(w.values()),q)
            K=kinks(Y[T],a,h)
            if Y[T]==Y[T-1] and K:
                rec('4 no overlap in the final row',not any((x+r)%h in K for x in K),(a,b,r)); s={(x+r)%h in Y[T] for x in K}
                if len(s)==1:
                    e=gcd(h,r+(a if True in s else -a)); Q=least(Y[T],h); rec('1.2 uniform: q=gcd(h,r+sa), %s, %s'%(pl,'all kinks survive' if len(K)==d else 'some kinks vanish'),Q==e,(a,b,r))
                    M={x%e for x in K}; rec('4 K modulo e is an interval',sum((x+1)%e not in M for x in M)==1,(a,b,r)); rec('control: uniform and q=h',Q==h,(a,b,r))
for k in sorted(C,key=str): print(*k,C[k])
print('first exceptions:'); [print(' ',k,ex[k]) for k in sorted(ex)]
