"""Rows from the rule for wins and losses, kinks, and small helpers. x+ja is the residue x moved by j steps."""
from math import gcd
def seq(a,b,c,n):
    z=bytearray(n)
    for i in range(n):
        if not((i>=a and z[i-a]) or (i>=b and z[i-b]) or (i>=c and z[i-c])): z[i]=1
    return z
def rows(z,c,h,T): return [frozenset(m%h for m in range((t+1)*c-h,(t+1)*c) if z[m]) for t in range(T+1)]
def kinks(Y,a,h): return {x for x in range(h) if x not in Y and (x+a)%h not in Y}
def delta(a,b): return abs(b%(2*a)-a)
def least(Y,h): return min(k for k in range(1,h+1) if h%k==0 and frozenset((y+k)%h for y in Y)==Y)
def step(Y,a,r,h):
    "the next row, if no kink of Y is an overlap"
    F={(y+r)%h for y in Y}
    return frozenset(x for x in range(h) if x not in F and (x in Y or ((x+a)%h in F and (x-a)%h in F)))
def comps(D,Y,a,r,h,diag=True):
    "component of each point of D in the graph of Section 3"
    p={x:x for x in D}
    def f(x):
        while p[x]!=x: p[x]=p[p[x]]; x=p[x]
        return x
    for x in D:
        for y,ok in (((x+a)%h,True),((x+r)%h,(x in Y)!=((x+r)%h in Y)),((x+r+a)%h,diag and (x in Y)==((x+r+a)%h in Y))):
            if ok and y in p: p[f(x)]=f(y)
    return {x:f(x) for x in D}
def differ(Y,h): return {x for x in range(h) if (x in Y)!=((x+1)%h in Y)}
def xtype(K,a,r,h): return {x for x in K if (x+r)%h in K and (x+r+a)%h in K}
def star(Y,a,r,h):
    "condition (*) in all laps with a next row"
    for t in range(len(Y)-1):
        X=xtype(kinks(Y[t],a,h),a,r,h)
        if any((x+1)%h in X and ((x+r)%h in Y[t+1])!=((x+1+r)%h in Y[t+1]) for x in X): return False
    return True
def covered(a,b,r):
    "the residues for which Lemma 5.1 gives condition (*)"
    d=delta(a,b); return 'inner' if d<=r<=a+b-d else 'r=0' if r==0 else 'b>=3a' if b>=3*a else 'r<=b-2a' if b>2*a and r<=b-2*a else None
def cycles(Y,a,r,h):
    "the cycles of x -> x+r+s(x)a on the kinks of a final row Y: (first kink, list of the signs)"
    left=kinks(Y,a,h); out=[]
    while left:
        x=y=min(left); w=[]
        while y in left: left.discard(y); e=1 if (y+r)%h in Y else -1; w.append(e); y=(y+r+e*a)%h
        out.append((x,w))
    return out
def power(w):
    "the largest k such that the cyclic word w is a k-th power"
    l=len(w); return l//min(i for i in range(1,l+1) if l%i==0 and w[i:]+w[:i]==w)
