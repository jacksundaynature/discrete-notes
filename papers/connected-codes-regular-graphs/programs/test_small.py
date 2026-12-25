"""All codes of all small connected regular graphs: every pair for small sizes, random pairs otherwise."""
import sys,random,collections,time
from codes import *;from join import step;from gen import *
rng=random.Random(7)
def canon(N):
    """complete invariant for tiny graphs: least adjacency code over BFS-type orders"""
    n=len(N);best=None
    def rec(order,left,code):
        nonlocal best
        if best is not None and code>best[:len(code)]:return
        if not left:
            if best is None or code<best:best=code
            return
        f=next((u for u in order if N[u]&left),None)
        for v in bits(N[f]&left):rec(order+[v],left&~(1<<v),code+(tuple(-(N[v]>>u&1) for u in order),))
    for r in range(n):rec([r],((1<<n)-1)&~(1<<r),())
    return best
want={(4,3):1,(6,3):2,(8,3):5,(10,3):19,(5,4):1,(6,4):1,(7,4):2,(8,4):6,(6,5):1,(8,5):3}
GR={}
for (n,d),c in want.items():
    s={};t=0
    while len(s)<c:
        N=connreg(n,d,rng);s.setdefault(canon(N),N);t+=1
        assert t<20000,(n,d,len(s))
    GR[n,d]=list(s.values())
hits=collections.Counter();bad=0;pairs=0
for d in(3,4,5):
    for k in KINDS:
        L=[(N,S) for (n,e),G in GR.items() if e==d for N in G for S in range(1,1<<n) if valid(k,N,S)]
        if not L:print(d,k,'no codes');continue
        full=len(L)**2<=6000
        P=[(x,y) for x in L for y in L] if full else [(rng.choice(L),rng.choice(L)) for _ in range(6000)]
        for (A,S),(B,T) in P:
            N=union(A,B);U=S|T<<len(A);K1=(1<<len(A))-1;K2=((1<<len(B))-1)<<len(A)
            lab,M=step(k,N,U,K1,K2,d);pairs+=1;hits[lab]+=1
            if not(valid(k,M,U) and len(comps(M))==1 and all(pc(x)==d for x in M)):
                bad+=1
                if bad<6:print('BAD',lab,d,A,S,B,T)
        print('d',d,k,'codes',len(L),'pairs',len(P),'all' if full else 'random',flush=True)
print('small: graphs',sum(map(len,GR.values())),'pairs',pairs,'bad',bad);print(sorted(hits.items()))
sys.exit(bad>0)
