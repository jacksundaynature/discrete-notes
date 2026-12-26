#!/usr/bin/env python3
"""Checks for the report on (aP4, K_n - e)-free graphs. Standard library only; deterministic. Not used in the proof."""
import random, sys
from itertools import combinations, permutations, product
bits=lambda x:[i for i in range(x.bit_length()) if x>>i&1]
fails=0
def report(name,ok):
    global fails
    print(('ok    ' if ok else 'FAILED'),name,flush=True); fails+=not ok
def edge(A,u,v): A[u]|=1<<v; A[v]|=1<<u
def clique(A,Q):
    for u,v in combinations(Q,2): edge(A,u,v)
def L3(A,Qs,d): return all(bin(A[x]&q).count('1')<=d for q in Qs for x in range(len(A)) if not q>>x&1)
def isP4(A,p): return all((A[p[i]]>>p[j]&1)==(j==i+1) for i in range(4) for j in range(i+1,4))
def findP4(A,P):               # an induced P4 inside the vertex set P, or None
    for b in bits(P):
        for c in bits(A[b]&P):
            if c<b: continue
            X=A[b]&P&~A[c]&~(1<<c); Y=A[c]&P&~A[b]&~(1<<b)
            for x in bits(X):
                y=Y&~A[x]
                if y: return (x,b,c,y.bit_length()-1)
    return None
mask=lambda S:sum(1<<i for i in set(S))
# ---------- 1. Lemma 4: P4-free graphs have chi = omega; the recursion h_a
def omega(A,P):
    if not P: return 0
    v=P.bit_length()-1; return max(1+omega(A,P&A[v]),omega(A,P&~(1<<v)))
def chi(A,n):
    def rec(v,col,m,k):
        if v==n: return True
        for c in range(min(m+1,k)):
            if all(not(A[v]>>u&1) or col[u]!=c for u in range(v)):
                if rec(v+1,col+[c],max(m,c+1),k): return True
        return False
    k=1
    while not rec(0,[],0,k): k+=1
    return k
tot=bad=badall=0
for n in range(1,7):
    E=list(combinations(range(n),2))
    for x in range(1<<len(E)):
        A=[0]*n
        for i,(u,v) in enumerate(E):
            if x>>i&1: edge(A,u,v)
        if findP4(A,(1<<n)-1):
            if n==5: badall+=chi(A,n)!=omega(A,(1<<n)-1)
            continue
        tot+=1; bad+=chi(A,n)!=omega(A,(1<<n)-1)
report(f'Lemma 4, a=1: chi = omega for all {tot} labelled P4-free graphs with at most 6 vertices',bad==0)
report(f'control: chi > omega for {badall} labelled graphs with 5 vertices that contain P4 (the 12 cycles C5)',badall==12)
# ---------- 2. Lemma 5 (i),(ii) for d=1, all configurations of small cliques
def matchings(X,Y):
    if not X: yield []; return
    for M in matchings(X[1:],Y):
        yield M
        for y in Y:
            if all(y!=b for _,b in M): yield M+[(X[0],y)]
def two(k,share):
    """all pairs of k-cliques with `share` common vertices, d=1: is each cross edge q-u the middle of an induced P4 q'quu'?"""
    Q=list(range(k)); R=list(range(k-share,2*k-share)); X=Q[:k-share]; Y=R[share:]; tot=0; good=True
    for M in matchings(X,Y):
        A=[0]*(2*k-share); clique(A,Q); clique(A,R)
        for u,v in M: edge(A,u,v)
        if not L3(A,[mask(Q),mask(R)],1): continue
        tot+=1
        for q,u in M:
            good&=any(isP4(A,(q1,q,u,u1)) for q1 in X if q1!=q for u1 in Y if u1!=u)
    return tot,good
for share in (0,1):
    t,g=two(5,share); report(f'Lemma 5 (i), d=1, two 5-cliques with {share} common vertices: all {t} configurations',g)
