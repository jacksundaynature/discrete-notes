"""Checks data/codes.txt from the definitions.  Written separately from build.py and pred.py: the formula of Theorem 1, regularity, and the conditions for the detectors 0..s-1.
There must be exactly one code for every admissible (kind,d,n) with 3<=d<=n-1 and n<=44."""
import sys
from math import comb
def w(s,m):
    t=0
    for k in range(1,s+1):
        c=min(m,comb(s,k));t+=k*c;m-=c
    return None if m else t
def value(kind,d,n):
    D=n-1-d
    for s in range(1,n):
        if kind=='ID':
            x=w(s,n) if 2*d<=n-1 else w(s,n-1);t=(d+1)*s if 2*d<=n-1 else D*s
            if x is not None and x<=t:return s
        else:
            sparse=2*d<=n-1
            if s>=3 and s%2 and n==2**s+s-1 and (d%2==1 if sparse else D%2==0):continue
            x=w(s,n-s) if sparse else w(s,n-s-1)
            if x is not None and x<=(d if sparse else D)*s and (sparse or n-s<=2**s-1):return s
def code(kind,N,s):
    n=len(N);T=[]
    for v in range(n):
        if kind=='LD' and v<s:continue
        T.append(frozenset(u for u in (N[v]|{v} if kind=='ID' else N[v]) if u<s))
    return all(T) and len(set(T))==len(T)
seen=set();bad=less=0
for l in open('data/codes.txt'):
    a=l.split();kind,d,n,s=a[1],int(a[2]),int(a[3]),int(a[4]);N=[set() for _ in range(n)]
    for e in a[5:]:
        u,v=map(int,e.split('-'));N[u].add(v);N[v].add(u)
    ok=a[0]=='OK' and len(a)-5==n*d//2 and all(len(N[v])==d and v not in N[v] for v in range(n)) and code(kind,N,s) and s==value(kind,d,n) and (kind,d,n) not in seen
    seen.add((kind,d,n));bad+=not ok;less+=code(kind,N,s-1)
want={(k,d,n) for n in range(4,45) for d in range(3,n) if n*d%2==0 for k in('ID','LD') if not(k=='ID' and d==n-1)}
print('saved codes:',len(seen),'bad',bad,'missing',len(want-seen),'extra',len(seen-want),'still a code without the last detector',less)
sys.exit(bool(bad or want!=seen or less))
