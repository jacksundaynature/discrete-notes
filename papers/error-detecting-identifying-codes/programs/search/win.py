"""Lower bound by the window LP: translation-invariant distributions on the locally valid patterns of a window W.
usage: win.py GRID w h [margin constraints only inside]   (W = w x h cells, times q vertices per cell)"""
import sys,time,itertools,numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix,csr_matrix,vstack
from det import constraints,grid
def window(G,w,h):
    q=grid(G)[0];return [(x,y,c) for y in range(h) for x in range(w) for c in range(q)]
def inside(G,W):
    q,cons=constraints(G);S=set(W);xs=[v[0] for v in W];ys=[v[1] for v in W];out=[]
    for A,B in cons:
        for dx in range(min(xs)-4,max(xs)+5):
            for dy in range(min(ys)-4,max(ys)+5):
                a=[(x+dx,y+dy,c) for x,y,c in A];b=None if B is None else [(x+dx,y+dy,c) for x,y,c in B]
                if all(v in S for v in a) and (b is None or all(v in S for v in b)):out.append((a,b))
    return out
def patterns(W,cons,limit=4e7):
    ix={v:i for i,v in enumerate(W)};C=[]
    for a,b in cons:
        ma=sum(1<<ix[v] for v in a);mb=0 if b is None else sum(1<<ix[v] for v in b);C.append((max(ix[v] for v in a+(b or [])),ma,mb,b is None))
    P=np.zeros(1,np.uint64);two=lambda X:(X&(X-np.uint64(1)))!=0
    for i in range(len(W)):
        P=np.concatenate([P,P|np.uint64(1<<i)])
        for last,ma,mb,single in C:
            if last==i:
                with np.errstate(over='ignore'):
                    ok=two(P&np.uint64(ma))
                    if not single:ok|=two(P&np.uint64(mb))
                P=P[ok]
        if len(P)>limit:return None
    return P
def restrict(P,idx):
    r=np.zeros(len(P),np.uint64)
    for k,i in enumerate(idx):r|=((P>>np.uint64(i))&np.uint64(1))<<np.uint64(k)
    return r
def lp(G,w,h,shifts=((1,0),(0,1)),verbose=True):
    W=window(G,w,h);cons=inside(G,W);t=time.time();P=patterns(W,cons)
    if P is None:print(G,w,h,'too many');return
    ix={v:i for i,v in enumerate(W)};blocks=[]
    for dx,dy in shifts:
        A=[v for v in W if (v[0]+dx,v[1]+dy,v[2]) in ix];r1=restrict(P,[ix[v] for v in A]);r2=restrict(P,[ix[(v[0]+dx,v[1]+dy,v[2])] for v in A])
        u,inv=np.unique(np.concatenate([r1,r2]),return_inverse=True);n=len(P)
        blocks.append(coo_matrix((np.concatenate([np.ones(n),-np.ones(n)]),(inv,np.concatenate([np.arange(n)]*2))),shape=(len(u),n)).tocsr())
    cnt=sum(((P>>np.uint64(i))&np.uint64(1)).astype(float) for i in range(len(W)))/len(W)
    A=vstack(blocks+[csr_matrix(np.ones((1,len(P))))]);b=np.zeros(A.shape[0]);b[-1]=1
    print(G,f'{w}x{h}','constraints inside',len(cons),'patterns',len(P),'rows',A.shape[0],'enum t %.1f'%(time.time()-t),flush=True)
    z=linprog(cnt,A_eq=A,b_eq=b,bounds=(0,None),method='highs-ipm' if len(P)>20000 else 'highs')
    print('   LP lower bound %.6f'%z.fun if z.status==0 else z.message,'t %.1f'%(time.time()-t),flush=True)
    return z
if __name__=='__main__':
    lp(sys.argv[1],int(sys.argv[2]),int(sys.argv[3]))
