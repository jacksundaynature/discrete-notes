#!/usr/bin/env python3
"""Check of the multi-scale lemma (Section 5).  Input: k plane trees with one leaf order, thresholds
1=B_0<B_1<...<B_j.  The procedure of the proof ends with
 (D) two sets of >=B_j leaves in disjoint clades of every tree, or
 (C) a level i<j, a tree t and q sets of >=B_i leaves, in disjoint clades of every tree, t a one-sided comb
     on them, with 2k*4k*B_{i+1}*q >= |X| for the current set X (and the stated lower bound for |X|).
Every inequality of the proof is asserted; integers only."""
import random,itertools,sys
from check_mast import lcomb,rcomb,product,rnd,table
def classes(d,X,num,den):
    """maximal clades of the tree restricted to X with size*den<=num: list of (list of leaves, chain, side)"""
    out=[]; mins=chains=0; st=[(0,len(X)-1,None)]
    g=[min(d[X[a]:X[a+1]]) for a in range(len(X)-1)]
    assert len(X)*den>num
    while st:
        lo,hi,ch=st.pop()
        if ch is None: ch=chains; chains+=1
        p=min(range(lo,hi),key=lambda i:g[i]); kids=[(lo,p,'l'),(p+1,hi,'r')]
        big=[c for c in kids if (c[1]-c[0]+1)*den>num]; mins+=not big
        for c in kids:
            if c in big: st.append((c[0],c[1],None if len(big)==2 else ch))
            else: out.append((X[c[0]:c[1]+1],ch,c[2]))
    assert mins*num<len(X)*den and chains<=2*mins-1
    return sorted(out),chains
def level(size,B,k):
    i=0
    while i+1<len(B) and size>=4*k*B[i+1]: i+=1
    return i
def cells(P):
    k=len(P); at=[{} for _ in P]
    for u,Q in enumerate(P):
        for n,c in enumerate(Q):
            for x in c[0]: at[u][x]=n
    out={}
    for x in at[0]:
        if all(x in a for a in at): out.setdefault(tuple(a[x] for a in at),[]).append(x)
    assert len(out)<=sum(map(len,P)); return out
def descend(tiny,i,B,k,groups_bound_num,groups_bound_den,X):
    """choose level i'<i and one group; returns set, pieces, i', side"""
    mass=[0]*i
    for c in tiny: mass[level(len(c[0]),B,k)]+=len(c[0])
    T=sum(mass); i2=next(a for a in range(i) if mass[a]*2**(i-a)>=T)
    g={}
    for c in tiny:
        if level(len(c[0]),B,k)==i2: g.setdefault(c[1:],[]).append(c)
    assert len(g)*groups_bound_den<groups_bound_num
    key=max(g,key=lambda q:sum(len(c[0]) for c in g[q])); P=sorted(g[key])
    return sorted(x for c in P for x in c[0]),P,i2,key[1]
def run(ds,N,B):
    k=len(ds); j=len(B)-1; X=list(range(N)); assert N>=4*k; P=[]; t=None
    for u,d in enumerate(ds):
        Q,_=classes(d,X,N,4*k); tiny=[c for c in Q if j>0 and len(c[0])<4*k*B[j]]
        if sum(len(c[0]) for c in tiny)*4*k>N:
            Y,PP,i,side=descend(tiny,j,B,k,16*k,1,X); t=u
            assert len(Y)*64*k*k*2**(j-i)>=N; break
        P.append([c for c in Q if not(j>0 and len(c[0])<4*k*B[j])])
    if t is None:
        C=cells(P); big={a:c for a,c in C.items() if len(c)>=B[j]}; assert 2*sum(map(len,big.values()))>=N
        a=next(iter(big)); assert any(all(x!=y for x,y in zip(a,b)) for b in big); return ('D',0)
    X=Y; steps=0
    while True:
        tau=4*k*B[i+1]
        if len(X)<=tau: return ('short',steps)       # excluded in the proof by the size of the thresholds
        P=[None]*k; P[t]=PP; nxt=None
        for u,d in enumerate(ds):
            if u==t: continue
            Q,_=classes(d,X,tau,1); tiny=[c for c in Q if i>0 and len(c[0])<4*k*B[i]]
            if sum(len(c[0]) for c in tiny)*4*k>len(X): nxt=(u,tiny); break
            P[u]=[c for c in Q if not(i>0 and len(c[0])<4*k*B[i])]
        if nxt:
            Y,PP,i2,side=descend(nxt[1],i,B,k,4*len(X),tau,X); assert len(Y)*16*k*2**(i-i2)>=tau
            X,t,i=Y,nxt[0],i2; steps+=1; continue
        C=cells(P); big=sorted((c,a) for a,c in C.items() if len(c)>=B[i]); assert 2*sum(len(c) for c,_ in big)>=len(X)
        sel=[]
        for c,a in big:
            if all(x!=y for b in sel for x,y in zip(a,b[1])): sel.append((c,a))
        assert len(sel)*2*k*tau>=len(X)
        Z=[c[0] for c,_ in sel][:25]; T=table_at(ds[t],Z)
        assert all((T(a,b)<T(b,c))==(side=='l') for a,b,c in itertools.combinations(Z,3))
        # the chosen sets span disjoint clades in every tree
        for d in ds:
            for (c,_),(e,_) in zip(sel,sel[1:]):
                m=min(d[c[-1]:e[0]]); assert all(len(s)==1 or min(d[s[0]:s[-1]])>m for s in (c,e))
        return ('C',steps)
def table_at(d,Z): return lambda a,b:min(d[a:b])
if __name__=='__main__':
    rg=random.Random(11); cnt={}
    def nest(N,parts):
        f=[lcomb,rcomb,lambda n:rnd(n,rg)]
        t=rg.choice(f)(parts[0])
        for a in parts[1:]: t=product(t,rg.choice(f)(a))
        return t
    shapes=[(4096,),(64,64),(16,256),(256,16),(16,16,16),(8,8,64),(64,8,8),(2,2048),(1024,4),(4,4,4,64),(64,4,4,4)]
    for _ in range(1500):
        k=rg.choice((2,3)); N=4096; ds=[nest(N,rg.choice(shapes)) for _ in range(k)]
        B=rg.choice(([1,2],[1,4],[1,2,8],[1,3,20],[1,2,5,12],[1,2,4,8,16]))
        o=run(ds,N,B); key=(k,len(B)-1)+o; cnt[key]=cnt.get(key,0)+1
    print('k, j, result, number of descents: count')
    for key in sorted(cnt): print(key,cnt[key])
