"""Second, independent check (different algorithm: integer programming with HiGHS) of:
   in PG(2,q) there is no set S of size 2q+1 without tangent lines that contains the conic C: xz = y^2.
usage: conic_milp.py q [fix]   (fix=1: additionally require that the exterior point (0,1,0) is in S; justified by Lemma in the paper)
Field: q prime, or q=9 (F_3[i], i^2=-1). Constraint per line l: c_l = |S cap l| is 0 or >= 2."""
import sys,time
import numpy as np
from scipy.optimize import milp,LinearConstraint,Bounds
q=int(sys.argv[1]);fix=len(sys.argv)>2 and sys.argv[2]=='1'
if q==9:
    E=[(a,b) for a in range(3) for b in range(3)]
    add=lambda u,v:((u[0]+v[0])%3,(u[1]+v[1])%3);mul=lambda u,v:((u[0]*v[0]-u[1]*v[1])%3,(u[0]*v[1]+u[1]*v[0])%3)
    zero=(0,0);one=(1,0)
else:
    E=list(range(q));add=lambda u,v:(u+v)%q;mul=lambda u,v:u*v%q;zero=0;one=1
nz=[e for e in E if e!=zero]
P=[(zero,zero,one)]+[(zero,one,a) for a in E]+[(one,a,b) for a in E for b in E]
dot=lambda p,l:add(add(mul(p[0],l[0]),mul(p[1],l[1])),mul(p[2],l[2]))
inc=[[j for j,p in enumerate(P) if dot(p,l)==zero] for l in P]
assert all(len(x)==q+1 for x in inc)
C=[j for j,p in enumerate(P) if mul(p[0],p[2])==mul(p[1],p[1])];assert len(C)==q+1
N=len(P);
# variables: x_p (points), y_l (line meets S in >=2)
A1=np.zeros((N,2*N));A2=np.zeros((N,2*N))
for l in range(N):
    for j in inc[l]:A1[l,j]=1;A2[l,j]=1
    A1[l,N+l]=-2;A2[l,N+l]=-(q+1)
lb=np.zeros(2*N);ub=np.ones(2*N)
for j in C:lb[j]=1
y0=P.index((zero,one,zero))
assert y0 not in C
if fix:lb[y0]=1
size=np.concatenate([np.ones(N),np.zeros(N)])
t=time.time()
r=milp(np.zeros(2*N),constraints=[LinearConstraint(A1,0,np.inf),LinearConstraint(A2,-np.inf,0),LinearConstraint(size,2*q+1,2*q+1)],integrality=np.ones(2*N),bounds=Bounds(lb,ub),options=dict(time_limit=float(sys.argv[3]) if len(sys.argv)>3 else 3600))
print(f"q={q} fix={fix} status={r.status} ({r.message}) time={time.time()-t:.1f}s")
if r.status==0:
    S=[j for j in range(N) if r.x[j]>.5];print("solution:",[P[j] for j in S if j not in C])
