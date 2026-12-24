"""Exact check of the summation for trees: sum over internal vertices u of E M_u <= (4/3)n-2 for every tree and every start, equality only for a path started at an end.
usage: treesum.py FILE(graph6 trees)     control: bound lowered by 1/10."""
import sys
from fractions import Fraction as F
from functools import lru_cache
@lru_cache(None)
def G(D,R):                                         # exact mean time until the children with degrees R know the rumour (u has degree D)
    if not R:return F(0)
    r=len(R);Z=F(0);p0=F(0)
    for m in range(1<<r):
        p=F(1)
        for j in range(r):p*=F(1,R[j]) if m>>j&1 else F(R[j]-1,R[j])
        for k in range(-1,r):
            q=p*(F(D-r,D) if k<0 else F(1,D));h=m|(1<<k if k>=0 else 0)
            if not q:continue
            if h:Z+=q*G(D,tuple(R[j] for j in range(r) if not h>>j&1))
            else:p0+=q
    return (1+Z)/(1-p0)
t={}
for l in open(sys.argv[1]):
    l=l.strip();n=ord(l[0])-63
    if n<3:continue
    bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[[] for _ in range(n)];k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]:nb[i].append(j);nb[j].append(i)
            k+=1
    d=list(map(len,nb));assert sum(d)==2*n-2;c=t.setdefault(n,[0,0,0,0,0,F(0)]);c[0]+=1
    for s in range(n):
        a=F(0);st=[(s,-1)]
        while st:
            u,p=st.pop();ch=[v for v in nb[u] if v!=p];st+=[(v,u) for v in ch]
            if ch:a+=max(F(1),G(d[u],tuple(sorted(d[v] for v in ch if d[v]>1))))
        b=F(4*n,3)-2;c[1]+=1;c[2]+=a>b;e=max(d)<=2 and d[s]==1;c[3]+=(a==b)!=e;c[4]+=a>b-F(1,10)
        if not e:c[5]=max(c[5],a)
bad=0
for n,(a,b,x,y,z,m) in sorted(t.items()):print(f'n {n} trees {a} starts {b} sum > bound: {x}  equality not exactly at path ends: {y}  control bound - 1/10 exceeded: {z}  largest other sum {float(m):.6f}, bound {4*n/3-2:.6f}');bad+=x+y+(z==0)
sys.exit(3 if bad else 0)
