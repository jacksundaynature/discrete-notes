# Rational arithmetic, all connected graphs up to isomorphism with n<=N0 vertices (independent of the C++ programs).
# u = number of unoccupied vertices, N = n-1.
# (a) mean remaining time from S <= N H_u, for all occupied sets S   (b) the same for the worst order: statement (I)
# (c) statement (II), for a single starting vertex   (d) n<=6: some edge can be deleted without lowering the worst order
# (e) cases of equality
# Usage: python3 exact_graphs.py 7          control (all degrees increased by one): python3 exact_graphs.py 5 broken
import sys
from fractions import Fraction as F
from itertools import combinations, permutations
N0=int(sys.argv[1]); broken=len(sys.argv)>2   # control: slowed process, violations are expected
H=lambda k: sum((F(1,i) for i in range(1,k+1)),F(0))
def classes(n):
    prev=[[0]]
    for k in range(2,n+1):
        seen={}
        for a in prev:
            for nb in range(1,1<<(k-1)):   # a connected graph stays connected after removing a suitable vertex
                b=[a[i]|((nb>>i&1)<<(k-1)) for i in range(k-1)]+[nb]
                deg=[bin(x).count('1') for x in b]
                key0=[(deg[i],tuple(sorted(deg[j] for j in range(k) if b[i]>>j&1))) for i in range(k)]
                cl={}
                for i in range(k): cl.setdefault(key0[i],[]).append(i)
                ks=sorted(cl); best=None
                def rec(t,order):
                    nonlocal best
                    if t==len(ks):
                        c=tuple((b[order[i]]>>order[j])&1 for i in range(k) for j in range(i))
                        if best is None or c<best: best=c
                        return
                    for p in permutations(cl[ks[t]]): rec(t+1,order+list(p))
                rec(0,[]); seen.setdefault((tuple(ks),best),b)
        prev=list(seen.values())
    return prev
def run(b,n,prod=True):
    d=[bin(x).count('1')+(1 if broken else 0) for x in b]; full=(1<<n)-1
    E=[F(0)]*(full+1); X=[F(0)]*(full+1); P=[None]*(full+1); P[full]={0:F(1)}
    for S in range(full-1,0,-1):
        a=[sum((F(1,d[x]) for x in range(n) if S>>x&1 and b[x]>>w&1),F(0)) if not S>>w&1 else F(0) for w in range(n)]
        A=sum(a); T=[w for w in range(n) if a[w]]
        E[S]=(1+sum(a[w]*E[S|1<<w] for w in T))/A; X[S]=1/A+max(X[S|1<<w] for w in T)
        if prod:
            q={}
            for w in T:
                for j,v in P[S|1<<w].items():
                    if j not in q or v<q[j]: q[j]=v
                    if j+1 not in q or v*A<q[j+1]: q[j+1]=v*A
            P[S]=q
    return E,X,P
def conn(b,n):
    s,o=1,0
    while s!=o:
        o=s
        for i in range(n):
            if s>>i&1: s|=b[i]
    return s==(1<<n)-1
for n in range(3,N0+1):
    C=classes(n); f=[F(1)]
    for j in range(1,n): f.append(f[-1]*F(j,n-1))
    va=vb=vc=vd=0; eqE=eqX=eqns=0
    for b in C:
        E,X,P=run(b,n); isstar=sum(bin(x).count('1') for x in b)==2*(n-1) and max(bin(x).count('1') for x in b)==n-1
        for S in range(1,(1<<n)-1):
            B=(n-1)*H(n-bin(S).count('1')); va+=E[S]>B; vb+=X[S]>B
        for r in range(n):
            B=(n-1)*H(n-1); eqE+=E[1<<r]==B; eqX+=X[1<<r]==B
            if not isstar and X[1<<r]>=B: eqns+=1
            vc+=sum(P[1<<r][j]<f[j] for j in range(1,n))
        if not broken and n<=6 and sum(bin(x).count('1') for x in b)>2*(n-1):
            best=[F(0)]*n
            for i,j in combinations(range(n),2):
                if b[i]>>j&1:
                    c=list(b); c[i]^=1<<j; c[j]^=1<<i
                    if conn(c,n):
                        Y=run(c,n,False)[1]; best=[max(best[r],Y[1<<r]) for r in range(n)]
            vd+=any(best[r]<X[1<<r] for r in range(n))
    print(f'n={n} classes={len(C)} E(S)viol={va} order(S)viol={vb} product viol={vc} edge-del fail={vd if n<=6 and not broken else "-"} eqE={eqE} eqOrder={eqX} order>=bound nonstar={eqns}',flush=True)
