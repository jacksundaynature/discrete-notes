"""Independent check of scan.py: generic graph, every admissible order from every start (leaves too), sorted rates."""
import sys
from fractions import Fraction as F
from math import factorial
from scan import graphs,solve
def adj(a,b,p,q):
    m=a+b;n=m+sum(p)+sum(q);g=[set() for _ in range(n)]
    def e(u,v): g[u].add(v);g[v].add(u)
    for i in range(a):
        for j in range(b): e(i,a+j)
    k=m
    for i,l in enumerate(p+q):
        for _ in range(l): e(i,k);k+=1
    return g
def brute(g):
    n=len(g);N=n-1;best=[None]*(N+1);cnt=0
    def rec(S,rs):
        nonlocal cnt
        if len(S)==n:
            cnt+=1;pr=F(1)
            for j,r in enumerate(sorted(rs),1):
                pr*=r
                if best[j] is None or pr<best[j]: best[j]=pr
            return
        A=sum((F(len(g[v]-S),len(g[v])) for v in S),F(0))
        for w in set().union(*(g[v] for v in S))-S: rec(S|{w},rs+[A])
    for v in range(n): rec(frozenset([v]),[])
    return [None]+[best[j]*N**j/factorial(j) for j in range(1,N+1)],cnt
for n in (5,6,7):
    c=o=bad=0
    for t in graphs(n):
        M,k=brute(adj(*t));c+=1;o+=k;bad+=(M!=solve(*t)[1])
    print(f"n={n} graphs={c} orders={o} mismatches with scan.py={bad}",flush=True)
print("star K_{1,6}: margins",[str(x) for x in solve(1,6,(0,),(0,)*6)[1][1:]])
