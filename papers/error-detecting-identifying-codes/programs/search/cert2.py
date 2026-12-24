"""window LP reduced by the point symmetries of the window, then exact rounding.  usage: cert2.py GRID w h maxden OUT
symmetries: maps of the window onto itself that are automorphisms of the grid (KNG,SQR: reflections (+transpose if w=h); TRI,HEX: point reflection)."""
import sys,json,time,numpy as np
from fractions import Fraction as F
from win import *
def syms(G,w,h):
    I=lambda v:v;R=lambda v:(w-1-v[0],h-1-v[1],v[2]);X=lambda v:(w-1-v[0],v[1],v[2]);Y=lambda v:(v[0],h-1-v[1],v[2])
    if G in('KNG','SQR'):return [I,X,Y,R]
    if G=='TRI':return [I,R]
    return [I,lambda v:(w-1-v[0],h-1-v[1],1-v[2])]
def prep(G,w,h):
    W=window(G,w,h);cons=inside(G,W);P=patterns(W,cons);P.sort();ix={v:i for i,v in enumerate(W)};n=len(P);S=syms(G,w,h);T=[]
    for dx,dy in ((1,0),(0,1)):
        A=[v for v in W if (v[0]+dx,v[1]+dy,v[2]) in ix];r1=restrict(P,[ix[v] for v in A]);r2=restrict(P,[ix[(v[0]+dx,v[1]+dy,v[2])] for v in A])
        u,i=np.unique(np.concatenate([r1,r2]),return_inverse=True)
        T.append((A,u,i[:n],i[n:]))
    # orbits of patterns
    can=P.copy()
    for s in S[1:]:can=np.minimum(can,restrict(P,[ix[s(v)] for v in W]))
    rep=np.nonzero(can==P)[0]
    # potential: g(s(a)) = -g(a) if s reverses the shift direction, +g(a) if it keeps it
    rows=[];cols=[];vals=[];off=0;red=[]
    for k,(A,u,i1,i2) in enumerate(T):
        aw=w-1 if k==0 else w;ah=h if k==0 else h-1;SA=syms(G,aw,ah);pos={v:i for i,v in enumerate(A)};sg=[]
        a=np.array([0,1]);cu=u.copy();sgn=np.ones(len(u),np.int64);zero=np.zeros(len(u),bool)
        for j,s in enumerate(SA):
            if j==0:continue
            rev=(G not in('KNG','SQR')) or j==3 or (j==1 and k==0) or (j==2 and k==1)
            m=restrict(u,[pos[s(v)] for v in A]);e=-1 if rev else 1
            zero|=(m==u)&(e==-1);less=m<cu;sgn[less]=e;cu=np.minimum(cu,m)
        q,inv=np.unique(cu,return_inverse=True)
        # zero must be constant on orbits
        zq=np.zeros(len(q),bool);np.logical_or.at(zq,inv,zero);sgn[zq[inv]]=0
        red.append((off,inv,sgn));r=np.arange(len(rep))
        for i,e in ((i1,1),(i2,-1)):
            j=i[rep];rows.append(off+inv[j]);cols.append(r);vals.append(e*sgn[j])
        off+=len(q)
    A=coo_matrix((np.concatenate(vals).astype(float),(np.concatenate(rows),np.concatenate(cols))),shape=(off,len(rep))).tocsr();A.eliminate_zeros()
    cnt=sum(((P>>np.uint64(i))&np.uint64(1)).astype(np.int64) for i in range(len(W)))
    return W,P,T,rep,red,A,cnt,off
def value(d,g,cnt,T,red):
    G=[]
    for off,inv,sgn in red:G.append(g[off+inv]*sgn)
    v=d*cnt
    for (A,u,i1,i2),x in zip(T,G):v=v+x[i1]-x[i2]
    return int(v.min()),G
if __name__=='__main__':
    G=sys.argv[1];w,h,md=map(int,sys.argv[2:5]);out=sys.argv[5];t=time.time();W,P,T,rep,red,A,cnt,off=prep(G,w,h);nz=np.nonzero(np.diff(A.indptr))[0]
    print(G,w,h,'patterns',len(P),'orbits',len(rep),'rows',len(nz),flush=True)
    M=vstack([A[nz],csr_matrix(np.ones((1,len(rep))))]);b=np.zeros(M.shape[0]);b[-1]=1
    z=linprog(cnt[rep],A_eq=M,b_eq=b,bounds=(0,None),method='highs-ipm')
    if z.status!=0:print(z.message);sys.exit()
    y=np.zeros(off);y[nz]=-z.eqlin.marginals[:-1];print('LP %.9f'%(z.fun/len(W)),'t %.1f'%(time.time()-t),flush=True);np.save(out.replace('.json','.npy'),y)
    best=None
    for d in range(1,md+1):
        L,g=value(d,np.rint(y*d).astype(np.int64),cnt,T,red);q=F(L,d*len(W))
        if best is None or q>best[0]:best=(q,d,L,g)
    q,d,L,g=best;print('certified',q,float(q),'D',d,'t %.1f'%(time.time()-t),flush=True)
    json.dump(dict(grid=G,w=w,h=h,D=d,L=L,bound=str(q),gx={str(int(k)):int(x) for k,x in zip(T[0][1],g[0]) if x},gy={str(int(k)):int(x) for k,x in zip(T[1][1],g[1]) if x}),open(out,'w'))
