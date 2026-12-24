#!/usr/bin/env python3
"""Two caterpillars = a permutation p (positions -> values).  Integers only.
cfg(p): largest common subtree (number of leaves, reported as at least 3).
Part 1: n=6 (t=3), all permutations; n=t^2-3, random permutations with RSK shape inside the t x t square.
Part 2: the grid without corners, n=t^2-4, for the lower bound.  Controls included."""
import random,itertools,sys
def inc(p):
    """largest increasing configuration: chain whose first two and last two points are free in order"""
    n=len(p); best=0; W=[0]*n; sw=[sum(p[j]<p[i] for j in range(i)) for i in range(n)]; ne=[sum(p[j]>p[i] for j in range(i+1,n)) for i in range(n)]
    for i in range(n):
        W[i]=1+min(sw[i],2)
        for j in range(i):
            if p[j]<p[i] and W[j]+1>W[i]: W[i]=W[j]+1
        best=max(best,W[i]+min(ne[i],2))
    if best<4:                                           # two pairs, no point between them
        for i in range(1,n-2):
            for a in itertools.combinations(range(i+1),2):
                for b in itertools.combinations(range(i+1,n),2):
                    if max(p[x] for x in a)<min(p[x] for x in b): return 4
    return best
def cfg(p): return max(3,inc(p),inc([-x for x in p]))
def brute(p):
    n=len(p)
    def quart(Q):
        s=sorted(Q,key=lambda a:p[a]); return frozenset(s[:2]) in (frozenset(Q[:2]),frozenset(Q[2:]))
    for r in range(n,3,-1):
        if any(all(quart(Q) for Q in itertools.combinations(S,4)) for S in itertools.combinations(range(n),r)): return r
    return 3
def syt(shape,rg):
    s=list(shape); n=sum(s); T=[[0]*c for c in s]
    for v in range(n,0,-1):                              # hook walk
        cells=[(r,c) for r in range(len(s)) for c in range(s[r])]; r,c=rg.choice(cells)
        while True:
            h=[(r,x) for x in range(c+1,s[r])]+[(x,c) for x in range(r+1,len(s)) if s[x]>c]
            if not h: break
            r,c=rg.choice(h)
        T[r][c]=v; s[r]-=1
    return T
def rsk_inverse(P,Q):
    P=[r[:] for r in P]; n=sum(map(len,P)); pos={v:r for r,row in enumerate(Q) for v in row}; p=[0]*n
    for v in range(n,0,-1):
        r=pos[v]; x=P[r].pop()
        for q in range(r-1,-1,-1):
            c=max(i for i,y in enumerate(P[q]) if y<x); P[q][c],x=x,P[q][c]
        p[v-1]=x
    return p
def shapes(t,miss):
    def rec(r,top,left):
        if r==t:
            if left==0: yield ()
            return
        for c in range(top,-1,-1):
            if t-c<=left:
                for s in rec(r+1,c,left-(t-c)): yield (c,)+s
    return list(rec(0,t,miss))
def grid(t,rule):
    G=[(a,b) for a in range(1,t+1) for b in range(1,t+1) if not(a in(1,t) and b in(1,t))]
    def key(line,small):                                  # order of the points on one (anti)diagonal
        o=sorted(line)                                    # by a; default: ties are increasing pairs
        if rule:
            for lo in (1,t-1):
                for i in range(len(o)-1):
                    if o[i][0]==lo and o[i+1][0]==lo+1: o[i],o[i+1]=o[i+1],o[i]; break
        return o
    X={};Y={}
    for s in sorted({a+b for a,b in G}):
        for g in key([g for g in G if sum(g)==s],0): X[g]=len(X)
    for s in sorted({a-b for a,b in G}):
        for g in key([g for g in G if g[0]-g[1]==s],1): Y[g]=len(Y)
    return [Y[g] for g in sorted(G,key=X.get)]
if __name__=='__main__':
    rg=random.Random(5)
    for _ in range(300):
        n=rg.randrange(4,9); p=list(range(n)); rg.shuffle(p); assert cfg(p)==brute(p)
    print('cfg agrees with the quartet definition: 300 random permutations, n<=8')
    A={n:min(cfg(p) for p in itertools.permutations(range(n))) for n in (5,6)}; print('smallest cfg over all permutations, n=5,6:',A)
    for t in (4,5,6,7):
        c={}
        for s in shapes(t,3):
            for _ in range({4:1500,5:400,6:120,7:40}[t]):
                p=rsk_inverse(syt([x for x in s if x],rg),syt([x for x in s if x],rg)); v=cfg(p); c[v-t]=c.get(v-t,0)+1
        print('t',t,'n',t*t-3,'shapes',len(shapes(t,3)),'cfg-t: count',dict(sorted(c.items())))
    for t in range(3,15):
        print('grid t',t,'n',t*t-4,'cfg with the swaps',cfg(grid(t,1)),'without',cfg(grid(t,0)))
