"""ERR:LD sets with the period g*e1: no density below the target (exact integers).
Layers of g cells along e2; words = consecutive layers; a cycle with negative weight would be a sparser set.
Only constraints inside `width` consecutive layers are used; leaving constraints out can only lower the minimum.
usage: check_cylinder.py GRID e1x e1y g num den width"""
import sys
import numpy as np
g0,ex,ey,g,num,den,width=sys.argv[1],*map(int,sys.argv[2:])
nb=[(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]+([(1,-1),(-1,1)] if g0=='KING' else [])
# e2 with det(e1,e2)=1
e2=next((a,b) for a in range(-3,4) for b in range(-3,4) if ex*b-ey*a==1 and abs(a)+abs(b)<=2)
co=lambda p:((p[0]*e2[1]-p[1]*e2[0])%g, ex*p[1]-ey*p[0])       # (position, layer)
rep=lambda u,d:0 if u is None else 2 if u==d else int((u[0]-d[0],u[1]-d[1]) in nb)
def ds(u,v):
    c={(u[0]+a,u[1]+b) for a,b in nb+[(0,0)]}|(set() if v is None else {(v[0]+a,v[1]+b) for a,b in nb+[(0,0)]})
    return [d for d in c if rep(u,d)!=rep(v,d)]
base=[ds((0,0),None)]+[ds((0,0),(i,j)) for i in range(-2,3) for j in range(-2,3) if (i,j)>(0,0)]
cons=set()
for D in base:
    q=[co(p) for p in D]; m=min(l for _,l in q)
    for s in range(g):
        d={}
        for a,l in q: d[((a+s)%g,l-m)]=d.get(((a+s)%g,l-m),0)+1
        cons.add(tuple(sorted(d.items())))
span=max(l for c in cons for (_,l),_ in c)+1
print('constraints span',span,'layers; used:',min(span,width)); span=min(span,width)
def flt(W,w):       # words of w layers, newest layer lowest bits; constraints that use layer 0 (oldest) .. and end at the newest
    for c in cons:
        t=max(l for (_,l),_ in c)
        if t>=w: continue
        s=np.zeros(len(W),dtype=np.int16)
        for (a,l),k in c: s+=(((W>>np.uint64(g*(t-l)+a))&np.uint64(1))*k).astype(np.int16)
        W=W[s>=3]
    return W
one=np.arange(1<<g,dtype=np.uint64); W=flt(one,1); w=1
def trim(W,w):      # keep words with a predecessor and a successor
    M=np.uint64((1<<(g*(w-1)))-1)
    while w>1:
        suf=np.unique(W&M); pre=np.unique(W>>np.uint64(g)); k=np.intersect1d(suf,pre)
        N=W[np.isin(W&M,k)&np.isin(W>>np.uint64(g),k)]
        if len(N)==len(W): return W
        W=N
    return W
while w<span:
    M=np.uint64((1<<(g*(w-1)))-1) if w>1 else np.uint64(0)
    pre=W>>np.uint64(g); o=np.argsort(pre,kind='stable'); pre=pre[o]; Ws=W[o]
    lo=np.searchsorted(pre,W&M,'left'); n=np.searchsorted(pre,W&M,'right')-lo
    i=np.repeat(np.arange(len(W)),n); j=np.arange(n.sum())-np.repeat(np.cumsum(n)-n,n)+np.repeat(lo,n)
    N=(W[i]<<np.uint64(g))|(Ws[j]&np.uint64((1<<g)-1)); del i,j
    w+=1; W=trim(flt(N,w),w); print('layers',w,'words',len(W),flush=True)
M=np.uint64((1<<(g*(span-1)))-1); V=np.unique(W>>np.uint64(g)); a=np.searchsorted(V,W>>np.uint64(g)); b=np.searchsorted(V,W&M)
last=W&np.uint64((1<<g)-1); c=sum(((last>>np.uint64(i))&np.uint64(1)).astype(np.int64) for i in range(g))
def neg(p,q):       # is there a cycle of density < p/q ?   potentials by Bellman-Ford
    wt=c*q-p*g; x=np.zeros(len(V),dtype=np.int64); B=-(p*g)*(len(V)+1)
    for it in range(20000):
        y=x.copy(); np.minimum.at(y,b,x[a]+wt)
        if (y==x).all(): return False,it,int(-x.min())
        x=y
        if x.min()<B: return True,it,None
    return None,it,int(-x.min())
r,it,mx=neg(num,den); print(g0,'period',(g*ex,g*ey),'states',len(V),'edges',len(W),'no cycle below %d/%d:'%(num,den),r is False,'rounds',it,'max potential',mx)
r,it,mx=neg(num*1000+1,den*1000); print('control with a target slightly above: rejected:',r is not False)
