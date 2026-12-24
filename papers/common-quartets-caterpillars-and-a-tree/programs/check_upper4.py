#!/usr/bin/env python3
"""Each step of the proof of P_k(4) <= 5*2^(k-2)+1, on random trees and orders (q=2^(k-2), s=k-1 orders).
H: halving.  |A|,|X| >= 2^j+1, j orders -> pairs separated in all j orders.   E: an edge with both sides >= 2q+1 leaves gives a common quartet.
S: if every edge has a side with <= 2q leaves, some vertex has three parts of size <= 2q (n>4q).
C: n>=5q+1 and parts <=2q -> the cut in the first order leaves q+1 of one colour and q+1 of the others, and halving gives a common quartet.
Controls: H with 2^j leaves on each side, C with n=5q."""
import random,itertools
rng=random.Random(11)
def halve(A,X,orders):
    A,X=set(A),set(X)
    for o in orders:
        a=sorted(A,key=o.__getitem__); x=sorted(X,key=o.__getitem__)
        ha=(len(a)+1)//2; hx=(len(x)+1)//2
        if o[a[ha-1]]<o[x[hx-1]]: A,X=a[:ha],x[hx-1:]
        else: A,X=a[ha-1:],x[:hx]
        assert max(o[z] for z in A)<min(o[z] for z in X) or max(o[z] for z in X)<min(o[z] for z in A)
    return A,X
def sep(P,R,o): return max(o[z] for z in P)<min(o[z] for z in R) or max(o[z] for z in R)<min(o[z] for z in P)
def anysep(A,X,orders): return any(all(sep(P,R,o) for o in orders) for P in itertools.combinations(A,2) for R in itertools.combinations(X,2))
def random_tree(n,rng,shape):
    """nested pairs; join two random blocks, or (with probability shape) a random block and a single leaf"""
    p=list(range(n)); rng.shuffle(p); b=p[:]
    while len(b)>1:
        rng.shuffle(b)
        if rng.random()<shape: b.sort(key=lambda t:not isinstance(t,int)); b[1:]=rng.sample(b[1:],len(b)-1)
        x,y=b.pop(0),b.pop(0); b.append((x,y))
    return b[0]
def orders(n,s):
    L=[]
    for _ in range(s): p=list(range(n)); rng.shuffle(p); L.append(p)
    return L
def leaves(t): return [t] if isinstance(t,int) else leaves(t[0])+leaves(t[1])
def subs(t): return [t] if isinstance(t,int) else [t]+subs(t[0])+subs(t[1])
c={'H':0,'E':0,'S':0,'C':0,'cutmax':0}
for j in range(1,6):
    for _ in range(400):
        h=2**j+1; na=h+rng.randrange(3); nx=h+rng.randrange(3); O=orders(na+nx,j)
        A,X=halve(range(na),range(na,na+nx),O); assert len(A)>=2 and len(X)>=2 and all(sep(A,X,o) for o in O); c['H']+=1
def coloured(parts,O,q):
    """parts: three disjoint sets; returns the pair (A',X') after the cut in O[0], or None"""
    col={x:i for i,p in enumerate(parts) for x in p}; o=O[0]; cnt=[0]*3; seq=sorted(col,key=o.__getitem__)
    for t,x in enumerate(seq):
        cnt[col[x]]+=1
        if cnt[col[x]]==q+1:
            i=col[x]; assert t+1<=3*q+1
            A=[y for y in seq[:t+1] if col[y]==i]; X=[y for y in seq[t+1:] if col[y]!=i]
            return (A,X) if len(X)>=q+1 else None
for k in (2,3,4,5):
    q=2**(k-2); s=k-1
    for _ in range(1500):
        n=5*q+1+rng.randrange(3); t=random_tree(n,rng,rng.random()); O=orders(n,s); done=False
        alll=set(range(n)); st=[set(leaves(u)) for u in subs(t)]
        for A in st:
            if 2*q+1<=len(A)<=n-2*q-1:
                P,R=halve(A,alll-A,O); assert len(P)>=2 and len(R)>=2 and all(sep(P,R,o) for o in O); c['E']+=1; done=True; break
        if done: continue
        cand=[]
        for u in subs(t):
            if not isinstance(u,int) and u is not t:
                p=[set(leaves(u[0])),set(leaves(u[1]))]; p.append(alll-p[0]-p[1])
                if max(map(len,p))<=2*q: cand.append(p)
        assert len(cand)>=1; c['S']+=1
        r=coloured(cand[0],O,q); assert r is not None and len(r[1])>=q+1
        P,R=halve(r[0],r[1],O[1:]); assert len(P)>=2 and len(R)>=2 and all(sep(P,R,o) for o in O); c['C']+=1
print('steps checked',c)
def worst(j,h):
    """can h and h leaves avoid every separated pair in j orders? random search"""
    for t in range(20000):
        O=orders(2*h,j)
        if not anysep(range(h),range(h,2*h),O): return t+1
for j,h in((1,2),(2,4),(2,5),(1,3)): print('H with',j,'orders and',h,'+',h,'leaves (2^j+1 =',2**j+1,'): avoiding instance found after',worst(j,h),'trials')
f=0
for _ in range(20000):
    q=2; p=[range(0,4),range(4,7),range(7,10)]; f+=coloured(p,orders(10,1),q) is None
print('CONTROL n=5q=10, parts 4,3,3: the cut fails in',f,'of 20000 random orders')
