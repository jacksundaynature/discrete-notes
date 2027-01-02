"""Projections of S(w) in R^3 along primitive directions v, in a basis of Z^3/Zv."""
from fractions import Fraction as F
import itertools, math
def ext_gcd(a,b):
    if b==0: return (a,1,0) if a>=0 else (-a,-1,0)
    g,x,y=ext_gcd(b,a%b); return g,y,x-(a//b)*y
def complete_basis(v):
    """2x3 integer matrix P=[r1,r2] with r1.v=r2.v=0 and r1 x r2 = v; then P Z^3 = Z^2, ker P = R v."""
    R=range(-6,7)
    rows=[r for r in itertools.product(R,repeat=3) if any(r) and sum(a*b for a,b in zip(r,v))==0]
    rows.sort(key=lambda r:sum(abs(a) for a in r))
    for r1 in rows:
        for r2 in rows:
            m=(r1[1]*r2[2]-r1[2]*r2[1], r1[2]*r2[0]-r1[0]*r2[2], r1[0]*r2[1]-r1[1]*r2[0])
            if m==tuple(v): return [r1,r2]
    raise ValueError(v)
_cache={}
def P_of(v):
    if v not in _cache: _cache[v]=complete_basis(v)
    return _cache[v]
def verts(w):
    w=[F(x) for x in w]
    return [(-w[0],)*3,(w[1],0,0),(0,w[2],0),(0,0,w[3])]
def project(w,v):
    P=P_of(v)
    return [tuple(sum(F(int(a))*b for a,b in zip(r,q)) for r in P) for q in verts(w)]
def directions(B):
    out=[]
    for v in itertools.product(range(-B,B+1),repeat=3):
        if any(v) and math.gcd(*v)==1 and v>(0,0,0): out.append(v)
    return out
def formula(w):
    w=sorted(F(x) for x in w)[:3]
    s1=sum(w); s2=w[0]*w[1]+w[0]*w[2]+w[1]*w[2]; return s1/s2