t,g=two(2,0); report('control: with 2-cliques the statement of (i) fails',not g)
def three(k):
    """Q contains v,v'; Q' contains v; Q'' contains v'; d=1; all edges between Q'-v, Q''-v' and to Q"""
    Q=list(range(k)); v,w=0,1; Q1=[v]+list(range(k,2*k-1)); Q2=[w]+list(range(2*k-1,3*k-2)); tot=0; good=True
    qs=[mask(Q),mask(Q1),mask(Q2)]
    for M in matchings(Q1[1:],Q2[1:]):
        A=[0]*(3*k-2)
        for q in (Q,Q1,Q2): clique(A,q)
        for a,b in M: edge(A,a,b)
        if not L3(A,qs,1): continue
        tot+=1; good&=any(isP4(A,(x,v,w,y)) for x in Q1[1:] for y in Q2[1:])
    return tot,good
t,g=three(5); report(f'Lemma 5 (ii), d=1, three 5-cliques: all {t} configurations',g)
t,g=three(2); report('control: with 2-cliques the statement of (ii) fails',not g)
# ---------- 3. Lemma 7: the choice of the 2a vertices
rng=random.Random(130)
def transversal(a,d,size):
    """W_1..W_a of the given size; every x has a private-or-shared neighbour f(x); every f has <= d neighbours in each W_l"""
    W=[[(i,j) for j in range(size)] for i in range(a)]; f={}; nb=[]
    for i in range(a):
        order=W[i][:]; rng.shuffle(order)
        while order:
            g=order[:rng.randint(1,d)]; order=order[len(g):]; N=set(g)
            for l in range(a):
                if l!=i: N|=set(rng.sample(W[l],min(d,size)))
            for x in g: f[x]=len(nb)
            nb.append(N)
    def rec(i,ch):
        if i==a: return True
        for x,y in combinations(W[i],2):
            c=ch+[x,y]
            if all(q not in nb[f[p]] for p in (x,y) for q in c if q!=p) and all(q not in nb[f[p]] for p in ch for q in (x,y)):
                if rec(i+1,c): return True
        return False
    return rec(0,[])
for a,d in ((1,1),(1,2),(2,1),(2,2),(3,1)):
    size=4*a*a*d+1; report(f'Lemma 7, a={a}, d={d}: a choice exists in 200 of 200 random systems with |W_i| = {size}',all(transversal(a,d,size) for _ in range(200)))
report('control: with |W_i| = d = 2 and a = 1 there is a system without a choice',not all(transversal(1,2,2) for _ in range(200)))
# ---------- 4. rounds and cores on 2P4-free, (K4-e)-free graphs with many large cliques
def cliquegraph(N,k,cent):
    """N cliques of size k, `cent` of them with one common vertex; one special vertex in each other clique; the special vertices
    form a bipartite graph without 2P2 (nested neighbourhoods). Lemma 3 holds for the cliques with d=1."""
    A=[]; Q=[]
    def new(): A.append(0); return len(A)-1
    c=new(); D=[]
    for i in range(N):
        q=([c] if i<cent else [])+[new() for _ in range(k-(i<cent))]
        clique(A,q); Q.append(mask(q))
        if i>=cent: D.append(q[-1])
    h=len(D)//2; X,Y=D[:h],D[h:]
    for x in X:
        for y in Y[:rng.randint(len(Y)-2,len(Y))]: edge(A,x,y)
    return A,Q
def two_P4(A):                 # is there an induced 2P4?
    full=(1<<len(A))-1; seen=set()
    for b in range(len(A)):
        for c in bits(A[b]&~((2<<b)-1)):
            for x in bits(A[b]&~A[c]&~(1<<c)):
                for y in bits(A[c]&~A[b]&~(1<<b)&~A[x]):
                    F=full&~(A[x]|A[b]|A[c]|A[y])&~mask((x,b,c,y))
                    if F not in seen:
                        seen.add(F)
                        if findP4(A,F): return True
    return False
def rounds(A,L):
    P=(1<<len(A))-1; res=[]
    for _ in range(L):
        F=P; got=0
        while True:
            q=findP4(A,F)
            if not q: break
            for x in q: got|=1<<x; F&=~(A[x]|1<<x)
        res.append(got); P&=~got
    return res
