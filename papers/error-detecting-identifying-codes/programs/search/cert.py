"""turn the dual of a window LP into an exact certificate and write it.  usage: cert.py GRID w h maxden OUT
certificate: integers D, L and tables g_x, g_y with, for every valid pattern p of the w x h window,
   D*(number of detectors in p) + sum_shift [ g(p on the window without its last column/row) - g(p on it without the first one) ] >= L.
Averaging over all translates gives density >= L/(D*cells)."""
import sys,json,numpy as np
from fractions import Fraction as F
from math import lcm
from win import *
def run(G,w,h,md,out):
    W=window(G,w,h);cons=inside(G,W);P=patterns(W,cons);ix={v:i for i,v in enumerate(W)};n=len(P);inv=[];U=[];bl=[]
    for dx,dy in ((1,0),(0,1)):
        A=[v for v in W if (v[0]+dx,v[1]+dy,v[2]) in ix];r1=restrict(P,[ix[v] for v in A]);r2=restrict(P,[ix[(v[0]+dx,v[1]+dy,v[2])] for v in A])
        u,i=np.unique(np.concatenate([r1,r2]),return_inverse=True);U.append((A,u));inv.append((i[:n],i[n:]))
        bl.append(coo_matrix((np.r_[np.ones(n),-np.ones(n)],(i,np.r_[np.arange(n),np.arange(n)])),shape=(len(u),n)).tocsr())
    cnt=sum(((P>>np.uint64(i))&np.uint64(1)).astype(np.int64) for i in range(len(W)))
    A=vstack(bl+[csr_matrix(np.ones((1,n)))]);b=np.zeros(A.shape[0]);b[-1]=1
    z=linprog(cnt/len(W),A_eq=A,b_eq=b,bounds=(0,None),method='highs-ds');y=-z.eqlin.marginals[:-1]*len(W)
    best=None
    for d in ([md] if md>5000 else range(1,md+1)):
        g=np.rint(y*d).astype(np.int64);n0=len(U[0][1]);gx,gy=g[:n0],g[n0:]
        v=d*cnt+gx[inv[0][0]]-gx[inv[0][1]]+gy[inv[1][0]]-gy[inv[1][1]];L=int(v.min());q=F(L,d*len(W))
        if best is None or q>best[0]:best=(q,d,L,gx.copy(),gy.copy())
    q,d,L,gx,gy=best;print(G,w,h,'patterns',n,'LP',z.fun,'certified',q,float(q),'D',d,flush=True)
    json.dump(dict(grid=G,w=w,h=h,D=d,L=L,bound=str(q),gx={str(int(k)):int(t) for k,t in zip(U[0][1],gx) if t},gy={str(int(k)):int(t) for k,t in zip(U[1][1],gy) if t}),open(out,'w'))
run(sys.argv[1],int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]),sys.argv[5])
