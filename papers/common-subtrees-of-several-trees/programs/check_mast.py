#!/usr/bin/env python3
"""k leaf-labelled binary trees that all have the same left-to-right leaf order.
A rooted plane binary tree on 0..N-1 is stored as a list d of N-1 'depths': the clades are found by
cutting an interval at its unique minimum of d.  For i<j<l: i|jl iff min d[i:j] < min d[j:l].
Part 1: chain bound for the nested construction V_r (every sigma-chain has at most m+1 leaves).
Part 2: exact largest common induced subtree of caterpillar + V_r, against (r+1)(m+1).
Part 3: the dichotomy lemma (good pair / transversal) on random and structured tuples.
Integers only. Controls are marked CONTROL and must fail."""
import itertools,random,sys
def norm(d):
    s=sorted(set(d)); r={v:i for i,v in enumerate(s)}; return [r[v] for v in d]
def lcomb(n): return list(range(n-1))            # 0|(1|(2|...))
def rcomb(n): return list(range(n-2,-1,-1))      # ((0,1),2)...
def balanced(m):
    d=[0]*(2**m-1)
    for i in range(1,2**m):
        v=(i&-i).bit_length()-1; d[i-1]=(m-1-v)*2**m+i   # ties broken by position
    return norm(d)
def product(P,Q):                                 # outer P, every leaf replaced by a copy of Q
    out=[]; big=(max(P) if P else 0)+1
    for i in range(len(P)+1):
        out+= [big+x for x in Q]
        if i<len(P): out.append(P[i])
    return norm(out)                              # equal values lie in different clades only
def power(T,h):
    R=T
    for _ in range(h-1): R=[product(a,b) for a,b in zip(T,R)]
    return R
def V(r,m):
    if r==0: return m,[]
    if r==1: return 2**m,[balanced(m)]
    n,inner=V(r-2,m); W=[lcomb(n),rcomb(n)]+inner
    return n**m,power(W,m)
def table(d):
    N=len(d)+1; M=[[None]*N for _ in range(N)]
    for i in range(N):
        c=None
        for j in range(i+1,N):
            c=d[j-1] if c is None or d[j-1]<c else c; M[i][j]=c
    return M
def chains(Ms,N,sig):
    """largest Z whose triples i<j<l are i|jl in trees with sig=0 and ij|l in trees with sig=1"""
    best=[[2]*N for _ in range(N)]; ans=min(N,2)
    for l in range(N):
        for j in range(l):
            b=2
            for i in range(j):
                if best[i][j]+1>b and all((M[i][j]<M[j][l])==(s==0) for M,s in zip(Ms,sig)): b=best[i][j]+1
            best[j][l]=b; ans=max(ans,b)
    return ans
def split(M,a,b,c,e):
    """quartet of a<b<c<e in the unrooted tree: 0 for ab|ce, 1 for ae|bc (ac|be is impossible)"""
    x,y,z=M[a][b],M[b][c],M[c][e]
    # deepest pair joins first; unrooted split is decided by which cherry exists
    if y>x and y>z: return 1
    return 0
def mast(Ms,N,cat):
    """exact: largest Z on which all trees (and the caterpillar 0,1,2,.. if cat) have equal quartets"""
    best=[0]
    def ok(Z,v):
        for q in itertools.combinations(Z,3):
            s=[split(M,*q,v) for M in Ms]
            if (cat and any(s)) or len(set(s))>1: return False
        return True
    def rec(Z,C):
        if len(Z)>best[0]: best[0]=len(Z)
        for idx,v in enumerate(C):
            if len(Z)+len(C)-idx<=best[0]: return
            Z2=Z+[v]; rec(Z2,[w for w in C[idx+1:] if ok2(Z,v,w)])
    def ok2(Z,v,w):
        for a,b in itertools.combinations(Z,2):
            s=[split(M,a,b,v,w) for M in Ms]
            if (cat and any(s)) or len(set(s))>1: return False
        return True
    rec([],list(range(N))); return best[0]
def lca(M,Y,x):                                   # is x outside the clade spanned by Y ?
    lo,hi=min(Y),max(Y)
    if lo<=x<=hi: return False
    inner=M[lo][hi]
    if inner is None: return True
    return (M[x][lo]<inner) if x<lo else (M[hi][x]<inner)
