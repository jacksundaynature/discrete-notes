"""q(3), q(4): smallest tanglegram containing all tanglegrams of size 3 (4). Control: numbers of classes 1,1,2,13,114."""
import itertools,sys
from functools import lru_cache
N=int(sys.argv[1])
sh={1:[0]}
for n in range(2,N+1): sh[n]=[(a,b) for i in range(1,n//2+1) for p,a in enumerate(sh[n-i]) for q,b in enumerate(sh[i]) if not(2*i==n and q>p)]
rank={s:(n,i) for n in sh for i,s in enumerate(sh[n])}
def build(t):       # t: tree with labelled leaves (ints) -> (shape, order of labels)
    if isinstance(t,int): return 0,(t,)
    (a,x),(b,y)=build(t[0]),build(t[1])
    if rank[a]<rank[b] : a,x,b,y=b,y,a,x
    if rank[a][0]==rank[b][0] and rank[a][1]<rank[b][1]: a,x,b,y=b,y,a,x
    return (a,b),x+y
def lab(s,it): return next(it) if s==0 else (lab(s[0],it),lab(s[1],it))
def dele(t,i):
    if isinstance(t,int): return None if t==i else t
    a,b=dele(t[0],i),dele(t[1],i); return b if a is None else a if b is None else (a,b)
@lru_cache(None)
def cut(s,n,i): return build(dele(lab(s,iter(range(n))),i))
@lru_cache(None)
def auts(s,n):
    t=lab(s,iter(range(n)))
    def g(t):
        if isinstance(t,int): return [(t,)]
        A,B=g(t[0]),g(t[1]); r=[a+b for a in A for b in B]
        if build(t[0])[0]==build(t[1])[0]: r+=[b+a for a in A for b in B]
        return r
    return g(t)
def classes(n):
    out={}; c=0
    for L in sh[n]:
        for R in sh[n]:
            d={}
            for p in itertools.permutations(range(n)):
                if p in d: continue
                for g in auts(L,n):
                    for h in auts(R,n):
                        q=[0]*n
                        for i in range(n): q[g[i]]=h[p[i]]
                        d[tuple(q)]=c
                c+=1
            out[L,R]=d
    return out,c
print('classes',[classes(n)[1] for n in range(1,6)])
for k in (3,4):
    cl,c=classes(k); mask={K:{p:1<<i for p,i in d.items()} for K,d in cl.items()}; full=(1<<c)-1
    for n in range(k+1,N+1):
        new={}; best=0; num=0; ex=None
        for L in sh[n]:
            for R in sh[n]:
                d={}
                for p in itertools.permutations(range(n)):
                    m=0
                    for i in range(n):
                        l,x=cut(L,n,i); r,y=cut(R,n,p[i]); inv={v:j for j,v in enumerate(y)}
                        m|=mask[l,r][tuple(inv[p[v]] for v in x)]
                    d[p]=m; b=bin(m).count('1')
                    if b>best: best=b; ex=(L,R,p)
                if n<N: new[L,R]=d
        print('k',k,'size',n,'most classes contained',best,'of',c,ex if best==c else '',flush=True)
        if best==c: break
        mask=new
