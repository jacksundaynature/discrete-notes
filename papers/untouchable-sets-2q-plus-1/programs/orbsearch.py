"""Untouchable sets (no tangent line) of a given size in PG(2,q), q prime, that are unions of orbits of a group G<PGL(3,q).
usage: orbsearch.py q size genspec [time_limit] ; genspec examples:
  mono:m:S3   diag(H,H,H) x| S3, H = subgroup of index m in F_q^*
  mono:m:C3   diag(H,H,H) x| <cyclic shift>
  mat:a,b,c,d,e,f,g,h,i;...   explicit generators (row-major)
Solves the 0/1 problem with scipy milp (HiGHS). Prints all orbit sizes and a solution if found."""
import sys,itertools,time
import numpy as np
from scipy.optimize import milp,LinearConstraint,Bounds
q=int(sys.argv[1]);n=int(sys.argv[2]);spec=sys.argv[3];TL=float(sys.argv[4]) if len(sys.argv)>4 else 60
def norm(v):
    v=[x%q for x in v]
    for x in v:
        if x:
            s=pow(x,q-2,q);return tuple(y*s%q for y in v)
P=[(0,0,1)]+[(0,1,a) for a in range(q)]+[(1,a,b) for a in range(q) for b in range(q)]
idx={p:i for i,p in enumerate(P)};N=len(P)
def gens():
    if spec.startswith('mono'):
        _,m,t=spec.split(':');m=int(m)
        g=next(x for x in range(2,q) if all(pow(x,(q-1)//r,q)!=1 for r in range(2,q) if (q-1)%r==0 and all(r%s for s in range(2,r))))
        h=pow(g,m,q);G=[[h,0,0,0,1,0,0,0,1],[1,0,0,0,h,0,0,0,1],[0,1,0,0,0,1,1,0,0]]
        if t=='S3':G.append([0,1,0,1,0,0,0,0,1])
        return G
    if spec.startswith('dih'):   # dih:o  : <diag(1,a,a^2), (x<->z)>, a of order o (dihedral group preserving the conic xz=y^2)
        o=int(spec.split(':')[1]);g=next(x for x in range(2,q) if all(pow(x,(q-1)//r,q)!=1 for r in range(2,q) if (q-1)%r==0 and all(r%s for s in range(2,r))))
        a=pow(g,(q-1)//o,q);G=[[1,0,0,0,a,0,0,0,a*a%q]]
        if not spec.endswith(':c'):G.append([0,0,1,0,1,0,1,0,0])
        return G
    if spec.startswith('p2') or spec.startswith('sing'):
        import random;random.seed(1);o=int(spec.split(':')[1])
        def pord(M,k):  # projective order of kxk matrix (flattened)
            I=M[:];n=1
            while True:
                sc=all((I[i*k+j]==0) if i!=j else (I[i*k+i]==I[0] and I[0]) for i in range(k) for j in range(k))
                if sc or n>q**3:return n
                I=[sum(I[i*k+l]*M[l*k+j] for l in range(k))%q for i in range(k) for j in range(k)];n+=1
        def mul(A,B,k):return [sum(A[i*k+l]*B[l*k+j] for l in range(k))%q for i in range(k) for j in range(k)]
        if spec.startswith('sing'):
            while True:
                c=[random.randrange(q) for _ in range(3)];M=[0,0,c[0],1,0,c[1],0,1,c[2]]
                n=pord(M,3)
                if n==q*q+q+1:break
            P_=M[:]
            for _ in range(n//o-1):P_=mul(P_,M,3)
            return [P_]
        def to3(m):
            a,b,c,d=m;return [a*a%q,2*a*b%q,b*b%q,a*c%q,(a*d+b*c)%q,b*d%q,c*c%q,2*c*d%q,d*d%q]
        while True:
            m=[random.randrange(q) for _ in range(4)]
            if (m[0]*m[3]-m[1]*m[2])%q and pord(m,2)==o:break
        G=[to3(m)]
        if spec.endswith('dih'):
            mi=m[:]
            for _ in range(o-2):mi=mul(mi,m,2)
            for s_ in itertools.product(range(q),repeat=4):
                s_=list(s_)
                if (s_[0]*s_[3]-s_[1]*s_[2])%q==0 or pord(s_,2)!=2:continue
                t=mul(mul(s_,m,2),s_,2)
                if all((t[i]*mi[j]-t[j]*mi[i])%q==0 for i in range(4) for j in range(4)):G.append(to3(s_));break
        return G
    return [[int(x) for x in s.split(',')] for s in spec[4:].split(';')]
G=gens()
def act(M,p):return norm([sum(M[3*i+j]*p[j] for j in range(3)) for i in range(3)])
def actl(M,l):  # lines transform by inverse transpose: use l -> l*M^{-1}; compute by brute: image of two points
    pts=[p for p in P if sum(a*b for a,b in zip(p,l))%q==0][:2]
    a,b=act(M,pts[0]),act(M,pts[1])
    return norm([a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]])
def orbits(X,f):
    seen={};O=[]
    for x in X:
        if x in seen:continue
        o=[x];seen[x]=len(O);k=0
        while k<len(o):
            for M in G:
                y=f(M,o[k])
                if y not in seen:seen[y]=len(O);o.append(y)
            k+=1
        O.append(o)
    return O,seen
PO,pid=orbits(P,act);LO,_=orbits(P,actl)
sizes=[len(o) for o in PO]
print(f"q={q} n={n} G={spec} point orbits {len(PO)} sizes {sorted(sizes)}; line orbits {len(LO)}",flush=True)
k=len(PO);L=len(LO)
A=np.zeros((L,k))
for j,lo in enumerate(LO):
    l=lo[0]
    for p in P:
        if sum(a*b for a,b in zip(p,l))%q==0:A[j,pid[p]]+=1
# vars x(k) y(L): c=A x ; c - 2y >= 0 ; c - (q+1) y <= 0
Mx=np.hstack([A,-2*np.eye(L)]);My=np.hstack([A,-(q+1)*np.eye(L)])
sz=np.hstack([np.array(sizes,float),np.zeros(L)])
t0=time.time()
r=milp(np.zeros(k+L),constraints=[LinearConstraint(Mx,0,np.inf),LinearConstraint(My,-np.inf,0),LinearConstraint(sz,n,n)],integrality=np.ones(k+L),bounds=Bounds(0,1),options=dict(time_limit=TL))
print("status",r.status,r.message,f"{time.time()-t0:.1f}s",flush=True)
if r.status==0:
    S=[p for i,o in enumerate(PO) if r.x[i]>.5 for p in o]
    bad=sum(1 for l in P if sum(1 for p in S if sum(a*b for a,b in zip(p,l))%q==0)==1)
    print("FOUND size",len(S),"tangent lines",bad)
    print("SET"," ".join(",".join(map(str,p)) for p in S))
