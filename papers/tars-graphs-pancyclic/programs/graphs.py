# Independent check on graphs, using the paper's definitions of dominating set and TARS adjacency.
# Graphs: powers of cycles and paths, and random connected proper circular-arc graphs.
import random
from arcs import cyc
def dominating(D,adj): return all(D&(adj[v]|1<<v) for v in range(len(adj)))
def tars(X,Y,adj):
    a,b=X&~Y,Y&~X
    if bin(a).count('1')+bin(b).count('1')==1: return True
    if bin(a).count('1')==1 and bin(b).count('1')==1: return bool(adj[a.bit_length()-1]&b)
    return False
def check(c,adj):
    full=(1<<len(adj))-1; ds=[full^F for F in c]
    return len(set(ds))==len(ds) and all(dominating(D,adj) for D in ds) and \
           all(tars(ds[i],ds[(i+1)%len(ds)],adj) for i in range(len(ds)))
def usable(adj):
    n=len(adj)
    def arc(S): return sum(1 for i in range(n) if S>>i&1 and not S>>((i-1)%n)&1)<=1
    return all(arc(adj[v]|1<<v) for v in range(n)) and all(adj[i]>>(i+1)&1 for i in range(n-1))
def members(adj):
    nb={adj[v]|1<<v for v in range(len(adj))}
    return frozenset(s for s in nb if not any(t!=s and t&s==t for t in nb))
def four(adj):
    n=len(adj)
    for x in range(n):
        for y in range(x+1,n):
            c=(0,1<<x,1<<x|1<<y,1<<y)
            if check(c,adj): return True
    return False
def run(adj):
    n=len(adj); assert usable(adj)
    nd=sum(dominating(D,adj) for D in range(1<<n)); M=members(adj); nc=0
    for k in [3]+list(range(5,nd+1)):
        c=cyc(n,M,k); assert len(c)==k and check(c,adj),(adj,k); nc+=1
    if n>=3: assert four(adj),adj; nc+=1
    return nc
def circular_arc(n,rng):
    "proper (equal length) arcs on a circle, numbered so that a gap, if any, is between the last and the first"
    while True:
        st=sorted(rng.random() for _ in range(n)); L=rng.uniform(0.05,0.45)
        g=[sum(1<<j for j in range(n) if j!=i and ((st[j]-st[i])%1<=L or (st[i]-st[j])%1<=L)) for i in range(n)]
        for r in range(n):
            h=[sum(1<<((j-r)%n) for j in range(n) if g[(i+r)%n]>>j&1) for i in range(n)]
            if usable(h): return h
total=0
for k in (1,2,3):
    for n in range(max(3,2*k+1),12):
        total+=run([sum({1<<((i+d)%n) for d in range(-k,k+1) if d}) for i in range(n)])
    print('C_n^%d, n<=11: all lengths checked'%k,flush=True)
rng=random.Random(5)
for t in range(400):
    total+=run(circular_arc(rng.randint(3,9),rng))
print('random connected proper circular-arc graphs: 400, cycles checked in all:',total)
# control: a cycle with two entries exchanged must be rejected
adj=[1<<((i-1)%7)|1<<((i+1)%7) for i in range(7)]
c=list(cyc(7,members(adj),20)); c[3],c[11]=c[11],c[3]
print('control rejected:',not check(c,adj))
assert not check(c,adj),'the broken cycle was accepted'
