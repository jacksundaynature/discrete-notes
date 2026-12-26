"""Checks for the flow argument. Exact parts with fractions/sympy, simulation with numpy."""
from fractions import Fraction as Fr
import itertools, random, sympy as sp, numpy as np
random.seed(1); R=lambda:Fr(random.randint(1,30),random.randint(1,30))
def norm(v): s=sum(v); return [x/s for x in v]
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def Gmix(A,mu): q=len(A[0]); return [sum(mu[i][j]*r[i]*r[j] for i in range(q) for j in range(q)) for r in A]
def T(mu,L1,L2):
    q=len(mu)
    return norm([sum(mu[i][j]*L1[j] for j in range(q)) for i in range(q)]), norm([sum(mu[i][j]*L2[i] for i in range(q)) for j in range(q)])
# 1 lift invariance and exact step formula
bad=0
for _ in range(300):
    q=random.choice([2,3,4]); A=[[R() for _ in range(q)] for _ in range(random.randint(2,5))]
    u=norm([R() for _ in range(q)]); v=norm([R() for _ in range(q)]); w=[R() for _ in range(q)]; a=random.randrange(q)
    e=Fr(1,10**6)
    M=[[ (w[j] if i==a else 0)-(w[i] if j==a else 0) for j in range(q)] for i in range(q)]
    mu=[[u[i]*v[j]+e*M[i][j] for j in range(q)] for i in range(q)]
    assert min(map(min,mu))>0
    if Gmix(A,mu)!=[dot(r,u)*dot(r,v) for r in A]: bad+=1
    L1=[R() for _ in range(q)];L2=[R() for _ in range(q)]
    u1,v1=T(mu,L1,L2)
    c1=sum(M[i][j]*L1[j] for i in range(q) for j in range(q)); c2=sum(M[i][j]*L2[i] for i in range(q) for j in range(q))
    for i in range(q):
        n=sum(M[i][j]*L1[j] for j in range(q)); 
        if u1[i]-u[i]!=e*(n-u[i]*c1)/(dot(v,L1)+e*c1): bad+=1
        n=sum(M[j][i]*L2[j] for j in range(q))
        if v1[i]-v[i]!=e*(n-v[i]*c2)/(dot(u,L2)+e*c2): bad+=1
print("1 lifts/steps bad",bad)
# 2 stationarity: control with <=2 classes and fields (Lam1=S, Lam2=R); and failure for 3 classes
def derivs(A,u,v,P,Q):
    """d log G_x for M_ab, given P=E L1/(v.L1), Q=E L2/(u.L2); spread over rows"""
    q=len(u); out=[]
    for a,b in itertools.combinations(range(q),2):
        n1=P[b]*1-P[a]*1; n2=Q[a]-Q[b]
        L=[]
        for x in A: L.append((x[a]*P[b]-x[b]*P[a])/dot(x,u)+(x[b]*Q[a]-x[a]*Q[b])/dot(x,v))
        out+= [l-L[0] for l in L]
    return out
ok=nz=0
for _ in range(200):
    q=random.choice([2,3,4]); X=[R() for _ in range(q)];Y=[R() for _ in range(q)]
    A=[[c*t for t in random.choice([X,Y])] for c in [R() for _ in range(5)]]
    u=norm([R() for _ in range(q)]); v=norm([R() for _ in range(q)])
    # i=1: Lam on position 2 = one row, i=2: Lam on position 1 = other row
    P=[t/dot(v,Y) for t in Y];Q=[t/dot(u,X) for t in X]
    ok+= all(z==0 for z in derivs(A,u,v,P,Q))
    Z=[R() for _ in range(q)] if q>2 else [R(),R()]
    nz+= any(z!=0 for z in derivs([X,Y,Z],u,v,P,Q))
