"""Exhaustive membership (member.py): wheels are outside, one-vertex deletions inside."""
import itertools,time
from member import *
def threshold(n,adj):
    V=set(range(n))
    while V:
        v=next((v for v in V if all((v,u) not in adj for u in V) or all((v,u) in adj for u in V-{v})),None)
        if v is None: return False
        V.remove(v)
    return True
# control of the search: L^1 = threshold graphs (source, Theorem 4.2)
for n in (1,2,3,4,5):
    P=list(itertools.combinations(range(n),2)); bad=0; inside=0
    for m in range(1<<len(P)):
        g=graph(n,[p for i,p in enumerate(P) if m>>i&1])
        r=bool(member(*g,1,witness=True)); inside+=r
        bad+= r!=threshold(*g)
    print(f"L^1 n={n}: {inside} labelled members, disagreements with threshold graphs {bad}",flush=True)
def delete(g,v):
    n,a=g; f=lambda x:x-(x>v)
    return n-1,frozenset((f(x),f(y)) for x,y in a if v not in (x,y))
for s,k in ((5,2),(7,2),(5,3),(4,2),(6,2)):
    g=cone(cycle(s)); t=time.time()
    whole=bool(member(*g,k,witness=True))
    dels=[bool(member(*delete(g,v),2,witness=True)) for v in range(s+1)]
    print(f"W{s}: in L^{k}: {whole}; all {s+1} deletions in L^2: {all(dels)} ({time.time()-t:.0f}s)",flush=True)