def cores(A,Q,Ps,d,drop=True,centres=True):
    Z=0
    for x in Ps: Z|=x
    ne=[q for q in Q if sum(bool(q&x) for x in Ps)<=d]
    NZ=lambda q:sum(1<<x for x in bits(q&~Z) if A[x]&Z&~q)
    Q1=[q&~Z&~(NZ(q) if drop else 0) for q in ne]
    M=[0]*len(ne)
    for i,j in permutations(range(len(ne)),2): M[i]|=Q1[i]&ne[j]
    return Z,ne,Q1,[Q1[i]&~(M[i] if centres else 0) for i in range(len(ne))],M
def separated(A,C): return all(not x&y and not any(A[v]&y for v in bits(x)) for x,y in combinations(C,2))
diamondfree=lambda A:not any(A[x]&A[u]&A[v] for u in range(len(A)) for v in range(u) if not A[u]>>v&1 for x in bits(A[u]&A[v]))
runs=ok=0; c1=c2=0; nonex=0
for t in range(24):
    A,Q=cliquegraph(rng.randint(14,16),7,rng.choice((0,3,4))); Ps=rounds(A,4); free=not two_P4(A)
    Z,ne,Q1,C,M=cores(A,Q,Ps,1); runs+=1; nonex+=len(ne)
    hit=all(findP4(A,((1<<len(A))-1)&~Z&~sum(1<<v for v in range(len(A)) if A[v]&x)) is None for x in Ps)
    ok+=free and all(bin(x).count('1')<=4 for x in Ps) and L3(A,Q,1) and hit and separated(A,C) and all(bin(m).count('1')<=1 for m in M) and all(bin(x).count('1')>4 for x in Q1) and diamondfree(A)
    c1+=not separated(A,cores(A,Q,Ps,1,drop=False)[3]); c2+=not separated(A,cores(A,Q,Ps,1,centres=False)[3])
report(f'Sections 3, 4 (a=2, d=1): (2P4,K4-e)-free, one P4 per round at most, (1) holds, cores disjoint and anticomplete, |M_Q| <= 1, in {ok} of {runs} graphs ({nonex} cliques)',ok==runs)
report(f'control: if the neighbours of Z are kept, cores touch in some graphs ({c1} of {runs})',c1>0)
report(f'control: if the common vertices are kept, cores meet in some graphs ({c2} of {runs})',c2>0)
# ---------- 4b. the known cases, from the list in arXiv:2612.18147
def sub(ps):
    v=[]; p=0
    for q in ps: v+=range(p,p+q); p+=q+1
    out=set()
    for m in range(1,1<<len(v)):
        S=[v[i] for i in bits(m)]; r=[]
        for x in S:
            if r and x==last+1: r[-1]+=1
            else: r.append(1)
            last=x
        out.add(tuple(sorted(r,reverse=True)))
    return out
known=sub([5])|sub([3,2])|sub([1,5])
def parts(n,m):
    if n==0: yield (); return
    for k in range(min(n,m),0,-1):
        for r in parts(n-k,k): yield (k,)+r
new={n:[p for p in parts(n,4) if p not in known and not (p[0]<=2 and p.count(2)<=1)] for n in range(1,13)}
report('list of arXiv:2612.18147: contains all linear forests with components <= 4 and at most 5 vertices',not any(new[n] for n in range(1,6)))
report('the same list with 6 to 12 vertices: only aP1 and aP1+P2',all(len(new[n])==len(list(parts(n,4)))-2 for n in range(6,13)))
print('      outside this list with 6 vertices (component sizes):',new[6])
# ---------- 5. the colouring of Section 6
def instance(d,z,e,r,T,good,k):
    """Z; e X-cliques; `good` cliques with anticomplete cores; r independent sets; L3 holds; <=T vertices of a core have neighbours in a set I_j"""
    A=[]
    def new(m): b=len(A); A.extend([0]*m); return list(range(b,b+m))
    Zs=new(z); X=[]; Q=[]
    for i in range(e):
        q=new(k-1)+[rng.choice(X[0][1:])] if i and rng.random()<.6 else new(k)
        X.append(q); clique(A,q)
    I=[new(12) for _ in range(r)]; free=[i[:] for i in I]
    out=[]
    for i in range(good):
        D=[free[j].pop() for j in range(r) if rng.random()<.7 and len(free[j])>6]   # vertices of Q outside the core, in R
        core=new(k-len(D)); q=D+core; clique(A,q); Q.append(q); out.append((q,core))
    Qs=[mask(q) for q in X+Q]
    if any(bin(x&y).count('1')>d for x,y in combinations(Qs,2)) or not L3(A,Qs,d): return None
    co=[mask(c) for _,c in out]; where={v:i for i,(q,c) in enumerate(out) for v in c}
    cnt={}                                             # core vertices with a neighbour in I_j outside Q
    setof={v:j for j,i in enumerate(I) for v in i}; incl={v:i for i,(q,c) in enumerate(out) for v in q}
    n=len(A)
    for _ in range(60*n):
        u,v=rng.randrange(n),rng.randrange(n)
        if u==v or A[u]>>v&1: continue
        if u in where and v in where: continue         # cores are anticomplete
        if u in setof and v in setof and setof[u]==setof[v]: continue
        if any((not q>>u&1 and bin(A[u]&q).count('1')+(q>>v&1)>d) or (not q>>v&1 and bin(A[v]&q).count('1')+(q>>u&1)>d) for q in Qs): continue
        key=None
        for x,y in ((u,v),(v,u)):
            if x in where and y in setof:
                key=(where[x],setof[y]); s=cnt.setdefault(key,set())
                if x not in s and len(s)>=T: key='full'
                else: s.add(x)
        if key=='full': continue
        edge(A,u,v)
    return A,Zs,X,I,out
