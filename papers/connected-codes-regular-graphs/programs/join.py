"""One step of the proof: a d-regular graph (d>=3) with a code S and components K1,K2 -> same S, one component less.  Returns (label of the case, new graph)."""
from codes import *
import random
R=random.Random(3)                                             # every choice that the proof leaves free is made at random
pick=lambda E:E[R.randrange(len(E))]
def lists(N,S,K):
    """edges of K: DD, cross (non-detector,detector), NN"""
    DD=[];X=[];NN=[]
    for u in bits(K):
        for v in bits(N[u]):
            a,b=S>>u&1,S>>v&1
            if a and b and u<v:DD.append((u,v))
            if b and not a:X.append((u,v))
            if not a and not b and u<v:NN.append((u,v))
    return DD,X,NN
def step(kind,N,S,K1,K2,d):
    tr=lambda v:N[v]&S
    a=lambda v:pc(N[v]&S)
    sw=lambda p,q:change(N,[p,q],[(p[0],q[1]),(q[0],p[1])])     # p0p1,q0q1 -> p0q1,q0p1
    nb=lambda E:next((e for e in R.sample(E,len(E)) if nonbridge(N,*e)),None)
    L={K:lists(N,S,K) for K in(K1,K2)}
    good=(lambda e:a(e[0])>=3) if kind[:3]=='DET' else (lambda e:True)
    G={K:[e for e in L[K][1] if good(e)] for K in L}
    g={K:nb(G[K]) for K in L}
    if g[K1] is None or g[K2] is None:                            # case A
        if g[K1] is not None:K1,K2=K2,K1
        DD1,X1,NN1=L[K1];DD2,X2,NN2=L[K2]
        full=lambda u:N[u]&~S==0                                  # all neighbours are detectors
        if kind[:3]!='DET':
            # Lemma 3 gives a piece of detectors with at most one cross edge and in it a non-bridge edge uv, u without cross edges.
            # The program uses all edges uv with the properties that the proof needs: at most one neighbour of u has a cross edge.
            P=[p for p in ((u,v) for x,y in DD1 for u,v in((x,y),(y,x))) if full(p[0]) and sum(a(t)<d for t in bits(N[p[0]]))<=1 and a(p[1])>=d-1 and nonbridge(N,*p)]
            if kind not in('ID','LD'):
                u,v=pick(P);x,y=pick(DD2)
                if a(x)<a(y):x,y=y,x
                return kind+' A',change(N,[(u,v),(x,y)],[(u,y),(v,x)])
            if DD2:return kind+' A1',sw(pick(P),pick(DD2))
            u,v=pick(P)
            x,y=g[K2]
            if kind=='ID':
                q=[t for t in bits(N[u]) if t!=v and (N[t]|1<<t)&S==(N[u]|1<<u)&S&~(1<<v)]
                if q:v=q[0];assert nonbridge(N,u,v)
                return 'ID A2'+('q' if q else ''),change(N,[(u,v),(x,y)],[(u,x),(v,y)])
            return 'LD A2',change(N,[(u,v),(x,y)],[(u,x),(v,y)])
        inH=[S&N[v] if S>>v&1 else 0 for v in range(len(N))]
        W2=[tr(w) for w in bits(K1&~S) if a(w)==2]
        C=[e for e in DD1 if nonbridge(inH,*e)]                    # edges on a cycle of H
        E2=[e for e in DD2 if min(a(e[0]),a(e[1]))>=2]
        if E2:
            u,v=pick(C);x,y=pick(E2)
            if a(u)<a(v):u,v=v,u
            if a(x)<a(y):x,y=y,x
            return kind+' A1',change(N,[(u,v),(x,y)],[(u,y),(v,x)])
        assert kind=='DET:LD'
        if G[K1]:return kind+' A2',sw(pick(G[K1]),g[K2])
        u,v=pick([e for e in C if (1<<e[0]|1<<e[1]) not in W2])
        l,p=pick(DD2);rem=[(u,v),(l,p)];add=[(u,p),(v,l)];used=set();r=0
        for m,o in((u,l),(v,p)):                                   # repair the 2-traces that contain u or v
            for w in bits(K1&~S&N[m]):
                x=pick([x for x in bits(N[o]&~S) if x not in used]);used.add(x)
                rem+=[(w,m),(x,o)];add+=[(w,o),(x,m)];r+=1
        return kind+' A3 repairs %d'%r,change(N,rem,add)
    # case B: both components have a non-bridge good cross edge
    e1,e2=g[K1],g[K2]
    if kind not in('ID','LD'):return kind+' B',sw(e1,e2)
    if (a(e1[0])==1)==(a(e2[0])==1):return kind+' B',sw(e1,e2)
    if a(e1[0])>1:K1,K2,e1,e2=K2,K1,e2,e1
    def single(K,y):return next((w for w in bits(K&~S&N[y]) if a(w)==1),None)
    if kind=='LD' or a(e2[1])>0:
        w=single(K2,e2[1]);return kind+' B'+('w' if w is not None else ''),sw(e1,e2 if w is None else (w,e2[1]))
    F=[e for e in L[K2][1] if a(e[1])>0]                           # ID, y2 isolated in H
    if F:
        x,y=pick(F);w=single(K2,y);return 'ID B1',sw(e1,(x if w is None else w,y))
    F=[e for e in L[K1][1] if a(e[0])>1]
    if F:return 'ID B2',sw(pick(F),e2)
    f=nb(L[K1][2])
    if L[K2][2]:return 'ID B3',sw(f,pick(L[K2][2]))
    return 'ID B4',change(N,[f,e2],[(f[0],e2[1]),(f[1],e2[0])])