def pieces(M,N,J,left):
    """classes of J hanging off the path to leaf N-1 (left=True) or to leaf 0"""
    cls={}
    for j in J:
        key=(M[j][N-1] if j<N-1 else 'end') if left else (M[0][j] if j>0 else 'end')
        cls.setdefault(key,[]).append(j)
    return cls
def lemma(ds,N,M0):
    k=len(ds); Ms=[table(d) for d in ds]; cuts=sorted(d.index(min(d)) for d in ds)
    b=[-1]+cuts+[N-1]; J=max((list(range(b[i]+1,b[i+1]+1)) for i in range(k+1)),key=len)
    assert len(J)*(k+1)>=N
    A=[t for t in range(k) if ds[t].index(min(ds[t]))<J[0]]; B=[t for t in range(k) if t not in A]
    steps=0
    while A and B:
        if len(J)<=2*M0: return 'small',steps
        for t in A+B:
            big=[c for c in pieces(Ms[t],N,J,t in A).values() if 2*M0*len(c)>=len(J)]
            if big: J=big[0]; (A if t in A else B).remove(t); steps+=1; break
        else:
            a,bb=A[0],B[0]; Z=[J[0]]
            pa={j:c[-1] for c in pieces(Ms[a],N,J,True).values() for j in c}
            pb={j:c[-1] for c in pieces(Ms[bb],N,J,False).values() for j in c}
            while True:
                e=max(pa[Z[-1]],pb[Z[-1]]); n=[j for j in J if j>e]
                if not n: break
                Z.append(n[0])
            assert len(Z)>=M0 and steps<=k-2
            assert all(Ms[a][i][j]<Ms[a][j][l] and Ms[bb][i][j]>Ms[bb][j][l] for i,j,l in itertools.combinations(Z,3))
            return 'transversal',steps
    x=0 if not B else N-1
    assert steps<=k-1 and len(J)*(k+1)*(2*M0)**(k-1)>=N
    assert all(lca(M,J,x) for M in Ms)
    return 'good',steps
def rnd(N,rg):
    d=list(range(N-1)); rg.shuffle(d); return d
if __name__=='__main__':
    print('PART 1 chains: r m N | max pure, max mixed | bound m+1')
    for r,m in ((1,2),(1,3),(1,5),(2,2),(2,3),(2,4),(3,2),(4,2)):
        N,T=V(r,m); assert all(len(d)==N-1 for d in T); Ms=[table(d) for d in T]
        res={s:chains(Ms,N,s) for s in itertools.product((0,1),repeat=r)}
        pure=max(v for s,v in res.items() if len(set(s))==1); mix=max([v for s,v in res.items() if len(set(s))>1] or [0])
        print(r,m,N,'|',pure,mix,'|',m+1); assert max(pure,mix)<=m+1
    n=4; T=power([lcomb(n),lcomb(n)],3); Ms=[table(d) for d in T]
    c=max(chains(Ms,64,s) for s in itertools.product((0,1),repeat=2)); print('CONTROL two equal combs, N=64: chain',c,'exceeds',n+1,c>n+1); assert c>n+1
    sys.stdout.flush()
    print('PART 2 exact common subtree: r m N | with caterpillar, bound (r+1)(m+1) | without caterpillar')
    for r,m in ((1,2),(1,3),(1,4),(2,2),(2,3),(3,2)):
        N,T=V(r,m); Ms=[table(d) for d in T]; u=mast(Ms,N,True); w=mast(Ms,N,False) if r>=2 and N<=16 else '-'
        print(r,m,N,'|',u,(r+1)*(m+1),'|',w); assert u<=(r+1)*(m+1); sys.stdout.flush()
    print('PART 3 lemma'); rg=random.Random(1); cnt={}
    for _ in range(3000):
        k=rg.choice((2,3,4)); N=rg.choice((40,90,150)); M0=rg.choice((2,3)); ds=[]
        for t in range(k):
            z=rg.random()
            if z<.35: ds.append(rnd(N,rg))
            else:
                a=rg.choice((5,10)); q=[lcomb(a),rcomb(a),rnd(a,rg)][rg.randrange(3)]; p=[lcomb(N//a),rcomb(N//a),rnd(N//a,rg)][rg.randrange(3)]
                ds.append(product(p,q))
        o=lemma(ds,N,M0); cnt[(k,)+o]=cnt.get((k,)+o,0)+1
    for key in sorted(cnt): print(key,cnt[key])
