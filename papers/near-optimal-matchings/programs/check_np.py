#!/usr/bin/env python3
"""Checks for the report on (mP2, K_n - e)-free graphs. Standard library only; deterministic.
A. the graphs L(C5[t]), t odd: diamond-free, omega=2t, chi=2t+1, largest induced mP2.
B. the colouring procedure of Proposition 6 on graphs built from big cliques plus a rest R.
C. broken controls: a hypothesis or a step is removed and the check has to fail."""
import random, sys
from itertools import combinations
bits=lambda x:[i for i in range(x.bit_length()) if x>>i&1]
fails=0
def report(name,ok):
    global fails
    print(('ok    ' if ok else 'FAILED'),name,flush=True); fails+=not ok
# ---------- A
def blowup(t):            # C5 with every vertex replaced by t independent vertices
    return [(i*t+a,((i+1)%5)*t+b) for i in range(5) for a in range(t) for b in range(t)]
def linegraph(E):
    A=[0]*len(E)
    for i,j in combinations(range(len(E)),2):
        if set(E[i])&set(E[j]): A[i]|=1<<j; A[j]|=1<<i
    return A
def has_Kn_minus_e(A,n):  # two nonadjacent vertices with a clique of size n-2 in the common neighbourhood
    def cl(P,k):
        if k==0: return True
        for v in bits(P):
            if cl(P&A[v]&~((2<<v)-1),k-1): return True
        return False
    return any(not A[u]>>v&1 and cl(A[u]&A[v],n-2) for u,v in combinations(range(len(A)),2))
def omega(A):
    best=0
    def rec(P,s):
        nonlocal best
        best=max(best,s)
        while P and s+bin(P).count('1')>best:
            v=P.bit_length()-1; P&=~(1<<v); rec(P&A[v],s+1)
    rec((1<<len(A))-1,0); return best
def edgecolour(E,nv,k,seed,tries=400):   # proper k-edge-colouring by Kempe chains (random restarts); None if not found
    rng=random.Random(seed)
    for _ in range(tries):
        at=[[None]*k for _ in range(nv)]; col={}; F=E[:]; rng.shuffle(F); ok=True
        for e in F:
            for _ in range(60):
                u,v=e
                fu=[c for c in range(k) if at[u][c] is None]; fv=[c for c in range(k) if at[v][c] is None]
                com=set(fu)&set(fv)
                if com:
                    c=rng.choice(sorted(com)); col[e]=c; at[u][c]=e; at[v][c]=e; break
                if not fu or not fv: ok=False; break
                a,b=rng.choice(fu),rng.choice(fv); path=[]; x=v; c=a     # swap a/b on the chain from v
                while at[x][c] is not None:
                    f=at[x][c]; path.append(f); x=f[0] if f[1]==x else f[1]; c=a+b-c
                for f in path:
                    for y in f:
                        if at[y][col[f]]==f: at[y][col[f]]=None
                for f in path: col[f]=a+b-col[f]
                for f in path:
                    for y in f: at[y][col[f]]=f
            else: ok=False
            if not ok: break
        if ok and len(col)==len(E): return col
    return None
def max_mP2(A):           # exact, for small graphs
    best=0
    def rec(P,s):
        nonlocal best
        best=max(best,s)
        if s+bin(P).count('1')//2<=best: return
        P0=P
        while P:
            v=P.bit_length()-1
            if s+bin(P).count('1')//2<=best: return
            P&=~(1<<v)
            for u in bits(P&A[v]): rec(P&~A[v]&~A[u]&~(1<<u),s+1)
    rec((1<<len(A))-1,0); return best
