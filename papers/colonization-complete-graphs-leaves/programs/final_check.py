# Checks, not part of the proof (double precision).
# (1) Theorem 1.1 itself: rates computed from the occupied set, product of the j smallest rates against j!/N^j for every j.  control: N replaced by 0.8 N.
# (2) cert_boxes.bound against the direct formula at random points of random small boxes.  control: bound + 0.05.
import random
from math import log,lgamma
import numpy as np
import cert_boxes as cb
rng=random.Random(19)
def rates(c,order):                      # order: list of core indices, i-th later occurrences = leaves of that core
    m=len(c); M=m-1; d=[M+v for v in c]; occ=set(); r=list(c); out=[]
    for t,i in enumerate(order):
        if t: out.append(sum(((m-len(occ))+r[q])/d[q] for q in occ))
        if i in occ: r[i]-=1
        else: occ.add(i)
    return out
def rand_order(c):
    m=len(c); mode=rng.random(); perm=rng.sample(range(m),m); seq=[]; left=list(c); keep=[rng.choice((0,v,rng.randint(0,v))) for v in c]
    for k,i in enumerate(perm):
        seq.append(i)
        if k<m-1:
            for q in perm[:k+1]:
                if q==i or rng.random()<.3:
                    t=max(0,left[q]-keep[q]); seq+=[q]*t; left[q]-=t
    rest=[q for q in range(m) for _ in range(left[q])]
    if mode<.6: rest.sort(key=lambda q:(c[q],q))
    else: rng.shuffle(rest)
    return seq+rest
bad=ctl=k=0; worst=(9,)
while k<20000:
    m=rng.choice((3,3,4,5,6,8,12)); c=[rng.choice((0,1,rng.randint(0,m),rng.randint(m,3*m),rng.randint(m,10*m))) for _ in range(m)]
    if sorted(c)[-2]<m: continue
    A=sorted(rates(c,rand_order(c))); N=m-1+sum(c); assert len(A)==N; s=0; k+=1; f=0
    for j,a in enumerate(A,1):
        s+=log(a); g=s-lgamma(j+1)+j*log(N); bad+=g<-1e-9; f|=g+j*log(.8)<-1e-9
        if j>=m and g<worst[0]: worst=(g,c,j)
    ctl+=f
print('(1) orders',k,'violations',bad,'smallest log margin for j>=m: %.4f'%worst[0],worst[1:],'| control (0.8N) orders with violation',ctl)
def tau(s): return 0. if s<=0 else 1. if s>=1 else s*(1-log(s))
def direct(M,u,s,z,n,x,a):
    y=1/s; T=lambda t:u*tau(t/u); P=lambda q:sum(max(0,log(1/(q+(r-.5)*s))) for r in range(1,M))-(M-1)*x*max(0,1-q-(M-1)*s)
    c=u/x-M; return T(n+a-.5)-a+max(1-x,a-x*M)-(a-1)*x*max(0,1-(1+n)*M/u)-T(u*z+n)+T(u*z)+P(z)-P(z+n/u)-min(x*c/3,.5*log(1+c*x*s)+.0481/M+1/(12*(M+1)))
for M in (2,3,4):
    rows=[]; tr=[]
    while len(tr)<30000:
        u=rng.uniform(1,14); s=rng.uniform(1e-4,1/M)
        if u*s>1: continue
        z=s/2+rng.random()**2*(1-s/2); n=rng.uniform(1,u); X=min(1,u/(M+n),1/(s*(2*M+1))); x=X*rng.choice((1,rng.uniform(.01,1))); a=rng.choice((1,1+x*(M-1),M,rng.uniform(1,M))); d=[rng.choice((1e-6,.01,.1))*rng.random() for _ in range(8)]
        rows.append([max(1,u-d[0]),u+d[1],max(0,s-d[2]*.2),s+d[3]*.2,max(0,z-d[4]*.3),min(1,z+d[5]*.3),max(1,n-d[6]),n+d[7]]); tr.append(direct(M,u,s,z,n,x,a))
    v=cb.bound(np.array(rows).T,M,cb.eta(M),M-1); tr=np.array(tr); print('(2) M',M,'points',len(tr),'bound above true value:',int((v>tr+1e-12).sum()),'| control:',int((v+.05>tr).sum()))
