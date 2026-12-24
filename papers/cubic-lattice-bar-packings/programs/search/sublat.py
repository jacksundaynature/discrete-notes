"""exact, all sublattices of index n (up to signed permutations of the axes) with NON-cyclic quotient (mode nc) or all (mode all): maximal packings with density < P/Q.
usage: sublat.py mode m n0 n1 P Q SEC OUT"""
import sys,time,itertools,numpy as np
from math import gcd
from scipy.optimize import milp,LinearConstraint,Bounds
from scipy.sparse import csr_matrix
def hnf(R):
    """lower form rows (d1,0,0),(r,d2,0),(p,q,d3), 0<=r,p<d1, 0<=q<d2"""
    R=[list(x) for x in R];out=[]
    for c in (2,1,0):
        while True:
            nz=[x for x in R if x[c]]
            if len(nz)==1:break
            v=min(nz,key=lambda x:abs(x[c]))
            for x in R:
                if x is not v and x[c]:
                    q=x[c]//v[c]
                    for t in range(3):x[t]-=q*v[t]
        v=nz[0];R=[x for x in R if x is not v]
        if v[c]<0:v=[-t for t in v]
        out.append(v)
    g3,g2,g1=out
    q=g2[0]//g1[0];g2[0]-=q*g1[0]
    q=g3[1]//g2[1];g3=[x-q*y for x,y in zip(g3,g2)];g3[0]%=g1[0]
    return (g1[0],g2[0],g2[1],*g3)
SP=[(p,s) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)]
def lattices(n,mode):
    seen=set()
    for d1 in range(1,n+1):
        if n%d1:continue
        for d2 in range(1,n//d1+1):
            if n//d1%d2:continue
            d3=n//d1//d2
            for r in range(d1):
                for p in range(d1):
                    for q in range(d2):
                        L=(d1,r,d2,p,q,d3)
                        if L in seen:continue
                        G=[(d1,0,0),(r,d2,0),(p,q,d3)]
                        for pm,s in SP:seen.add(hnf([[s[t]*g[pm[t]] for t in range(3)] for g in G]))
                        assert L in seen
                        mi=0
                        for a,b in itertools.combinations(G,2):
                            for i,j in ((0,1),(0,2),(1,2)):mi=gcd(mi,a[i]*b[j]-a[j]*b[i])
                        if mode=='all' or mi>1:yield L
def steps(L):
    d1,r,d2,p,q,d3=L
    def idn(x,y,z):
        if z==d3:z=0;x-=p;y-=q
        if y<0:y+=d2;x+=r
        if y>=d2:y-=d2;x-=r
        return x%d1+d1*(y+d2*z)
    N=[np.zeros(d1*d2*d3,int) for _ in range(3)]
    for z in range(d3):
        for y in range(d2):
            for x in range(d1):
                c=x+d1*(y+d2*z);N[0][c]=idn(x+1,y,z);N[1][c]=idn(x,y+1,z);N[2][c]=idn(x,y,z+1)
    return N
def solve(L,m,k,tl):
    N=steps(L);n=len(N[0]);assert all(sorted(x)==list(range(n)) for x in N) and all((N[i][N[j]]==N[j][N[i]]).all() for i in range(3) for j in range(3))
    P=[]
    for i in range(3):
        for s in range(n):
            b=[s]
            for _ in range(m-1):b.append(int(N[i][b[-1]]))
            if len(set(b))<m:return 'short',None
            P.append(b)
    cov=[[] for _ in range(n)]
    for i,b in enumerate(P):
        for c in b:cov[c].append(i)
    r=[];c=[];lo=[];hi=[];q=0
    for x in range(n):r+=[q]*len(cov[x]);c+=cov[x];lo.append(0);hi.append(1);q+=1
    for b in P:
        S={i for x in b for i in cov[x]};r+=[q]*len(S);c+=list(S);lo.append(1);hi.append(np.inf);q+=1
    r+=[q]*len(P);c+=range(len(P));lo.append(0);hi.append(k);q+=1
    z=milp(np.ones(len(P)),constraints=LinearConstraint(csr_matrix((np.ones(len(r)),(r,c)),shape=(q,len(P))),lo,hi),integrality=np.ones(len(P)),bounds=Bounds(0,1),options=dict(time_limit=tl))
    if z.x is None:return z.status,None
    B=[P[i] for i in range(len(P)) if z.x[i]>.5];o=[x for b in B for x in b];assert len(set(o))==len(o) and all(set(b)&set(o) for b in P)
    return z.status,B
if __name__=='__main__':
    mode=sys.argv[1];m,n0,n1,p,q=map(int,sys.argv[2:7]);tl=float(sys.argv[7]);f=open(sys.argv[8],'a')
    for n in range(n0,n1+1):
        k=(p*n-1)//(q*m);k0=k;t0=time.time();cnt=sh=to=0;best=None
        for L in lattices(n,mode):
            s,B=solve(L,m,k,tl);cnt+=1
            if s=='short':sh+=1;continue
            if s==1:to+=1
            elif B is None and s!=2:print('unexpected',s,L,file=f)
            if B:best=(len(B),L,B);k=len(B)-1
        if cnt:print('mode',mode,'m',m,'n',n,'kmax',k0,'lattices',cnt,'short',sh,'timeouts',to,'best',best,'t',round(time.time()-t0),file=f,flush=True)
