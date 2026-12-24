"""Construction in the proof, for given (kind,d,n): least s of the theorem, level counts, regular family (swaps), H, residual graph (Havel-Hakimi).  Works in G if 2d<=n-1, else in the complement."""
import itertools,random
from math import comb
def least(kind,D,n,dense):
    """least s with: minimal total of the sets <= D s  (dense: in the complement, the empty set is allowed); LD: with the parity condition if all sets are used"""
    s=1
    while True:
        r=setup(kind,D,n,dense,s)
        if r:return (s,)+r
        s+=1
        if s>n:return None
def mincounts(s,m,j):
    c={}
    for k in range(j,s+1):
        c[k]=min(m,comb(s,k));m-=c[k]
        if m==0:return c
    return None
def setup(kind,D,n,dense,s):
    m=n-s-(1 if dense else 0);j=2 if kind=='ID' else 1
    if m<0:return None
    c=mincounts(s,m,j)
    if c is None or (dense and kind=='LD' and c.get(s)):return None       # S itself is not allowed in the complement
    T=(D-1 if dense and kind=='ID' else D)*s
    lo=sum(k*v for k,v in c.items())
    if lo>T:return None
    if kind=='LD':
        top=s-1 if dense else s;cap=sum(k*v for k,v in mincounts(s,m,1).items())
        hi=0;q=m
        for k in range(top,0,-1):v=min(q,comb(s,k));hi+=k*v;q-=v
        e=0
        while T-2*e>hi:e+=1
        if T-2*e<lo or 2*e>s*(s-1):return None
    else:e=0
    return m,c,T,e
def raise_to(c,s,T,top):
    c=dict(c);t=sum(k*v for k,v in c.items())
    while t<T:
        for k in range(1,top):
            if c.get(k) and c.get(k+1,0)<comb(s,k+1):c[k]-=1;c[k+1]=c.get(k+1,0)+1;t+=1;break
        else:return None
    return {k:v for k,v in c.items() if v}
def EG(x):
    x=sorted(x,reverse=True)
    if sum(x)%2 or (x and x[-1]<0):return False
    l=0
    for k in range(1,len(x)+1):
        l+=x[k-1]
        if l>k*(k-1)+sum(min(v,k) for v in x[k:]):return False
        if x[k-1]<k:break
    return True
def family(s,c,rng):
    F=set()
    for k,v in c.items():
        if v>comb(s,k)//2:
            L=list(itertools.combinations(range(s),k));rng.shuffle(L);F|=set(map(frozenset,L[:v]))
        else:
            h=set()
            while len(h)<v:h.add(frozenset(rng.sample(range(s),k)))
            F|=h
    g=[sum(u in A for A in F) for u in range(s)]
    while max(g)-min(g)>1:
        x=g.index(max(g));y=g.index(min(g))
        A=next(A for A in F if x in A and y not in A and (A-{x})|{y} not in F)
        F.remove(A);F.add((A-{x})|{y});g[x]-=1;g[y]+=1
    return list(F),g
def HH(need,off):
    E=[];x=[[v,i] for i,v in enumerate(need)]
    while x:
        x.sort(reverse=True);k=x[0][0]
        if k==0:return E
        if k>=len(x) or x[k][0]==0:return None
        for i in range(1,k+1):x[i][0]-=1;E.append((off+x[0][1],off+x[i][1]))
        x[0][0]=0
    return E
def build(kind,d,n,rng=random.Random(1)):
    dense=2*d>n-1;D=n-1-d if dense else d;s,m,c,T,e=least(kind,D,n,dense)
    c=raise_to(c,s,T-2*e,s-1 if dense and kind=='LD' else s);F,g=family(s,c,rng);E=[]
    if kind=='LD':
        need=[D-x for x in g];E=HH(need,0);assert E is not None and len(E)==e
        if dense:F.append(frozenset())
    elif dense:
        assert len(set(g))==1;E=[(i,i+1) for i in range(0,s-1,2)];F.append(frozenset([s-1]) if s%2 else frozenset())
    else:assert len(set(g))==1
    R=HH([D-len(A) for A in F],s)
    if R is None or any(len(A)>D for A in F):return s,None
    E=E+[(u,s+i) for i,A in enumerate(F) for u in A]+R
    if dense:Z=set(map(frozenset,E));assert len(Z)==len(E);E=[(a,b) for a,b in itertools.combinations(range(n),2) if frozenset((a,b)) not in Z]
    return s,E
def valid(kind,d,n,s,E):
    if len(set(map(frozenset,E)))!=len(E):return False
    N=[{v} for v in range(n)]
    for u,v in E:
        if u==v:return False
        N[u].add(v);N[v].add(u)
    if any(len(a)!=d+1 for a in N):return False
    X=[frozenset(x for x in N[v] if x<s) for v in range(0 if kind=='ID' else s,n)]
    return all(X) and len(set(X))==len(X)
