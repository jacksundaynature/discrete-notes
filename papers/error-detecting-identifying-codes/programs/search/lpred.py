"""reduced window LP only (no rounding), value printed, dual saved.  usage: lpred.py GRID w h OUT.npy"""
import sys,time
from cert2 import *
G=sys.argv[1];w,h=map(int,sys.argv[2:4]);t=time.time();W,P,T,rep,red,A,cnt,off=prep(G,w,h);nz=np.nonzero(np.diff(A.indptr))[0];print(G,w,h,'patterns',len(P),'orbits',len(rep),'rows',len(nz),flush=True)
M=vstack([A[nz],csr_matrix(np.ones((1,len(rep))))]);b=np.zeros(M.shape[0]);b[-1]=1;z=linprog(cnt[rep],A_eq=M,b_eq=b,bounds=(0,None),method='highs-ipm')
print('LP %.9f'%(z.fun/len(W)) if z.fun is not None else z.message,'t %.1f'%(time.time()-t),flush=True)
y=np.zeros(off);y[nz]=-z.eqlin.marginals[:-1];np.save(sys.argv[4],y);s=np.nonzero(z.x>1e-9)[0];np.savez(sys.argv[4]+'.primal.npz',p=P[rep][s],x=z.x[s])
