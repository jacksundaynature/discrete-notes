"""polish of the continuum planar problem: sequential LP.  Variables: segment positions and lattice (a,0),(b,c).  Every critical chord <=1, blockers stay blocking,
maximise area.  Reported rho = N*max(1,M)^2/area with M recomputed from scratch.  usage: slp.py N rhoStart SEC seed OUT"""
import sys,os,re,subprocess,time,numpy as np
from scipy.optimize import linprog
D=np.array([[1.,0],[0,1.],[1.,1.]]);cr=lambda p,q:p[...,0]*q[...,1]-p[...,1]*q[...,0];CAP=3.
def chords(dirs,X,lat,lin=False):
    """list of (length, coefficient row, const, [blocker rows]) ; variables v=(x1,y1,..,xN,yN,a,b,c)"""
    N=len(dirs);a,b,c=lat;R=CAP+1.05;lo=X.min(0)-R;hi=X.max(0)+1+R
    K=[];IJ=[]
    for k in range(N):
        for j in range(int(np.ceil((lo[1]-1-X[k,1])/c)),int(np.floor((hi[1]-X[k,1])/c))+1):
            x=X[k,0]+j*b
            for i in range(int(np.ceil((lo[0]-1-x)/a)),int(np.floor((hi[0]-x)/a))+1):K.append(k);IJ.append((i,j))
    K=np.array(K);IJ=np.array(IJ,float);P=X[K]+np.stack([IJ[:,0]*a+IJ[:,1]*b,IJ[:,1]*c],1);dk=dirs[K];e=1e-8;out=[]
    def rowpos(q):   # position of copy q as linear map: returns 2 x (2N+3)
        A=np.zeros((2,2*N+3));A[0,2*K[q]]=1;A[1,2*K[q]+1]=1;A[0,2*N]=IJ[q,0];A[0,2*N+1]=IJ[q,1];A[1,2*N+2]=IJ[q,1];return A
    def crL(A,w): return A[0]*w[1]-A[1]*w[0]
    def shoot(p,d,Ap,skip):
        """first hits forward/back from p in direction d; Ap: linear map of base point (without the eps)"""
        m=dk!=d;m[list(skip)]=False;idx=np.nonzero(m)[0];w=P[idx]-p;E=D[dk[idx]];DD=cr(D[d],E);r=cr(w,E)/DD;u=cr(w,D[d])/DD
        ok=(u>=0)&(u<=1);res=[]
        for s in (1,-1):
            t=np.nonzero(ok&(s*r>=-1e-7 if s>0 else r<-1e-7))[0]
            if not len(t):res.append((CAP,None));continue
            z=t[np.argmin(s*r[t])];res.append((s*r[z],(idx[z],s,DD[z])))
        return res
    def lin_len(h,d,Ap,cst):
        q,s,DD=h;A=rowpos(q);Et=D[dk[q]];r=s*crL(A-Ap,Et)/DD;r0=-s*cr(cst,Et)/DD;u=crL(A-Ap,D[d])/DD;u0=-cr(cst,D[d])/DD;return r,r0,u,u0
    def add(hits,d,Ap,cst,joint):
        parts=[hits] if joint else [[h] for h in hits]
        for prt in parts:
            L=sum(h[0] for h in prt)
            if not lin or any(h[1] is None for h in prt):out.append((L,None,0,[]));continue
            z=[lin_len(h[1],d,Ap,cst) for h in prt];out.append((L,sum(q[0] for q in z),sum(q[1] for q in z),[(q[2],q[3]) for q in z]))
    base=[int(np.nonzero((K==k)&(IJ==0).all(1))[0][0]) for k in range(N)]
    for k in range(N):
        s=dirs[k];As=rowpos(base[k])
        for end in (0,1):
            cst=end*D[s];o=1 if end else -1
            for d in range(3):
                if d==s:continue
                add(shoot(X[k]+cst+o*e*D[s],d,As,[base[k]]),d,As,cst,True)
                add(shoot(X[k]+cst-o*e*D[s],d,As,[base[k]]),d,As,cst,False)
        w=P-X[k];m=np.nonzero(dk!=s)[0];E=D[dk[m]];DD=cr(D[s],E);r=cr(w[m],E)/DD;u=cr(w[m],D[s])/DD
        for q,rr,uu,dd in zip(m,r,u,DD):
            if 1e-7<rr<1-1e-7 and 1e-7<uu<1-1e-7:
                Aq=rowpos(q);rl=crL(Aq-As,D[dk[q]])/dd;Ap=As+np.outer(D[s],rl)
                add(shoot(X[k]+rr*D[s],3-s-dk[q],Ap,[base[k],q]),3-s-dk[q],Ap,np.zeros(2),False)
    return out
