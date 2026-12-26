"""Floating-point reachability by multistart SLSQP. Independent of the proofs; diagnostics only."""
import os
os.environ["OMP_NUM_THREADS"]=os.environ["VECLIB_MAXIMUM_THREADS"]="1"
import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(20261226)
def F(U,s):
    G=np.prod(1-s*U,axis=0); return G/G.sum()
def best(p,d,s,starts,tol=1e-7):
    q=len(p); b=9
    cons=[{'type':'eq','fun':lambda x,i=i:x[i*q:(i+1)*q].sum()-1} for i in range(d)]
    for _ in range(starts):
        x0=rng.dirichlet(np.ones(q)*rng.choice([.2,1,3]),d).ravel()
        r=minimize(lambda x:1e2*np.sum((F(x.reshape(d,q),s)-p)**2),x0,method='SLSQP',bounds=[(0,1)]*(d*q),constraints=cons,options={'maxiter':400,'ftol':1e-16})
        U=np.clip(r.x.reshape(d,q),0,1); U/=U.sum(1,keepdims=True)
        b=min(b,np.linalg.norm(F(U,s)-p))
        if b<tol:break
    return b
def Fw(w,q,s):
    U=np.eye(q)[list(w)]; g=np.prod(1-s*U,axis=0); return g
print("q=3: random points of the hull (expect ~0)")
for d in (2,3,4,5):
    for beta in (.1,.5,.9):
        m=0
        for _ in range(12):
            W=[rng.integers(0,3,d) for _ in range(rng.integers(2,5))]
            g=sum(c*Fw(w,3,1-beta) for c,w in zip(rng.dirichlet(np.ones(len(W))*.5),W)); m=max(m,best(g/g.sum(),d,1-beta,40))
        print(d,beta,"max residual %.1e"%m,flush=True)
print("q>=4: centre of the triangle face (expect bounded away from 0); control = point on an edge of the face (expect ~0)")
for q,d in ((4,2),(4,3),(4,4),(5,2),(5,3)):
    for beta in (0.,.1,.5,.9):
        if beta==0 and d>q-2: continue
        s=1-beta
        base=[1]*(d-2) if beta>0 else list(range(4,4+d-2))
        gs=[Fw(base+list(t),q,s) for t in ((1,2),(1,3),(2,3))]
        c=sum(gs)/3; e=(gs[0]+gs[1])/2
        print(q,d,beta,"diameter %.1e"%np.linalg.norm(gs[0]/gs[0].sum()-gs[1]/gs[1].sum()),"centre %.2e"%best(c/c.sum(),d,s,40),"edge %.1e"%best(e/e.sum(),d,s,40),flush=True)
print("beta=0, d>=q-1: explicit construction, max error over random targets")
for q,d in ((3,2),(4,3),(4,5),(5,4),(6,9)):
    err=0
    for _ in range(300):
        p=rng.dirichlet(np.ones(q)*.5); n=d-q+2
        ex=np.array([1/n]+[1]*(q-2)); T=1/p[:-1].max()
        h=lambda t:(1-min(t*p[0],1)**(1/n))**n*np.prod(1-np.minimum(t*p[1:-1],1))-t*p[-1]
        lo,hi=0.,T
        for _ in range(200):
            m=(lo+hi)/2
            if h(m)>0: lo=m
            else: hi=m
        t=(lo+hi)/2; a=1-np.minimum(t*p[:-1],1)**ex
        U=np.zeros((d,q))
        for i in range(d):
            j=0 if i<n else i-n+1
            U[i,j]=a[j]; U[i,-1]=1-a[j]
        err=max(err,np.abs(F(U,1.)-p).max())
    print(q,d,"%.1e"%err)
