"""Error-detecting identifying codes (Jean-Seo: every vertex >=2-dominated, every pair 2#-distinguished) on periodic quotients of the four grids; HiGHS ILP.
Vertices of the grid: (x,y,c), c=0..q-1.  Everything is computed in the infinite grid and then reduced mod the lattice (multiplicities kept).
usage: det.py GRID n0 n1 P Q SEC OUT    looks, for every sublattice of index n (n translations classes), for density < P/Q (then < best)."""
import sys,time,numpy as np
from scipy.optimize import milp,LinearConstraint,Bounds
from scipy.sparse import csr_matrix
def grid(G):
    """returns q and closed neighbourhoods of the q base vertices"""
    if G=='SQR':d=[(1,0),(0,1),(-1,0),(0,-1)]
    if G=='TRI':d=[(1,0),(0,1),(-1,0),(0,-1),(1,-1),(-1,1)]
    if G=='KNG':d=[(a,b) for a in (-1,0,1) for b in (-1,0,1) if a or b]
    if G=='HEX':return 2,[[(0,0,0),(0,0,1),(-1,0,1),(0,-1,1)],[(0,0,1),(0,0,0),(1,0,0),(0,1,0)]]
    return 1,[[(0,0,0)]+[(a,b,0) for a,b in d]]
def constraints(G):
    """list of (A,B): A alone: sum>=2 ; (A,B): sum_A>=2 or sum_B>=2.  one representative per translation class"""
    q,N=grid(G);nb=lambda v:{(v[0]+a,v[1]+b,c) for a,b,c in N[v[2]]}
    out=[(sorted(nb((0,0,c))),None) for c in range(q)];seen=set()
    for c in range(q):
        u=(0,0,c);Nu=nb(u)
        for w in {x for y in Nu for x in nb(y)}-{u}:
            Nw=nb(w);A=sorted(Nu-Nw);B=sorted(Nw-Nu)
            if w[2]<c or (w[2]==c and w<u):continue
            out.append((A,B))
    return q,out
def hnfs(n,G):
    """sublattices of Z^2 of index n, up to the grid's point symmetries that act on Z^2"""
    T={'SQR':[(0,-1,1,0),(1,0,0,-1)],'KNG':[(0,-1,1,0),(1,0,0,-1)],'TRI':[(0,-1,1,1),(0,1,1,0)],'HEX':[(0,1,1,0),(0,-1,1,-1)]}[G]
    seen=set()
    def nf(u,v):
        u=list(u);v=list(v)
        while u[1]:
            k=v[1]//u[1];v=[v[0]-k*u[0],v[1]-k*u[1]];u,v=v,u
        if v[1]<0:v=[-v[0],-v[1]]
        a=abs(u[0]);return a,v[0]%a,v[1]
    for a in range(1,n+1):
        if n%a:continue
        for b in range(a):
            L=(a,b,n//a)
            if L in seen:continue
            st=[L];seen.add(L)
            while st:
                A,B,C=st.pop()
                for p,q,r,s in T:
                    m=nf((p*A,r*A),(p*B+q*C,r*B+s*C))
                    if m not in seen:seen.add(m);st.append(m)
            yield L
def solve(q,cons,L,kmax,tl):
    a,b,c=L;n=a*c;ix=lambda v:((v[0]-(v[1]//c)*b)%a+a*(v[1]%c))*q+v[2]
    r=[];co=[];va=[];lo=[];row=0;nv=n*q
    for ty,(A,B) in enumerate(cons):
        for y in range(c):
            for x in range(a):
                sh=lambda v:ix((v[0]+x,v[1]+y,v[2]))
                if B is None:
                    for v in A:r.append(row);co.append(sh(v));va.append(1)
                    lo.append(2);row+=1
                else:
                    if len(A)<2 and len(B)<2:return 'impossible',None
                    z=nv;nv+=1     # z=1: A side, z=0: B side
                    for v in A:r.append(row);co.append(sh(v));va.append(1)
                    r.append(row);co.append(z);va.append(-2);lo.append(0);row+=1
                    for v in B:r.append(row);co.append(sh(v));va.append(1)
                    r.append(row);co.append(z);va.append(2);lo.append(2);row+=1
    for i in range(n*q):r.append(row);co.append(i);va.append(-1)
    lo.append(-kmax);row+=1
    M=csr_matrix((va,(r,co)),shape=(row,nv));obj=np.zeros(nv);obj[:n*q]=1
    z=milp(obj,constraints=LinearConstraint(M,lo,np.inf),integrality=np.ones(nv),bounds=Bounds(0,1),options=dict(time_limit=tl))
    if z.x is None:return z.status,None
    S={i for i in range(n*q) if z.x[i]>.5}
    for A,B in cons:      # check from the definition
        for y in range(c):
            for x in range(a):
                f=lambda X:sum(ix((v[0]+x,v[1]+y,v[2])) in S for v in X)
                assert f(A)>=2 or (B is not None and f(B)>=2)
    return z.status,S
def show(q,L,S,W=24,H=12):
    a,b,c=L
    return '\n'.join('   '+' '.join(''.join('#' if ((x-(y//c)*b)%a+a*(y%c))*q+t in S else '.' for t in range(q)) for x in range(W)) for y in range(H))
if __name__=='__main__':
    G=sys.argv[1];n0,n1,P,Q=map(int,sys.argv[2:6]);tl=float(sys.argv[6]);f=open(sys.argv[7],'a');q,cons=constraints(G);t00=time.time()
    for n in range(n0,n1+1):
        k=(P*n*q-1)//Q;t0=time.time();cnt=to=0;found=None
        for L in hnfs(n,G):
            s,S=solve(q,cons,L,k,tl);cnt+=1;to+=(s==1)
            if S is not None:found=(len(S),L);k=len(S)-1;bS=S
        print(G,'n',n,'lattices',cnt,'timeouts',to,'best',f'{found[0]}/{n*q} = {found[0]/n/q:.5f} {found[1]}' if found else None,'t',round(time.time()-t0,1),file=f,flush=True)
        if found and found[0]*Q<P*n*q:
            P,Q=found[0],n*q;print('RECORD',G,f'{P}/{Q}',found[1],sorted(bS),file=f);print(show(q,found[1],bS),file=f,flush=True)
