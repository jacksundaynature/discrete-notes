"""exact: for each n in n0..n1 and every cyclic a (up to units, permutation, signs) is there a maximal packing with density < P/Q ?
usage: better.py m n0 n1 step P Q SEC OUT"""
import sys,time
from cyc import vectors,solve,check
m,n0,n1,st,P,Q=map(int,sys.argv[1:7]);tl=float(sys.argv[7]);f=open(sys.argv[8],'a')
for n in range(n0,n1+1,st):
    k=(P*n-1)//(Q*m)      # largest k with k*m/n < P/Q
    assert k*m*Q<P*n<=(k+1)*m*Q
    t0=time.time();cnt=tout=0;found=[]
    for a in vectors(n,3,m):
        cnt+=1;s,B=solve(n,a,m,tl,k)
        if s==1:tout+=1
        elif s!=2 and B is None:print('unexpected status',s,a,file=f,flush=True)
        if B is not None:
            assert check(n,a,m,B);found.append((len(B),a,B));k=len(B)-1
    print('n',n,'kmax',(P*n-1)//(Q*m),'vectors',cnt,'timeouts',tout,'found',found[-1] if found else None,'t',round(time.time()-t0),file=f,flush=True)
