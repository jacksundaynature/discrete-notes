"""Exact end-to-end check of the bound used in Section 4 (opposite sides), against all orders."""
import sys
from fractions import Fraction as F
from math import factorial as fac
from scan import solve
def bound(a,b,L1,L2,up=0):
    N=a+b-1+L1+L2;B=[F(1)]+[None]*N
    for a_,b_,l1,l2 in ((a,b,L1,L2),(b,a,L2,L1)):   # which centre is occupied first
        D1=b_+l1;D2=a_+l2
        for m in range(D1+1):
            for t in range(D2):
                j=m+t
                if not j: continue
                lo=F(fac(m),D1**m)*F(fac(t),D2**t)
                if t: lo=min(lo,lo*(F(1,2)+F(1,D1))*F(D2,t))
                if up: lo*=1+F(1,up)
                if B[j] is None or lo<B[j]: B[j]=lo
    raw=B[:]
    for j in range(1,N+1): B[j]=min(B[j],B[j-1])   # stages of rate >= 1 are dropped
    return raw,B
c=f=g=k=0
for n in range(6,int(sys.argv[1])+1):
    for a in range(2,n-3):
        for b in range(2,n-a-1):
            for L1 in range(1,n-a-b):
                L2=n-a-b-L1;N=n-1;M=solve(a,b,(L1,)+(0,)*(a-1),(L2,)+(0,)*(b-1))[1]
                P=[F(1)]+[M[j]*fac(j)/F(N)**j for j in range(1,N+1)]
                raw,B=bound(a,b,L1,L2);c+=1
                f+=any(x<y for x,y in zip(P,B));g+=any(raw[j]*N**j<fac(j) for j in range(N+1))
                k+=any(x<y for x,y in zip(P,bound(a,b,L1,L2,20)[1]))
print(f"n<={sys.argv[1]} graphs={c} truth<bound={f} bound<j!/N^j={g} control bound*1.05: truth<bound={k}")
