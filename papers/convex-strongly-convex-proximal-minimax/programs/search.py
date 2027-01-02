"""Provenance only: the numerical search that suggested the values. Minimises the worst case jointly over all step coefficients,\nmultipliers and a factorised slack matrix (SLSQP, random starts). Needs numpy, scipy, jax.\nUsage: search.py N mu1,mu2,... seconds_per_mu order, e.g. search.py 2 0.5,1 40 gfgf"""
import sys,time,numpy as np,jax,jax.numpy as jnp
from scipy.optimize import minimize
jax.config.update('jax_enable_x64',True)
N=int(sys.argv[1]); mus=[float(t) for t in sys.argv[2].split(',')]; T=float(sys.argv[3]); order=sys.argv[4] if len(sys.argv)>4 else 'gf'*N
freeout=len(sys.argv)>5 and sys.argv[5]=='free'
K=len(order); D=2+K  # basis e,d,then subgradient of call i (S or R, shifted)
sg=np.array([1. if c=='g' else -1. for c in order]) # S=s-u*: +1 ; R=r+u*: -1 ; c0+sum sg_i c_i=0
ng=[i for i in range(K) if order[i]=='g']; nf=[i for i in range(K) if order[i]=='f']
ncoef=K*(K+1)//2+(K if freeout else 0)
def pairs(idx):
    pts=idx+[-1]; return [(i,j) for i in pts for j in pts if i!=j]
Pg,Pf=pairs(ng),pairs(nf); nl=len(Pg)+len(Pf)
tri=np.tril_indices(D); nL=len(tri[0])
def pts(c):
    rows=[];k=0
    for i in range(K+(1 if freeout else 0)):
        m=min(i+1,K); cc=c[k:k+m];k+=m
        r=jnp.zeros(D).at[0].set(1.).at[2:2+m].set(cc).at[1].set(-jnp.dot(cc,sg[:m]))
        rows.append(r)
    return jnp.stack(rows)
def sym(a,b): return (jnp.outer(a,b)+jnp.outer(b,a))/2
I=jnp.eye(D)
def split(z):
    c=z[:ncoef]; l=z[ncoef:ncoef+nl]; L=jnp.zeros((D,D)).at[tri].set(z[ncoef+nl:ncoef+nl+nL]); return c,l,L,z[-1]
def eq(z,mu):
    c,l,L,t=split(z); X=pts(c); Z=jnp.zeros(D); out=X[-1]
    M=t*(sym(I[0],I[0])+sym(I[1],I[1]))-sym(out,out); res=[]
    k=0
    for P,m,idx in((Pg,mu,ng),(Pf,0.,nf)):
        bal={i:0. for i in idx}
        for(i,j) in P:
            # h_j>=h_i+<s_i,x_j-x_i>+m/2|x_j-x_i|^2 ; multiplier l
            xi=X[i] if i>=0 else Z; xj=X[j] if j>=0 else Z; si=I[2+i] if i>=0 else Z
            M=M+l[k]*(sym(si,xj-xi)+m/2*sym(xj-xi,xj-xi))
            if i>=0: bal[i]=bal[i]+l[k]
            if j>=0: bal[j]=bal[j]-l[k]
            k+=1
        res+=[bal[i] for i in idx]
    R=M-L@L.T
    return jnp.concatenate([R[tri],jnp.array(res)])
eqj=jax.jit(eq); J=jax.jit(jax.jacfwd(eq)); n=ncoef+nl+nL+1
obj=np.zeros(n);obj[-1]=1
def run(mu,z0):
    bl=[(-50,50)]*ncoef+[(0,None)]*nl+[(None,None)]*nL+[(0,2)]
    return minimize(lambda z:z[-1],z0,jac=lambda z:obj,bounds=bl,method='SLSQP',constraints=dict(type='eq',fun=lambda z:np.array(eqj(z,mu)),jac=lambda z:np.array(J(z,mu))),options=dict(maxiter=1500,ftol=1e-13))
if __name__=='__main__':
    rng=np.random.default_rng(1)
    for mu in mus:
        best=9;bz=None;t0=time.time();cnt=0
        while time.time()-t0<T:
            z0=np.concatenate([rng.normal(size=ncoef)*.5-.3,rng.exponential(size=nl),rng.normal(size=nL)*.3,[1.]])
            try:r=run(mu,z0)
            except Exception as ex: continue
            cnt+=1
            v=np.abs(eqj(r.x,mu)).max()
            if v<1e-8 and r.fun<best-1e-12: best=r.fun;bz=r.x
        NN=K//2
        print(mu,order,'best %.9f  1/best-1 %.9f FDR %.7f LB %.7f runs %d'%(best,1/best-1,1/(1+4*NN*NN*mu*mu),1/(1+2*NN*mu)**2,cnt),flush=True)
        if bz is not None:
            c,l,L,t=split(bz); print(np.round(np.array(pts(c)),5)); print('lam',dict(zip([('g',)+p for p in Pg]+[('f',)+p for p in Pf],np.round(np.array(l),5).tolist())))
