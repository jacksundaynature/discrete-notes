# Outward-rounded interval arithmetic on numpy float64 arrays.
# Only facts used: IEEE-754 + - * / are correctly rounded (so the exact result lies between the two neighbours of the computed one),
# comparisons, frexp and nextafter are exact.  No library logarithm is used.
import numpy as np
INF=np.inf
dn=lambda a:np.nextafter(a,-INF)
up=lambda a:np.nextafter(a,INF)
class I:
    __slots__=('lo','hi')
    __array_ufunc__=None                      # numpy arrays defer to this class
    def __init__(s,lo,hi=None): s.lo=np.asarray(lo,float); s.hi=s.lo if hi is None else np.asarray(hi,float)
    def __add__(s,o): o=J(o); return I(dn(s.lo+o.lo),up(s.hi+o.hi))
    __radd__=__add__
    def __neg__(s): return I(-s.hi,-s.lo)
    def __sub__(s,o): return s+(-J(o))
    def __rsub__(s,o): return J(o)+(-s)
    def __mul__(s,o):
        o=J(o); p=[s.lo*o.lo,s.lo*o.hi,s.hi*o.lo,s.hi*o.hi]
        return I(dn(np.minimum(np.minimum(p[0],p[1]),np.minimum(p[2],p[3]))),up(np.maximum(np.maximum(p[0],p[1]),np.maximum(p[2],p[3]))))
    __rmul__=__mul__
    def __truediv__(s,o):
        o=J(o); assert np.all(o.lo>0); p=[s.lo/o.lo,s.lo/o.hi,s.hi/o.lo,s.hi/o.hi]
        return I(dn(np.minimum(np.minimum(p[0],p[1]),np.minimum(p[2],p[3]))),up(np.maximum(np.maximum(p[0],p[1]),np.maximum(p[2],p[3]))))
    def __rtruediv__(s,o): return J(o)/s
def J(o): return o if isinstance(o,I) else I(o)
def imin(a,b): a=J(a); b=J(b); return I(np.minimum(a.lo,b.lo),np.minimum(a.hi,b.hi))
def imax(a,b): a=J(a); b=J(b); return I(np.maximum(a.lo,b.lo),np.maximum(a.hi,b.hi))
LN2=I(0.6931471805599453,np.nextafter(0.6931471805599453,1.0))     # checked with rational numbers in iv_test.py
def lnpt(t):
    """enclosure of ln t for floats t>0: t=m 2^e, 0.7071<=m<1.4143, ln m=2 sum_k z^(2k+1)/(2k+1), z=(m-1)/(m+1), |z|<=0.172.
    Terms k<=10; the tail lies between 0 and 2|z|^23/(23(1-z^2)) < 1e-17 in absolute value."""
    t=np.asarray(t,float); assert np.all(t>0) and np.all(np.isfinite(t))
    m,e=np.frexp(t); sm=m<0.7071067811865476; m=np.where(sm,2*m,m); e=(e-sm).astype(float)
    z=(I(m)-1.0)/(I(m)+1.0); q=z*z; r=I(np.zeros_like(m))
    for k in range(10,-1,-1): r=r*q+I(1.0)/I(2.0*k+1)
    return 2.0*z*r+I(-1e-17,1e-17)+I(e)*LN2
def iln(a): a=J(a); return I(lnpt(a.lo).lo,lnpt(a.hi).hi)
def ilnp(a): return iln(imax(a,1.0))                                # ln^+
def taupt(s):                                                       # tau(s)=s(1-ln s) on [0,1], =1 for s>=1, =0 at 0
    s=np.asarray(s,float); one=s>=1; zero=s<=0; t=np.where(one|zero,0.5,s); v=I(t)*(1.0-lnpt(t))
    return I(np.where(one,1.0,np.where(zero,0.0,v.lo)),np.where(one,1.0,np.where(zero,0.0,v.hi)))
def itau(a): a=J(a); return I(taupt(a.lo).lo,taupt(a.hi).hi)        # tau is nondecreasing
