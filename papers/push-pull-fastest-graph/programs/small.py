"""Smallest a(G,v) over all connected graphs with 3 to NMAX (default 8) vertices and all starts, exact (fractions).
usage: small.py data/connected_3_8.g6 [NMAX]     Exit status 3 if the closed form for complete graphs and stars fails."""
import sys
from fractions import Fraction as F
from math import lcm
def g6(l):
    b=[ord(c)-63 for c in l.strip()];n=b[0];bits=[x>>i&1 for x in b[1:] for i in range(5,-1,-1)];E=[];k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]:E.append((i,j))
            k+=1
    return n,E
def times(n,E):                                  # a(G,v) for all v, exact
    d=[0]*n
    for i,j in E:d[i]+=1;d[j]+=1
    L=lcm(*d);N=[[] for _ in range(n)]
    for i,j in E:w=L//d[i]+L//d[j];N[i].append((j,w));N[j].append((i,w))
    full=(1<<n)-1;h=[F(0)]*(1<<n)
    for s in range(full-1,0,-1):
        A=0;x=F(L)
        for v in range(n):
            if not s>>v&1:
                r=sum(w for u,w in N[v] if s>>u&1)
                if r:A+=r;x+=r*h[s|1<<v]
        if A:h[s]=x/A
    return d,[h[1<<v] for v in range(n)]
if __name__=='__main__':
    M=int(sys.argv[2]) if len(sys.argv)>2 else 8;best={};cnt={};ok=True
    for l in open(sys.argv[1]):
        n,E=g6(l)
        if n>M:continue
        d,a=times(n,E);cnt[n]=cnt.get(n,0)+1;K=F(n-1,n)*sum(F(1,i) for i in range(1,n))
        if len(E)==n*(n-1)//2:ok&=all(x==K for x in a)
        if len(E)==n-1 and max(d)==n-1:ok&=a[d.index(n-1)]==K
        for v in range(n):best.setdefault(n,[]).append((a[v],E,d,v))
    for n in sorted(best):
        b=sorted(best[n],key=lambda x:x[0]);K=F(n-1,n)*sum(F(1,i) for i in range(1,n));m=b[0][0]
        print('n',n,'graphs',cnt[n],' K_n and star from the centre',K,'= %.6f'%K,' minimum',m,'= %.6f'%m,' next value %.6f'%next((x[0] for x in b if x[0]>m),m));S={}
        for x in b:
            if x[0]==m:S.setdefault(str(x[1]),[x[2],[]])[1].append(x[3])
        for e,(d,vs) in list(S.items())[:4]:print('    graphs with the minimum:',len(S),' edges',e,'degrees',d,'starts',vs)
    print('closed form for K_n and stars',ok);sys.exit(0 if ok else 3)
