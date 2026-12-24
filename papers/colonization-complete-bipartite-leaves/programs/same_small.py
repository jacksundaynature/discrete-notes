"""The finitely many (a,b), a>=2b, where cond3 fails.  Exact.
Case G without g=1: cond2 with yhat_g, g>=2.   Case g=1 in G (c2 is the last vertex of A): three classes, G of size d:
M^d*prod/d! >= S(d,mu0) = sup over n>=0, mu<=mu0=M/(a+b+1) of C(d+n,d) mu^d (1-mu)^n."""
from fractions import Fraction as F
from math import comb,factorial,ceil
from same_conditions import R,cond3
def yh(a,b,g): return min([F(1)]+[R(a,b,1,g,f) for f in range(1,b+1)])
def S(d,mu):
    ns=ceil(d*(1-mu)/mu)                # for n>=ns the unconstrained maximum beta(d,n) decreases in n
    v=[comb(d+n,d)*mu**d*(1-mu)**n for n in range(ns+1)]+[F(comb(d+ns,d)*d**d*ns**ns,(d+ns)**(d+ns))]
    return max(v)
def ok(a,b,sc=F(1)):
    M=a-1-b;mu=F(M,a+b+1)
    s=sorted(yh(a,b,g) for g in range(2,a));p=F(1)
    A=True
    for d,v in enumerate(s,1):
        if v==1: break
        p*=v; A&=p*sc>=F(d,d+1)**d
    p=yh(a,b,1);B=p*M*sc>=S(1,mu);k=1;mar=[p*M/S(1,mu)]
    for v in s:
        if v==1: break
        k+=1;p*=v;r=M**k*p/factorial(k)/S(k,mu);mar.append(r);B&=r*sc>=1
    return A,B,[round(float(x),3) for x in mar]
if __name__=='__main__':
    ex=[(a,b) for b in range(2,10) for a in range(2*b,20) if not cond3(a,b)]
    print("a<=19, a>=2b, cond3 fails:",ex)
    for x in ex: print(x,"without g=1:",ok(*x)[0]," with g=1:",ok(*x)[1:],flush=True)
    print("control (products*0.6):",[ok(*x,F(3,5))[:2] for x in ex])