print("2 two classes stationary",ok,"/200; third class moves",nz,"/200")
# 3 linear system for one row triple at several u1 with common u2: P common, Q free
def solv(rows,q,nu):
    v=[Fr(x) for x in norm([R() for _ in range(q)])]; nQ=nu
    # unknown: P(q), for each u: Q(q), K(pairs)
    pairs=list(itertools.combinations(range(q),2)); N=q+nu*(q+len(pairs)); eq=[]
    r=[0]*(N+1); 
    for i in range(q): r[i]=v[i]
    r[N]=1; eq.append(r)
    for k in range(nu):
        u=norm([R() for _ in range(q)]); o=q+k*(q+len(pairs))
        r=[0]*(N+1)
        for i in range(q): r[o+i]=u[i]
        r[N]=1; eq.append(r)
        for pi,(a,b) in enumerate(pairs):
            for x in rows:
                r=[0]*(N+1); X=dot(x,u);Y=dot(x,v)
                r[b]+=x[a]/X; r[a]-=x[b]/X; r[o+a]+=x[b]/Y; r[o+b]-=x[a]/Y; r[o+q+pi]=-1; eq.append(r)
    M=sp.Matrix([[sp.Rational(Fr(t).numerator,Fr(t).denominator) for t in r] for r in eq])
    return M[:,:N].rank(), M.rank()
for q in (2,3):
  for name,mk in [("3 generic rows",lambda:[[R() for _ in range(q)] for _ in range(3)]),("2 classes",lambda:(lambda X,Y:[X,Y,[2*t for t in Y]])([R() for _ in range(q)],[R() for _ in range(q)]))]:
    res=[solv(mk(),q,3) for _ in range(6)]
    print("3 q",q,name,"consistent:",[a==b for a,b in res])
# exceptional matrix (1,1,1),(1,1,1/2),(2,1,1) and Potts
for rows in ([[1,1,1],[1,1,Fr(1,2)],[2,1,1]],[[Fr(1,2),1,1],[1,Fr(1,2),1],[1,1,Fr(1,2)]],[[3,1,1],[1,3,1],[1,1,3]]):
    rows=[[Fr(t) for t in r] for r in rows]; print("3 fixed",[(a==b) for a,b in [solv(rows,3,3)]])
# 4 elimination identity
k,P,rho,th,tp,K,Q,r1,r2,r3=sp.symbols('k P rho th tp K Q r1 r2 r3')
pol=sp.Poly(sp.expand((k+rho*P)*rho*(tp*rho-1)-(K*rho-Q)*(rho-th)),rho)
print("4 lead",pol.coeff_monomial(rho**3)," const",pol.coeff_monomial(1))
# 5 simulation, Potts q=3,d=2, logkappa heavy tailed (Cauchy*4), 2-letter lift
def step(p1,p2,e,k1,k2): 
    return p1+e*(k1*(1-p1)+p1)/(p2+k1*(1-p2)+e*(k1-1)), p2-e*(k2*(1-p2)+p2)/(p1+k2*(1-p1)-e*(k2-1))
def F(p1,p2,b):
    s=1-b; g=np.array([(1-s*p1)*(1-s*p2),(1-s*(1-p1))*(1-s*(1-p2)),np.ones_like(p1)]); return g/g.sum(0)
rng=np.random.default_rng(5); t=0.1
for b in (0.,0.5,2.):
  for e in (1e-2,1e-3,1e-4):
    n=4000; p1=np.full(n,.6);p2=np.full(n,.3)
    for _ in range(round(t/e)):
        k1=np.exp(np.clip(4*rng.standard_cauchy(n),-300,300));k2=np.exp(np.clip(4*rng.standard_cauchy(n),-300,300)); p1,p2=step(p1,p2,e,k1,k2)
    Z=F(p1,p2,b); y=F(np.array([p1.mean()]),np.array([p2.mean()]),b); x=F(np.array([.6]),np.array([.3]),b)
    print("5 beta",b,"eps",e,"|x-y|",round(float(np.abs(x-y).sum()),5),"E|X_n-y|",round(float(np.abs(Z-y).sum(0).mean()),5))
