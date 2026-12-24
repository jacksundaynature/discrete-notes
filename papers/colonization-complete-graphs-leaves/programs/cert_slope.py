# Lemma 8.2, part (i), for 5<=M<=100, D=floor(7M/4), by outward-rounded interval arithmetic:
#   phi(p)=((2M+1)H(p)-(M-1))/D-ln((2M+1)/p)+1 >= 0.11 for 1/2<=p<=p*, where (2M+1)H(p*)=D.   On [p1,p2]: H>=H(p2), ln((2M+1)/p)<=ln((2M+1)/p1).
import numpy as np
from iv import *
def H(p,M):
    s=I(np.zeros_like(p))
    for r in range(1,M): s=s+I(1.0)/(I(p)+(r-.5))
    return s
def cert(M,goal=I(11.0)/100.0,D=None):
    D=float(D or 7*M//4); n=0; low=INF; p=.5
    while True:
        q=p+np.arange(0,1025)*2.0**np.floor(np.log2(p/1024)); h=(2.0*M+1)*H(q,M)          # any increasing float grid is fine
        assert np.all(np.diff(q)>0)
        r=I(h.lo[1:],h.hi[1:]); v=(r-(M-1.0))/D-iln((2.0*M+1)/I(q[:-1]))+1.0-goal
        past=np.nonzero(r.hi<D)[0]; m=past[0]+1 if len(past) else 1024                      # the right end of cell m is proved to lie beyond p*
        n+=m; low=min(low,v.lo[:m].min())
        if len(past): return low>0,low,n
        p=q[-1]
if __name__=='__main__':
    R=[(M,)+cert(M) for M in range(5,101)]; w=min((r[2],r[0]) for r in R)
    print('M=5..100: all certified',all(r[1] for r in R),'| smallest lower bound of phi-0.11: %.4f (M=%d) | cells %d'%(w[0],w[1],sum(r[3] for r in R)))
    print('controls: D=floor(1.9M) certified for',sum(cert(M,D=int(1.9*M))[0] for M in range(5,101)),'of 96; goal 0.2 for',sum(cert(M,goal=I(.2))[0] for M in range(5,101)),'of 96')