def hall(Y,allow):
    mate={}
    def aug(v,seen):
        for c in allow[v]:
            if c not in seen:
                seen.add(c)
                if c not in mate or aug(mate[c],seen): mate[c]=v; return True
        return False
    return {v:c for c,v in mate.items()} if all(aug(v,set()) for v in Y) else None
def colour(inst,k,B):
    A,Zs,X,I,out=inst; col={}
    S=list(Zs)+[v for v in sorted(set(sum(X,[]))) if sum(v in q for q in X)>1]
    for c,v in enumerate(S): col[v]=c
    def finish(q):
        Y=[v for v in q if v not in col]; used={col[v] for v in q if v in col}
        m=hall(Y,{v:[c for c in range(k) if c not in used and c not in {col[u] for u in bits(A[v]) if u in col}] for v in Y})
        if m is None: return False
        col.update(m); return True
    for q in X:
        if not finish(q): return 'X'
    for j,i in enumerate(I):
        for u in i:
            f={col[v] for v in bits(A[u]) if v in col}|set()
            c=[c for c in range(j*(B+1),(j+1)*(B+1)) if c not in f]
            if not c or c[0]>=k: return 'R'
            col[u]=c[0]
    for q,core in out:
        if not finish(q): return 'core'
    return 'proper' if len(col)==len(A) and all(col[u]!=col[v] for u in range(len(A)) for v in bits(A[u])) else 'improper'
res={}; big=0
for d,z,e,r,T in ((1,2,1,2,2),(1,2,2,2,2),(2,1,2,1,3),(1,3,2,3,2)):
    B=z+e*d; t0=r; k=max(z+e*(e-1)//2*d,t0+T+B+(2*e+1)*d+r*(B+1)); done=0
    while done<12:
        inst=instance(d,z,e,r,T,6,k)
        if inst is None: continue
        done+=1; big=max(big,len(inst[0])); x=colour(inst,k,B); res[x]=res.get(x,0)+1
report(f'Section 6: proper colouring with k = omega colours, k from the formula, in 48 of 48 graphs (up to {big} vertices)',res=={'proper':48})
# controls: one good clique, one independent set matched to it, all of one colour
k=6; A=[0]*(2*k); q=list(range(k)); clique(A,q)
for i in range(k): edge(A,i,k+i)
report('control: a clique that is bad for I_1 and is coloured last cannot be completed',colour((A,[],[],[list(range(k,2*k))],[(q,q)]),k,0)=='core')
A=[0]*(2*k); clique(A,q); clique(A,range(k,2*k))
for i in range(k): edge(A,k,i)
report('control: without Lemma 3 (a vertex complete to another clique) the colouring fails',colour((A,[],[],[],[(q,q),(list(range(k,2*k)),[])]),k,0)!='proper')
print('all checks passed' if not fails else f'{fails} checks FAILED'); sys.exit(bool(fails))