def value(dirs,X,lat):
    if len(set(dirs))<2:return 99.
    M=max(q[0] for q in chords(dirs,X,lat));return len(dirs)*max(1,M)**2/(lat[0]*lat[2])
def polish(dirs,X,lat,iters=60):
    N=len(dirs);best=value(dirs,X,lat);rad=.15
    for it in range(iters):
        C=chords(dirs,X,lat,True);M=max(1,max(q[0] for q in C))
        if any(q[1] is None for q in C):break
        v=np.concatenate([X.ravel(),lat]);A=[];B=[]
        for L,row,c0,bl in C:
            if L>1-2*rad*3:A.append(np.append(row,-1.));B.append(1-c0-row@v)          # length <= 1+t
            for ur,u0 in bl:
                uv=ur@v+u0
                if uv<4*rad:A.append(np.append(-ur,0));B.append(max(uv,0))
                if uv>1-4*rad:A.append(np.append(ur,0));B.append(max(1-uv,0))
        Area=lat[0]*lat[2];o=np.zeros(2*N+4);o[2*N]=-lat[2]/Area;o[2*N+2]=-lat[0]/Area;o[-1]=2.0
        z=linprog(o,A_ub=np.array(A),b_ub=np.array(B),bounds=[(-rad,rad)]*(2*N+3)+[(0,None)],method='highs')
        if z.status:rad/=2;continue
        d=z.x[:-1];ok=False
        for f in (1.,.999,.5,.25):
            X2=X+f*d[:2*N].reshape(N,2);l2=np.array(lat)+f*d[2*N:]
            if min(l2[0],l2[2])<.2:continue
            nv=value(dirs,X2,l2)
            if nv<best-1e-9:gain=best-nv;X,lat,best,ok=X2,l2,nv,True;break
        if not ok:
            rad/=3
            if rad<1e-6:break
        elif gain<1e-7:break
    return best,X,lat
if __name__=='__main__':
    N,rho,sec,seed=int(sys.argv[1]),float(sys.argv[2]),float(sys.argv[3]),int(sys.argv[4]);f=open(sys.argv[5],'a');np.random.seed(seed);t0=time.time();best=99;cnt=0;vals=[];rnd=0
    while time.time()-t0<sec:
        o=subprocess.run([os.path.join(os.path.dirname(os.path.abspath(__file__)),'segd'),str(N),str(rho),'8',str(seed*1000+rnd),'1'],capture_output=True,text=True).stdout;rnd+=1
        for l in o.splitlines():
            if 'segs' not in l or time.time()-t0>sec:continue
            q=re.search(r'\(([-\d.]+),0\),\(([-\d.]+),([-\d.]+)\)',l);lat=np.array(list(map(float,q.groups())));S=[(int(z[0]),*map(float,z[2:].split(','))) for z in l.split('segs')[1].split()]
            dirs=np.array([s[0] for s in S]);X=np.array([s[1:] for s in S]);b,X,lat=polish(dirs,X,lat)
            for h in range(3):   # kicks
                b2,X2,l2=polish(dirs,X+.03*np.random.normal(size=X.shape),lat*1.0)
                if b2<b-1e-7:b,X,lat=b2,X2,l2
            cnt+=1;vals.append(round(b,4))
            if b<best-1e-6:
                best=b;print('N',N,'rho %.7f'%b,'t %.0f'%(time.time()-t0),'lattice (%.10f,0),(%.10f,%.10f)'%tuple(lat),'segs',*['%d:%.10f,%.10f'%(d,*x) for d,x in zip(dirs,X)],file=f,flush=True)
    print('end N',N,'starts',cnt,'best %.6f'%best,'lowest local values',sorted(set(vals))[:8],file=f,flush=True)
