# Checks a 25-vertex counterexample to Conjecture 2.8 of arXiv:2401.02765v2. Standard library only.
# Vertices (b,x), b in 0..4, x mod 5, numbered 5b+x. Orbit (i,j,s): (i,x) ~ (j,x+s) for all x.
import sys
from itertools import combinations
GRAPHS = {
 "A": "2,4,4 2,3,2 1,3,4 1,3,1 2,4,0 1,4,4 2,3,3 0,0,1 0,4,3 0,3,2 1,1,1 0,3,4 1,4,1 2,2,2 0,4,1",
 "B": "2,3,2 0,1,3 1,2,0 3,4,4 0,1,0 0,3,4 2,4,2 2,3,1 3,4,3 1,1,1 1,2,3 0,4,4 0,4,1 2,3,0 0,4,0",
 "C": "1,2,4 0,4,4 1,1,2 1,4,4 3,4,2 0,2,0 3,3,1 1,2,3 0,0,2 1,4,3 3,4,0 2,3,4 0,4,3 2,3,2 0,2,1"}
def build(txt):
    E=set()
    for w in txt.split():
        i,j,s=map(int,w.split(','))
        for x in range(5): E.add(frozenset((5*i+x,5*j+(x+s)%5)))
    assert all(len(e)==2 for e in E); return E
def dists(adj,n):
    ecc=[]
    for r in range(n):
        d={r:0}; q=[r]
        for u in q:
            for w in adj[u]:
                if w not in d: d[w]=d[u]+1; q.append(w)
        ecc.append(max(d.values()) if len(d)==n else None)
    return ecc
def domsets(adj,n,k):
    full=(1<<n)-1; N=[1<<v|sum(1<<w for w in adj[v]) for v in range(n)]; c=0; ex=None
    for S in combinations(range(n),k):
        m=0
        for v in S: m|=N[v]
        if m==full: c+=1; ex=ex or S
    return c,ex
def report(name,E,n):
    adj=[{w for w in range(n) if frozenset((v,w)) in E and v!=w} for v in range(n)]
    co=[set(range(n))-{v}-adj[v] for v in range(n)]
    e,ce=dists(adj,n),dists(co,n)
    print(name,"n",n,"edges",len(E),"degrees",sorted({len(a) for a in adj}),"eccentricities G",sorted(set(e),key=str),"complement",sorted(set(ce),key=str))
    for k in range(1,n):
        c,ex=domsets(adj,n,k); print("  dominating",k,"-sets of G:",c,ex if c else "")
        if c: break
    g=k
    for k in range(1,n):
        c,ex=domsets(co,n,k)
        if c: print("  gamma(complement) =",k,ex); break
    return g
for name,t in GRAPHS.items():
    g=report(name,build(t),25); print("  gamma(G) =",g,"> 5 = ceil(sqrt(25)):",g>5)
# controls: known values
pet={frozenset(p) for i in range(5) for p in((i,(i+1)%5),(i,i+5),(i+5,(i+2)%5+5))}
assert report("Petersen (gamma 3)",pet,10)==3
assert report("C5 (gamma 2)",{frozenset((i,(i+1)%5)) for i in range(5)},5)==2
E=build(GRAPHS["A"])|{frozenset((0,v)) for v in range(1,25)}
assert report("A plus a universal vertex (gamma 1)",E,25)==1
