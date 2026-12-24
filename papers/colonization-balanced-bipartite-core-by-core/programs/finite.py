"""Finite checks used in the proof (paper.md, Section 5 and Lemma 2.1).  usage: finite.py [1]   (1 = control with larger requirements, must fail)
Exit status 0 if all inequalities hold, 1 otherwise.  Every logarithm is enclosed in [lo,hi] with integers over 2^SH (truncated atanh series,
remainder added to hi); all other operations are exact on these integers with outward rounding.  Floating point is used only for
printing and for a sanity check of ln 2 and ln 10 at the start, not in a decision about an inequality."""
from fractions import Fraction as F
from functools import lru_cache
import sys
SH=70;ONE=1<<SH
def fl(a): return (a.numerator<<SH)//a.denominator
def ce(a): return -((-a.numerator<<SH)//a.denominator)
def _at(t):                      # 2 atanh(t), 0<=t<=1/3
    s=F(0);p=t;k=1;t2=t*t
    lo=hi=0
    while True:
        lo+=fl(2*p/k);hi+=ce(2*p/k)
        p=F(fl(p*t2)+1,ONE);k+=2          # p rounded up; the lower bound is computed by _atlo
        if p<F(1,1<<60): break
    return hi+ce(3*p/k)+1
def _atlo(t):
    p=t;k=1;t2=t*t;lo=0
    while p>F(1,1<<60):
        lo+=fl(2*p/k);p=F(fl(p*t2),ONE);k+=2
    return lo
L2=(_atlo(F(1,3)),_at(F(1,3)))
@lru_cache(None)
def ln(v):                       # v>=1 rational -> (lo,hi)
    e=0
    while v>=2: v/=2;e+=1
    t=(v-1)/(v+1)
    return (e*L2[0]+(_atlo(t) if t else 0),e*L2[1]+(_at(t) if t else 0))
@lru_cache(None)
def lf(n):
    a=b=0
    for i in range(2,n+1): u=ln(F(i));a+=u[0];b+=u[1]
    return a,b
def Gn(y,cap=None):              # G^{[cap]}(y) enclosure
    n=y.numerator//y.denominator
    if cap is not None: n=min(n,cap)
    if n==0: return 0,0
    u=ln(y);f=lf(n);return n*u[0]-f[1],n*u[1]-f[0]
@lru_cache(None)
def GI(n): return Gn(F(n))
def P(y):
    n=y.numerator//y.denominator;t=y-n;a=GI(n);b=GI(n+1)
    lo=fl((1-t)*F(a[0])/1*F(1,ONE)+t*F(b[0],ONE));hi=ce((1-t)*F(a[1],ONE)+t*F(b[1],ONE));return lo,hi
q=lambda r:ce(F(r))
def main(ctl=0):
    ok=True
    import math
    assert L2[0]/ONE<=math.log(2)<=L2[1]/ONE+1e-15 and abs(ln(F(10))[0]/ONE-math.log(10))<1e-13 and ln(F(10))[1]-ln(F(10))[0]<1<<15
    # (E) n=1,2,3: y E(y)<=1/8 and E<0.06 for y in (n,n+1).  boxes [u,u+d]: G(u+d)-P(u)
    m=0
    for n in (1,2,3):
        d=F(1,4096)
        for i in range(4096):
            u=n+i*d;e=Gn(u+d if i<4095 else u+d-F(1,1<<40))[1]
            if i==4095: e=ce(F(n)*F(ln(F(n+1))[1],ONE))-lf(n)[0]
            v=e-P(u)[0];m=max(m,v);t=ce(F(v,ONE)*(u+d));ok&=t<=fl(F(1,8)+ctl*F(-1,50));ok&=v<fl(F(6,100))
    print("E: n=1,2,3  max E <=",m/ONE,"  y*E<=1/8 and E<0.06:",ok)
    # (B2)  1<=y1<2, 1<=y2<3 and 1<=y1<3,1<=y2<2: P(y1+y2-1/2)-G(y1)-G(y2) >= (2-1/y1)/8
    def sup(u,d):                # sup of G on [u,u+d) where [u,u+d) contains no integer inside
        n=u.numerator//u.denominator;return n*ln(u+d)[1]-lf(n)[0]
    d=F(1,64);w=None;r=True
    for i in range(128):
        for k in range(128):
            y1,y2=1+i*d,1+k*d
            if y1>=2 and y2>=2: continue
            v=P(y1+y2-F(1,2))[0]-sup(y1,d)-sup(y2,d)-ce((2-1/(y1+d))/8)-ctl*fl(F(1,10));r&=v>=0;w=v if w is None else min(w,v)
    print("B2: margin >=",w/ONE,r);ok&=r
    # (B3)  1<=y1,y2<2: P(y1+y2-2/5)-G(y1)-G(y2)>=1/4
    w=None;r=True
    for i in range(64):
        for k in range(64):
            y1,y2=1+i*d,1+k*d;v=P(y1+y2-F(2,5))[0]-sup(y1,d)-sup(y2,d)-ce(F(1,4)+ctl*F(1,10));r&=v>=0;w=v if w is None else min(w,v)
    print("B3: margin >=",w/ONE,r);ok&=r
    # (H4) P(7)-2P(4)-1/16>=1/4
    v=GI(7)[0]-2*GI(4)[1]-ce(F(5,16)+ctl*F(1,10));print("H4: margin >=",v/ONE,v>=0);ok&=v>=0
    # (B4) s=2: 1/2<x<=1, need 3/25;  3<=s<=9: 2/5<x<=min(1,4/s), need 1/4.  a>=1, b>=1, caps CA: beyond them the monotone bound H
    CA=16
    for s in range(2,10):
        lo=F(1,2) if s==2 else F(2,5);hi=min(F(1),F(4,s));need=F(3,25) if s==2 else F(1,4);nb=160;d=(hi-lo)/nb;w=wh=None;need+=ctl*F(1,4)
        for i in range(nb):
            x0=lo+i*d;x1=x0+d
            for a in range(1,CA+1):
                for b in range(1,CA+1):
                    if a<CA and b<CA:
                        v=P(x0*(2*s-2+a+b))[0]-Gn(x1*(s+a-1),a)[1]-Gn(x1*(s+b),b)[1]-ce(need);w=v if w is None else min(w,v)
                    else:
                        y1,y2=x0*(s+a-1),x0*(s+b)
                        v=P(y1+y2-x1)[0]-P(y1)[1]-P(y2)[1]-ce(1/(8*y1)+1/(8*y2))-ce(need);wh=v if wh is None else min(wh,v)
        r=w>=0 and wh>=0;ok&=r;print(f"B4: s={s} margin >= {w/ONE:.5f} (a,b<{CA}), {wh/ONE:.5f} (a or b>={CA})",r)
    print("ALL",ok)
    return ok
if __name__=='__main__': sys.exit(0 if main(int(sys.argv[1]) if len(sys.argv)>1 else 0) else 1)
