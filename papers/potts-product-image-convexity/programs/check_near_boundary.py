"""q=3: product measures for targets close to the boundary of the polygon, also for small beta. Diagnostics only. Columns: beta, d, targets, largest error in log(G_1/G_3), log(G_2/G_3)."""
import os,sys
os.environ["OMP_NUM_THREADS"]=os.environ["VECLIB_MAXIMUM_THREADS"]="1"
import numpy as np
from scipy.optimize import least_squares
rng=np.random.default_rng(1)
# q=3: solve log(G_c/G_3)=log(p_c/p_3) from starts near the boundary product of the closest edge
def lift(k,l,d):
    U=np.zeros((d,3)); U[:k,0]=1; U[k+1:,1]=1; U[k]=[l,1-l,0]; return U
def g(U,s): return np.prod(1-s*U,axis=0)
for beta in (.001,.01,.1,.5,.9):
  for d in (2,3,4,6,8):
    s=1-beta; worst=0;n=0
    for eps in (1e-2,1e-4,1e-6):
      for k in range(d):
        l=rng.uniform(.05,.95); b=g(lift(k,l,d),s); b/=b.sum()
        t=np.ones(3)/3; p=(1-eps)*b+eps*t; tgt=np.log(p[:2]/p[2])
        def res(x):
            U=np.exp(x.reshape(d,3)); U/=U.sum(1,keepdims=True); G=np.log(g(U,s)); return G[:2]-G[2]-tgt
        be=9
        for _ in range(60):
            k2=min(max(k+rng.integers(-1,2),0),d-1); de=10**rng.uniform(-8,-.3)
            U0=(1-de)*lift(k2,rng.uniform(0,1),d)+de*rng.dirichlet(np.ones(3),d)
            r=least_squares(res,np.log(U0+1e-14).ravel(),xtol=1e-15,ftol=1e-15,gtol=1e-15,max_nfev=300)
            be=min(be,np.abs(r.fun).max())
            if be<1e-9:break
        worst=max(worst,be);n+=1
    print(beta,d,n,"%.1e"%worst,flush=True)