for t in (1,3,5):
    E=blowup(t); A=linegraph(E); nv=5*t; w=2*t
    report(f't={t}: L(C5[t]) has {len(E)} vertices and is diamond-free',not has_Kn_minus_e(A,4))
    report(f't={t}: omega = {w}',omega(A)==w)
    report(f't={t}: chi > omega, since {len(E)} > {w}*{(nv-1)//2}',len(E)>w*((nv-1)//2))
    c=edgecolour(E,nv,w+1,1); good=c is not None and all(c[e]!=c[f] for e,f in combinations(E,2) if set(e)&set(f))
    report(f't={t}: a proper colouring with {w+1} colours was found',good)
    # induced mP2 in L(H) = m vertex-disjoint P3 in H; so m <= floor(5t/3)
    if t<=3:
        # disjoint P3 in H: exact by search over vertex sets
        nb=[0]*nv
        for u,v in E: nb[u]|=1<<v; nb[v]|=1<<u
        from functools import lru_cache
        @lru_cache(None)
        def pk(P):
            if not P: return 0
            v=P.bit_length()-1; R=P&~(1<<v); b=pk(R)
            for x,y in combinations(bits(R),2):
                if (nb[v]>>x&1)+(nb[v]>>y&1)+(nb[x]>>y&1)>=2: b=max(b,1+pk(R&~(1<<x)&~(1<<y)))
            return b
        p=pk((1<<nv)-1); report(f't={t}: largest induced mP2 has m = {p} = floor(5t/3)',p==5*t//3)
        if t==1: report('t=1: the same value by direct search in the line graph',max_mP2(A)==p)
# control for the chi test: C4[t] (bipartite) has chi' = Delta
E=[(i*3+a,((i+1)%4)*3+b) for i in range(4) for a in range(3) for b in range(3)]
report('control: L(C4[3]) is coloured with omega = 6 colours',edgecolour(E,12,6,1) is not None)
# ---------- B
def build(rng,k,m,d,rest):
    """m-1 cliques of size k; each outside vertex has <= d neighbours in each clique; two cliques share <= d vertices"""
    B=m-1
    while True:               # draw the cliques again until the condition of Lemma 3 holds
        Q=[]; nxt=0
        for i in range(B):
            S=set()
            for j in range(i):
                own=[v for v in Q[j] if sum(v in q for q in Q)==1]
                S|=set(rng.sample(own,rng.randint(0,d)))
            while len(S)<k: S.add(nxt); nxt+=1
            Q.append(S)
        n=nxt; adj=[set() for _ in range(n)]
        for q in Q:
            for v in q: adj[v]|=q-{v}
        if all(len(adj[v]&q)<=d for q in Q for v in range(n) if v not in q): break
    def cnt(v,q): return len(adj[v]&q)
    def fits(u,v): # adding uv keeps the condition
        return all((u in q or cnt(u,q)+(v in q)<=d) and (v in q or cnt(v,q)+(u in q)<=d) for q in Q)
    for i,j in combinations(range(B),2):
        a,b=sorted(Q[i]-Q[j]),sorted(Q[j]-Q[i])
        for _ in range(3*d):
            rng.shuffle(b)
            for u,v in zip(a,b):
                if u!=v and v not in adj[u] and fits(u,v): adj[u].add(v); adj[v].add(u)
    I=[]                      # rest: complete multipartite-like, `rest` independent sets
    for c in range(rest):
        I.append(list(range(n,n+2*k))); n+=2*k; adj+= [set() for _ in range(2*k)]
    for x,y in combinations(range(rest),2):
        for u in I[x]:
            for v in I[y]:
                if rng.random()<.5: adj[u].add(v); adj[v].add(u)
    for part in I:
        for u in part:
            for q in Q:
                for v in rng.sample(sorted(q),d):
                    if len(adj[u]&q)<d and all(v not in p or len(adj[u]&p)<d for p in Q): adj[u].add(v); adj[v].add(u)
    return Q,I,adj
def colour(Q,I,adj,k,d,split=True):
    col={}; U=set().union(*Q)
    S=[v for v in U if sum(v in q for q in Q)>1]
    if len(S)>k: return 'S'
    for c,v in enumerate(S): col[v]=c
    for q in Q:
        X=[v for v in q if v not in col]; free=set(range(k))-{col[v] for v in q if v in col}
        allow={v:sorted(free-{col[u] for u in adj[v] if u in col}) for v in X}; mate={}
        def aug(v,seen):
            for c in allow[v]:
                if c not in seen:
                    seen.add(c)
                    if c not in mate or aug(mate[c],seen): mate[c]=v; return True
            return False
        for v in X:
            if not aug(v,set()): return 'Hall'
        for c,v in mate.items(): col[v]=c
    D=len(Q)*d
    for j,part in enumerate(I):
        pal=range(j*(D+1),(j+1)*(D+1)) if split else range(D+1)
        for u in part:
            f={col[v] for v in adj[u]&U}; c=[c for c in pal if c not in f]
            if not c or c[0]>=k: return 'rest'
            col[u]=c[0]
    return 'proper' if all(col[u]!=col[v] for u in range(len(adj)) for v in adj[u]) else 'improper'
rng=random.Random(117); tot=0; res={}
sys.setrecursionlimit(10000)
for m in (2,3,4):
    for d in (1,2):
        for rest in (1,2,3):
            D=(m-1)*d; k=max(3*(m-2)*d,(m-1)*(m-2)//2*d,rest*(D+1),2*D+2)
            for _ in range(15):
                Q,I,adj=build(rng,k,m,d,rest)
                assert all(len(adj[v]&q)<=d for q in Q for v in range(len(adj)) if v not in q)
                r=colour(Q,I,adj,k,d); res[r]=res.get(r,0)+1; tot+=1
report(f'the procedure gives a proper colouring with omega = k colours in {tot} of {tot} graphs',res=={'proper':tot})
# ---------- C
bad=0
for _ in range(15):
    Q,I,adj=build(rng,12,3,1,3); bad+=colour(Q,I,adj,12,1,split=False)!='proper'
report('control: with one palette for all independent sets the colouring is not proper (15 of 15)',bad==15)
k=8; Q=[set(range(k)),set(range(k,2*k))]; adj=[set() for _ in range(2*k)]
for q in Q:
    for v in q: adj[v]|=q-{v}
for v in Q[0]: adj[v].add(k); adj[k].add(v)      # vertex k is complete to the first clique: Lemma 3 violated
report('control: without Lemma 3 the matching step fails',colour(Q,[],adj,k,1)=='Hall')
print('all checks passed' if not fails else f'{fails} checks FAILED'); sys.exit(bool(fails))
