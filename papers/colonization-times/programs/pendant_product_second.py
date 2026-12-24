# Second, independent program for the finite part of Corollary 8.3 (Section 8.4): the refined model for the 18 pairs (M,c_2) where (8.1) fails.
# All model values and combinatorial comparisons are exact rational quantities; acceptance uses floating-point products with the error bound below.
# Products are accumulated in double precision using only *, / and + of positive numbers, each with relative error <= 2^-53 (IEEE 754);
# fewer than OPS of them enter one number (counted), so every accepted number >= 1+TOL is really > 1.
# exp(x), x>=0, is bounded below by a partial sum of its series.  No library log/exp/sqrt is used for a decision.
# The numbers of cases, the degree bounds and the exceptional graphs are compared with the certificate in pendant_product_certificate/.
import sys, os, json, time
from fractions import Fraction as F
from math import isqrt, factorial as fac
from pendant_product_dp import shapes,solver,worst
TOL=1e-9; OPS=10**6; assert (1+F(1,2**52))**1000<1+F(1,10**12) and OPS*F(1,2**52)*2<F(TOL)
SHR=F(1); GRID=8; opsmax=0
def root(B): return F(isqrt(B.numerator*4**60//B.denominator),2**60)         # 0 <= sqrt(B)-root(B) (rounded down)
def XR(M,c2,R,D,x0):
    k=F(D,M+c2); a=(k-1)*R; b=k*(M-R)*R; u=R+x0*D                              # min over v>=u of (v+a)(v+b)/v = v+a+b+ab/v
    return ((u+a)*(u+b)/u if a*b<=u*u else a+b+2*root(a*b))/D
def cases(M,c2,C):
    d2=M+c2; m=M+1
    for R0 in range(C+1):
        t=min(R0,M-1); yield 0,[],[('X',R,F(0)) for R in range(1,t+1)]+[F(R,d2) for R in range(t+1,R0+1)]+[F(M,d2)]*(C-R0),None,(1,R0)
    for p0 in range(2,m):
        for g in range(GRID):
            x0,x1=F(g,GRID),F(g+1,GRID); before=sorted((F(p*(m-p),d2),m-p) for p in range(1,p0))
            for R0 in range(C+1):
                t=min(R0,M); k=min(t,p0-1)
                yield 0,[(v,min(M,b+t),x1) for v,b in before[k:]],[v for v,b in before[:k]]+[('X',R,x0) for R in range(1,t-k+1)]+[x0+F(R,d2) for R in range(t+1,R0+1)]+[min(F(M+1,d2),x0+F(M,d2))]*(C-R0),None,(p0,R0,g)
    core=[F(p*(m-p),d2) for p in range(1,m)]
    for R0 in range(1,C+1): yield M,[],core+[('Y',R) for R in range(1,R0+1)]+[F(M+1,d2)]*(C-R0),None,(m,R0)
    for sh in shapes(C-c2,M-1,c2): yield M,[],core+[F(M+r,d2) for c in (c2,)+sh for r in range(1,c+1)],sh,(m,0)
def at(M,c2,ex,D): return sorted(SHR*((XR(M,c2,x[1],D,x[2]) if x[0]=='X' else 1-F(M,D)+F(x[1],M+c2)) if isinstance(x,tuple) else x) for x in ex)
def lossy(los,D): return [(v,v/min(1,x1+F(b,D))) for v,b,x1 in los if v<min(1,x1+F(b,D))]
def direct(C,mis,los,ex,D):      # min over j of (product of the j smallest model values)*N^j/(j!D^j), lossy factors included as soon as one can be among the j
    global opsmax
    N=D+C; l=1.0
    for v,f in los: l*=float(f)
    lo=min(v for v,f in los)*D if los else None; i=e=0; s=1.0; best=9e9; E=len(ex); q=float(F(N,D)); fx=[float(x*D) for x in ex]; lim=[x*D for x in ex]
    for j in range(1,N+1):
        if e<E and (i==D-mis or lim[e]<=i+1): s*=fx[e]; e+=1
        else: i+=1; s*=i
        s=s*q/j; z=lo is not None and i+1>=lo
        if e or z: best=min(best,s*l if z else s)
    opsmax=max(opsmax,6*N+2*len(los)+9); return best
def explow(x):                   # lower bound for e^x, x>=0 a double (up to the relative errors counted in OPS)
    t=s=1.0; n=0
    while n<400 and (n<x or t>s*1e-18): n+=1; t*=x/n; s+=t
    return s
def tail(C,mis,los,ex,D):        # lower bound, for all D'>=D, of prod(extras/D')*(loss)*e^{wC}/(w+eta)^e over the admissible w
    global opsmax
    N=D+C; l=1.0
    for v,f in los: l*=float(f)
    lo=min(v for v,f in los) if los else F(9); z=F(D,N); best=9e9; s=1.0; E=len(ex)
    for e in range(E+1):
        if e: s*=float(ex[e-1])
        a=max(F(0),(min(ex[e-1],1-F(mis,D)) if e else 0)*z-F(1,N)); b=min(ex[e],F(1)) if e<E else F(1); eta=F(e+1,2*N)
        for z1 in (0,1):
            if z1: u,v=max(a,lo*z-F(1,N)),b
            else: u,v=a,min(b,lo)
            if u>v or (z1 and not los) or (not z1 and e==0): continue
            v=max(u,min(v,1-eta))
            w=min(max(F(e,C)-eta,u),v)            # exact maximizer of the concave function e ln(w+eta)-wC on [u,v]
            r=s*(l if z1 else 1.0)*explow(float(w*C)); h=float(w+eta)
            for _ in range(e): r/=h
            best=min(best,r)
    opsmax=max(opsmax,2*len(los)+2*E+3*400+200*C+99); return best
def verify(M,c2,C,mis,los,ex,cap=2000):
    D=M+c2; w=9e9; bad=[]
    while True:
        E=at(M,c2,ex,D); lz=lossy(los,D); T=tail(C,mis,lz,E,D)
        if T>=1+TOL: return min(w,T),D,bad
        q=direct(C,mis,lz,E,D)
        if q<1+TOL: bad.append(D)
        else: w=min(w,q)
        if D>cap: raise SystemExit(('no tail',M,c2,C,T,q))
        D+=1
def run(M,c2):
    n=mx=0; w=(9e9,); todo=set(); done=set()
    for C in range(c2,M*c2+1):
        for mis,los,ex,sh,lab in cases(M,c2,C):
            k=(C,mis,tuple(los),tuple(sorted(map(str,ex))))
            if k in done and sh is None: continue
            q,D,bad=verify(M,c2,C,mis,los,ex); done.add(k); n+=1; mx=max(mx,D); w=min(w,(q,lab,C))
            for d in bad: todo.update((d-M,c2)+t for t in ([sh] if sh is not None else shapes(C-c2,M-1,c2)))
    return n,mx,w,todo
if __name__=='__main__':
    T=time.time(); here=os.path.dirname(os.path.abspath(__file__)); total=0; every=set(); least=9
    cert=json.load(open(os.path.join(here,'pendant_product_certificate','certified_witnesses.json')))['records']
    for r in cert:
        M,c2=r['M'],r['c2']; n,mx,w,todo=run(M,c2); low=None; V=solver(M+1) if todo else None
        for cs in todo:
            P=worst(V,cs); N=M+sum(cs); q=min(F(P[j])*N**j/fac(j) for j in range(1,N+1)); assert q>=1; low=q if low is None else min(low,q); least=min(least,q)
        same=(n,mx,sorted(todo))==(r['cases'],r['maxD'],sorted(map(tuple,r['todo']))); assert same; total+=n; every|=todo
        print('M',M,'c2',c2,'cases',n,'smallest accepted ratio-1: %.3e'%(w[0]-1),'tail from D<=',mx,'exceptional graphs',len(todo),'smallest exact ratio '+str(low) if todo else '','| agrees with the certificate',same,flush=True)
        sys.stderr.write('%.0fs\n'%(time.time()-T))
    assert opsmax<OPS
    print('all accepted: cases',total,'| exceptional graphs',len(every),'(II) holds, smallest ratio',least,'| operations per number <=',opsmax)
    for SHR in (F(19,20),F(9,10)):
        try: r=run(2,2); print('control: M 2 c2 2, extra values times',SHR,': accepted, tail from D<=',r[1])
        except SystemExit: print('control: M 2 c2 2, extra values times',SHR,': not accepted')
