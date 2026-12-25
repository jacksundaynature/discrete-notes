"""d=2: minimum over C_n and over all disjoint unions of cycles, n<=13, by exhaustive search on each cycle (the sum of the minima of the cycles is a lower bound for the union; the last entry says whether the union of the codes found is a code)."""
import sys
from codes import *
def cyc(n):return [1<<((v+1)%n)|1<<((v-1)%n) for v in range(n)]
def best(k,n):
    N=cyc(n);r=None
    for S in sorted(range(1,1<<n),key=pc) if n<=12 else (S for s in range(1,n+1) for S in combos(n,s)):
        if valid(k,N,S):return pc(S),S
    return None
def combos(n,s):
    import itertools
    for c in itertools.combinations(range(1,n),s-1):yield 1|sum(1<<i for i in c)
def parts(n,m=3):
    if n==0:yield ()
    for a in range(m,n+1):
        for r in parts(n-a,a):yield (a,)+r
for k in KINDS:
    B={n:best(k,n) for n in range(3,14)};out=[]
    for n in range(6,14):
        c=[]
        for p in parts(n):
            if len(p)<2 or any(B[a] is None for a in p):continue
            c.append((sum(B[a][0] for a in p),p))                 # a code of the union is a code on every cycle, so this is a lower bound
            N=[];S=0
            for a in p:S|=B[a][1]<<len(N);N=[*N,*[x<<len(N) for x in cyc(a)]]
            c[-1]+=(valid(k,N,S),)
        m=min(c) if c else None;b=B[n][0] if B[n] else None
        if m and (b is None or m[0]<b):out.append((n,'cycle',b,'union',m))
    if (k=='ID')!=bool(out) or not all(x[4][2] for x in out):sys.exit('unexpected')
    print(k,'C_n:',{n:B[n][0] if B[n] else None for n in B},'smaller by a union:',out)
