"""bars of m cells in Z^3 (or Z^d): packings invariant under the kernel of f(x)=sum a_i x_i mod n.  Bar in direction i starting at
residue s covers s, s+a_i, ..., s+(m-1)a_i.  Minimum number k of bars per period such that the packing is maximal (HiGHS, exact
unless the time limit is hit).  Lower-bound pruning: k*m/n >= dm/(dm+(m-1)(1+(d-1)m)).
usage: cyc.py m d n0 n1 SECONDS_PER_ILP OUT   (all a up to units, permutation and signs)"""
import sys,time,itertools,numpy as np
from math import gcd
from scipy.optimize import milp,LinearConstraint,Bounds
from scipy.sparse import csr_matrix
def bars(n,a,m): return [tuple((s+t*ai)%n for t in range(m)) for ai in a for s in range(n)]
def canon(n,a):
    best=None
    for u in range(1,n):
        if gcd(u,n)>1: continue
        t=tuple(sorted(min(u*x%n,-u*x%n) for x in a))
        if best is None or t<best: best=t
    return best
def vectors(n,d,m):
    """canonical a with gcd(a,n)=1 and every bar injective (t*a_i != 0 for 0<t<m)"""
    ok=[x for x in range(1,n//2+1) if all(t*x%n for t in range(1,m))]
    seen=set()
    for a in itertools.combinations_with_replacement(ok,d):
        g=n
        for x in a: g=gcd(g,x)
        if g>1: continue
        c=canon(n,a)
        if c not in seen: seen.add(c);yield c
def solve(n,a,m,tl,kmax=None):
    P=bars(n,a,m);N=len(P);cov=[[] for _ in range(n)]
    for i,p in enumerate(P):
        for c in p: cov[c].append(i)
    r=[];c=[];lo=[];hi=[];q=0
    for x in range(n):
        for i in cov[x]: r.append(q);c.append(i)
        lo.append(0);hi.append(1);q+=1
    for p in P:
        for i in {i for x in p for i in cov[x]}: r.append(q);c.append(i)
        lo.append(1);hi.append(np.inf);q+=1
    if kmax is not None:
        for i in range(N): r.append(q);c.append(i)
        lo.append(0);hi.append(kmax);q+=1
    A=csr_matrix((np.ones(len(r)),(r,c)),shape=(q,N))
    z=milp(np.ones(N),constraints=LinearConstraint(A,lo,hi),integrality=np.ones(N),bounds=Bounds(0,1),options=dict(time_limit=tl))
    if z.x is None: return z.status,None
    return z.status,[P[i]+(i//n,) for i in range(N) if z.x[i]>.5]
def check(n,a,m,B):
    """from the definition"""
    occ=[x for b in B for x in b[:m]]
    if len(set(occ))<len(occ): return False
    S=set(occ)
    return all(b[t]==(b[0]+t*a[b[m]])%n for b in B for t in range(m)) and all(any((s+t*x)%n in S for t in range(m)) for x in a for s in range(n))
if __name__=='__main__':
    m,d,n0,n1=map(int,sys.argv[1:5]);tl=float(sys.argv[5]);f=open(sys.argv[6],'a')
    rho=d*m/(d*m+(m-1)*(1+(d-1)*m));best=2.0
    for n in range(n0,n1+1):
        t0=time.time();nb=None;cnt=tout=0
        for a in vectors(n,d,m):
            cnt+=1
            k0=None if nb is None else nb[0]-1
            if k0 is not None and k0*m/n<rho-1e-12: break
            st,B=solve(n,a,m,tl,k0)
            if st==1: tout+=1
            if B is not None:
                assert check(n,a,m,B)
                if nb is None or len(B)<nb[0]: nb=(len(B),a,B)
        if nb:
            de=nb[0]*m/n;flag='*' if de<best-1e-12 else ' ';best=min(best,de)
            print(flag,'m',m,'d',d,'n',n,'k',nb[0],'density %.5f'%de,'m*density %.4f'%(m*de),'lower %.5f'%rho,'a',nb[1],'vectors',cnt,'timeouts',tout,'t',round(time.time()-t0,1),file=f,flush=True)
            if flag=='*': print('   word',nb[2],file=f,flush=True)
