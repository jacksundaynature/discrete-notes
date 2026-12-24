"""all labelled cubic graphs with n<=8 vertices (vertex 0 joined to 1,2,3): least size of each kind of code, by exhaustive search"""
import itertools
def cubic(n):
    out=set();A=[set() for _ in range(n)]
    def rec():
        v=next((v for v in range(n) if len(A[v])<3),None)
        if v is None:out.add(tuple(frozenset(a) for a in A));return
        c=[w for w in range(v+1,n) if len(A[w])<3 and w not in A[v]]
        for T in itertools.combinations(c,3-len(A[v])):
            if v==0 and T!=(1,2,3):continue
            for w in T:A[v].add(w);A[w].add(v)
            rec()
            for w in T:A[v].discard(w);A[w].discard(v)
    rec();return out
def ok(M,S,k,n):
    lo=3 if k=='ERR' else 2;N=[m&S for m in M];pc=lambda x:bin(x).count('1')
    if any(pc(x)<lo for x in N):return False
    return all((max(pc(a&~b),pc(b&~a))>=2) if k=='DET' else pc(a^b)>=lo for a,b in itertools.combinations(N,2))
for n in (4,6,8):
    G=cubic(n);best={}
    for A in G:
        M=[sum(1<<w for w in A[v])|1<<v for v in range(n)]
        for k in ('RED','DET','ERR'):
            for s in range(1,best.get(k,n+1)):
                if any(ok(M,sum(1<<v for v in T),k,n) for T in itertools.combinations(range(n),s)):best[k]=s;break
    print('n',n,'labelled graphs',len(G),'least sizes',best)
    assert best=={4:{},6:{'RED':6},8:{'RED':6,'DET':7,'ERR':7}}[n]
# comparison with Jean-Seo, arXiv:2112.01685, Table 2 (least RED:IC over all connected cubic graphs with n vertices)
import sys;sys.path.insert(0,'programs')
from val import f
T={6:6,8:6,10:6,12:8,14:8,16:10,18:11,20:12}
print('n, Table 2, formula:',[(n,v,f('RED',3,n)) for n,v in T.items()],'differences at',[n for n,v in T.items() if v!=f('RED',3,n)])
assert [n for n,v in T.items() if v!=f('RED',3,n)]==[6]
