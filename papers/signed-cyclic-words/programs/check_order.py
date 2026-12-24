"""Theorem 8.1. all start words of length l, excess J+,J- <= M. x_i = end of the run i + its excess. REDUCTION at i: x_i>=x_{i+1}<x_{i+2}: delete i,i+1, x_{i+2} -> x_i-x_{i+1}+x_{i+2}.
(D1) every order of the reductions ends in the same labelled sequence, which increases strictly; (D2) its values are the ends of the runs of the final word, with signs; (D3) 0 < sum over + runs of x_i-x_{i-1} < l.
control: the same without x_{i+1}<x_{i+2}. usage: check_order.py l M"""
import itertools,sys
from collections import Counter
from functools import lru_cache
from words import run,comps
l,B=int(sys.argv[1]),int(sys.argv[2]); C=Counter()
@lru_cache(None)
def ends(x,strict):
    "x: tuple of (value, label), lifted. set of the results of all orders"
    k=len(x)
    if k==2 and not x[0][0]<x[1][0]<x[0][0]+l: return frozenset(['stuck'])
    g=lambda i:x[i%k][0]+l*(i//k); I=[i for i in range(k) if g(i)>=g(i+1) and (not strict or g(i+1)<g(i+2))]
    if not I: return frozenset([frozenset((v%l,m) for v,m in x)]) if all(g(i)<g(i+1) for i in range(k)) else frozenset(['stuck'])
    out=set()
    for i in I:
        j=(i+2)%k; y=list(x); y[j]=(g(i)-g(i+1)+g(i+2)-l*((i+2)//k),x[j][1]); out|=ends(tuple(v for t,v in enumerate(y) if t not in (i%k,(i+1)%k)),strict)
    return frozenset(out)
for s in itertools.product((-1,1),repeat=l):
    P=[n for n in range(l) if s[n]>0]; Q=[n for n in range(l) if s[n]<0]
    if not P or not Q: continue
    b=[n for n in range(l) if s[n]!=s[(n+1)%l]]; K=len(b)
    for jp in range(B+1):
        for jm in range(B+1):
            if abs(sum(s)+2*(jp-jm))>=l: continue
            for xx in comps(jp,len(P)):
                for yy in comps(jm,len(Q)):
                    e=[0]*l
                    for n,z in zip(P,xx): e[n]=z
                    for n,z in zip(Q,yy): e[n]=z
                    w,_=run([a*(1+2*c) for a,c in zip(s,e)]); fin=frozenset((n,w[n]) for n in range(l) if w[n]!=w[(n+1)%l]); lost=(K-len(fin))//2
                    x=tuple((n+sum(e[(n-k)%l] for k in range((n-b[i-1])%l or l)),i) for i,n in enumerate(b))
                    r=ends(x,True); C['(D1) one result, increasing',len(r)==1 and 'stuck' not in r]+=1
                    C['(D2) = final word; pairs lost %d'%lost,all(f!='stuck' and frozenset((v,s[b[m]]) for v,m in f)==fin for f in r)]+=1
                    S=sum(x[i][0]-(x[i-1][0]-(l if i==0 else 0)) for i in range(K) if s[b[i]]>0); C['(D3)',0<S<l]+=1
                    if lost:
                        q=ends(x,False); C['control: without the second inequality',len(q)==1 and all(f!='stuck' and frozenset((v,s[b[m]]) for v,m in f)==fin for f in q)]+=1
print('l',l,'J <=',B)
for k in sorted(C): print(' ',k,C[k])
