#!/usr/bin/env python3
"""Checks for the splitting lemma of Section 3 and for the way it is used.  Integers only.
Part 1: with the constants of the proof (|X| >= 256 k^3 q M) every inequality is asserted; the output of case
        (C) or (D) is tested directly from the trees.
Part 2: the whole argument for m=5: trees become combs one after another until three separated cells are found;
        the five leaves obtained are tested, quartet by quartet, in all trees and in the caterpillar.
Control: if case (C) is forbidden, two opposite combs have no cell with two leaves."""
import itertools,random,sys
def lcomb(n): return list(range(n-1))
def rcomb(n): return list(range(n-2,-1,-1))
def rnd(n,rg): d=list(range(n-1)); rg.shuffle(d); return d
def product(P,Q):
    out=[]; big=max(P,default=0)+1
    for i in range(len(P)+1):
        out+=[big+x for x in Q]
        if i<len(P): out.append(P[i])
    return out
def gaps(d,X):
    return [min(d[a:b]) for a,b in zip(X,X[1:])]
def groups(d,X,num,den):
    """maximal clades with size*den<=num of the tree on X, as (lo,hi,chain,side)"""
    g=gaps(d,X); n=len(X); assert n*den>num
    L=[-1]*(n-1); R=[-1]*(n-1); st=[]                       # Cartesian tree of the gaps, root = minimum
    for i in range(n-1):
        last=-1
        while st and g[st[-1]]>g[i]: last=st.pop()
        L[i]=last
        if st: R[st[-1]]=i
        st.append(i)
    out=[]; ch=0; mins=0; todo=[(st[0],0,n-1,None)]
    while todo:
        p,lo,hi,c=todo.pop()
        if c is None: c=ch; ch+=1
        kids=[(L[p],lo,p,'L'),(R[p],p+1,hi,'R')]; big=[k for k in kids if (k[2]-k[1]+1)*den>num]; mins+=not big
        for k in kids:
            if k in big: todo.append((k[0],k[1],k[2],None if len(big)==2 else c))
            else: out.append((k[1],k[2],c,k[3]))
    assert mins*num<n*den and ch<=2*mins-1; out.sort()
    assert out[0][0]==0 and out[-1][1]==n-1 and all(a[1]+1==b[0] for a,b in zip(out,out[1:])); return out
def lemma(ds,X,k,q,M,strict=True,allow_comb=True):
    n=len(X); tiny=8*k; keep=[]; best=None
    if strict: assert n>=256*k**3*q*M
    for t,d in enumerate(ds):
        P=groups(d,X,n,2*k*q); T=[c for c in P if c[1]-c[0]+1<tiny]
        if sum(c[1]-c[0]+1 for c in T)*4*k>n and allow_comb:
            h={}
            for c in T: h.setdefault(c[2:],[]).append(c)
            assert len(h)<8*k*q
            key=max(h,key=lambda a:sum(c[1]-c[0]+1 for c in h[a])); Z=[X[c[0]] for c in h[key]]
            assert len(Z)*256*k**3*q>n
            if strict: assert len(Z)>=M
            z=gaps(d,Z); assert z==sorted(z,reverse=key[1]=='R') and len(set(z))==len(z)
            return 'C',t,Z
        keep.append([c for c in P if c[1]-c[0]+1>=tiny] if allow_comb else P)
    owner=[]
    for K in keep:
        o=[-1]*n
        for i,c in enumerate(K):
            for x in range(c[0],c[1]+1): o[x]=i
        owner.append(o)
    cells={}
    for x in range(n):
        a=tuple(o[x] for o in owner)
        if -1 not in a: cells.setdefault(a,[]).append(X[x])
    big=[(c,a) for a,c in cells.items() if len(c)>=2]
    if not allow_comb: return 'cells',len(big),None
    assert 4*sum(map(len,cells.values()))>=3*n and len(cells)*8<=n and 2*sum(len(c) for c,_ in big)>=n
    sel=[]
    for c,a in sorted(big):
        if all(x!=y for _,b in sel for x,y in zip(a,b)): sel.append((c,a))
    assert len(sel)>=q
    for d in ds:                                           # disjoint clades, directly
        for (c,_),(e,_) in zip(sel,sel[1:]):
            m=min(d[c[-1]:e[0]]); assert min(d[c[0]:c[-1]])>m and min(d[e[0]:e[-1]])>m
    return 'D',None,[c for c,_ in sel]
def quartet_ok(d,a,b,c,e): x,y,z=min(d[a:b]),min(d[b:c]),min(d[c:e]); return not(y>x and y>z)
def five(ds,N,k):
    X=list(range(N)); U=list(range(len(ds))); combs=0
    while True:
        if not U: Z=X[:5]; break
        if len(X)<4*k*3: return None
        r=lemma([ds[t] for t in U],X,k,3,1,strict=False)
        if r[0]=='D': c=r[2]; Z=c[0][:2]+[c[1][0]]+c[2][:2]; break
        X=r[2]; U.pop(r[1]); combs+=1
    if len(Z)<5: return None
    assert all(quartet_ok(d,*Q) for d in ds for Q in itertools.combinations(Z,4)); return combs
if __name__=='__main__':
    rg=random.Random(9); f=lambda n:[lcomb,rcomb,lambda n:rnd(n,rg)][rg.randrange(3)](n)
    def tree(N):
        a=rg.choice((1,8,32,128,N//8,N//2)); return f(N) if a==1 else product(f(N//a),f(a))
    cnt={}
    for _ in range(150):
        k=2; q,M=rg.choice(((1,1),(2,1),(1,4),(2,2),(4,1),(3,1))); N=256*k**3*q*M; N+=-N%256; ds=[tree(N) for _ in range(k)]
        o=lemma(ds,list(range(len(ds[0])+1)),k,q,M)[0]; cnt[k,q,M,o]=cnt.get((k,q,M,o),0)+1
    print('PART 1 (k,q,M,case): count'); [print(a,cnt[a]) for a in sorted(cnt)]
    cnt={}
    for _ in range(200):
        k=rg.choice((2,3,4)); N=2**15; ds=[tree(N) for _ in range(k)]; o=five(ds,N,k); cnt[k,str(o)]=cnt.get((k,str(o)),0)+1
    print('PART 2 (k, number of trees that became combs; None: ran out of leaves, no claim): count'); [print(a,cnt[a]) for a in sorted(cnt)]
    r=lemma([lcomb(4096),rcomb(4096)],list(range(4096)),2,2,1,allow_comb=False)
    s=lemma([lcomb(4096),rcomb(4096)],list(range(4096)),2,2,1)[0]
    # each comb has one large class, at opposite ends, and single leaves otherwise; so all cells are single leaves
    print('CONTROL opposite combs: cells with two leaves without case (C):',r[1],'(needed: q=2 separated ones); with the lemma: case',s)
    assert r[1]==0 and s=='C'
