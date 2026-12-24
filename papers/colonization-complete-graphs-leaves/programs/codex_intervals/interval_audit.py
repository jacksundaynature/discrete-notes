"""Independent MPFR interval certificate. All acceptance decisions are outward rounded."""
import gmpy2 as g
from itertools import product
import time, sys
DN=g.context(precision=128,round=g.RoundDown)
UP=g.context(precision=128,round=g.RoundUp)
class I:
    __slots__=('lo','hi')
    def __init__(self,a,b=None):
        if isinstance(a,I): self.lo,self.hi=a.lo,a.hi; return
        self.lo=g.mpfr(a,context=DN)
        self.hi=g.mpfr(a if b is None else b,context=UP)
    @classmethod
    def ends(cls,l,h):
        o=object.__new__(cls); o.lo,o.hi=l,h; return o
    def __add__(a,b):
        b=I(b); return I.ends(DN.add(a.lo,b.lo),UP.add(a.hi,b.hi))
    __radd__=__add__
    def __neg__(a): return I.ends(DN.minus(a.hi),UP.minus(a.lo))
    def __sub__(a,b): return a+-I(b)
    def __rsub__(a,b): return I(b)+-a
    def __mul__(a,b):
        b=I(b)
        if a.lo>=0 and b.lo>=0: return I.ends(DN.mul(a.lo,b.lo),UP.mul(a.hi,b.hi))
        return I.ends(min(DN.mul(x,y) for x in (a.lo,a.hi) for y in (b.lo,b.hi)),max(UP.mul(x,y) for x in (a.lo,a.hi) for y in (b.lo,b.hi)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.lo>0
        return a*I.ends(DN.div(1,b.hi),UP.div(1,b.lo))
    def __rtruediv__(a,b): return I(b)/a
    def log(a):
        assert a.lo>0
        return I.ends(DN.log(a.lo),UP.log(a.hi))
def mn(*args):
    q=[I(a) for a in args]; return I.ends(min(a.lo for a in q),min(a.hi for a in q))
def mx(*args):
    q=[I(a) for a in args]; return I.ends(max(a.lo for a in q),max(a.hi for a in q))
def tau(t):
    t=mn(t,1)
    if t.hi==0: return I(0)
    if t.lo==0: return I.ends(g.mpfr(0),UP.mul(t.hi,UP.sub(1,DN.log(t.hi))))
    # tau is increasing on [0,1]. Evaluate its endpoints directly.
    return I.ends(DN.mul(t.lo,DN.sub(1,UP.log(t.lo))),UP.mul(t.hi,UP.sub(1,DN.log(t.hi))))
def T(v,u): return u*tau(v/u)
def logplus_recip(t): return -mn(t,1).log()
def bounds(box,M):
    ul,uh,sl,sh,zl,zh,nl,nh=box
    zl=max(zl,sl/2); nh=min(nh,uh)
    U,V,S,R,Z,Q,N,H=map(I,(ul,uh,sl,sh,zl,zh,nl,nh))
    X=mn(1,V/(M+N),1/(S*(2*M+1))) if sl else mn(1,V/(M+N))
    ps=I(0)
    for j in range(M-1):
        t=Q+I(g.mpq(2*j+1,2))*R
        ps+=logplus_recip(t)-logplus_recip(t+N/V)
    lin=mn(H/U,mx(0,1-Z-(M-1)*S))
    r=mx(0,1-(1+N)*M/V)
    def G(a):
        return mn(*(T(nn+a-I(g.mpq(1,2)),U)-U*(tau(Z+nn/U)-tau(Z)) for nn in (N,H)))
    v0=G(I(1))+ps
    vx=mn(G(I(1))-X,G(1+X*(M-1))-M*X-(M-1)*X*X*r,G(I(M))-M*X-(M-1)*X*r)+ps-(M-1)*X*lin
    linear=mn(v0-V/3,vx-(V-M*X)/3)
    eta=I(g.mpq(481,10000*M))+I(g.mpq(1,12*(M+1)))
    q=(V-M*X)*R
    tangent=I(g.mpq(1,2))*(1+q).log()+eta
    logarithmic=mn(vx-tangent,v0-tangent-I(g.mpq(1,2))*M*X*R/(1+q))
    return mx(linear,logarithmic)
def boxes(M):
    # A separate covering, coarser than the supplied grid.
    for u,s,z,n in product(range(1,14),range((32+M-1)//M),range(16),range(1,14)):
        yield (float(u),float(u+1),s/32,(s+1)/32,z/16,(z+1)/16,float(n),float(n+1))
def certificate(M):
    start=time.monotonic(); seen=accepted=discarded=0; lower=g.mpfr(100); maxdepth=0
    for initial in boxes(M):
        stack=[(initial,0)]
        while stack:
            b,depth=stack.pop(); ul,uh,sl,sh,zl,zh,nl,nh=b
            # Pruning uses exact rationals; float heuristic values only choose a split.
            if nl>uh or zh<sl/2 or g.mpq(ul)*g.mpq(sl)>1 or g.mpq(sl)>g.mpq(1,M): discarded+=1; continue
            out=bounds(b,M); seen+=1
            if out.lo>0:
                lower=min(lower,out.lo); accepted+=1; maxdepth=max(depth,maxdepth); continue
            widths=((uh-ul)/ul*1.5,(sh-sl)/(zl+zh+sl+.05)*1.5,(zh-zl)/(zl+sl/2+.05)*1.5,(nh-nl)/nl)
            axis=max(range(4),key=lambda k:widths[k]); j=2*axis
            assert depth<70,(M,b,out.lo,out.hi)
            mid=(b[j]+b[j+1])/2; assert b[j]<mid<b[j+1]
            assert 2*g.mpq(mid)==g.mpq(b[j])+g.mpq(b[j+1])
            left=list(b); right=list(b); left[j+1]=mid; right[j]=mid
            stack.extend(((tuple(right),depth+1),(tuple(left),depth+1)))
    print('CERTIFIED',M,'evaluated',seen,'accepted',accepted,'discarded',discarded,'lower',lower,'depth',maxdepth,'seconds',round(time.monotonic()-start,2),flush=True)

def slope(M):
    D=7*M//4; N=2*M+1; stack=[(g.mpq(1,2),g.mpq(2*M))]; count=0; low=g.mpfr(100)
    def harmonic(p): return sum((I(1)/(I(p)+I(g.mpq(2*j+1,2))) for j in range(M-1)),I(0))
    while stack:
        a,b=stack.pop(); h=harmonic(b)
        v=(N*h-(M-1))/D-(I(N)/I(a)).log()+1; count+=1
        if v.lo>I(g.mpq(11,100)).hi:
            low=min(low,v.lo)
            if (N*h).hi<D: return count,low,b
        else:
            mid=(a+b)/2; stack.extend(((mid,b),(a,mid)))
    raise AssertionError('switch not reached')
if __name__=='__main__':
    if sys.argv[1]=='slope':
        results=[(M,*slope(M)) for M in range(5,101)]
        print('SLOPE CERTIFIED M=5..100','evaluations',sum(x[1] for x in results),'min',min((x[2],x[0]) for x in results),flush=True)
        for x in results: print(*x)
    else:
        for M in map(int,sys.argv[1:]): certificate(M)
