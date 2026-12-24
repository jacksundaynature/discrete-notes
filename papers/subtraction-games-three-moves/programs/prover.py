"""For each {a,b} and residue r: read a word template off computed sequences, and prove it for all q>=q1 with certlib.cert.
Least period: a factor that occurs exactly once on the circle (Lemma 8). Least preperiod: the letters at l-1 and l-1+p differ (Lemma 9)."""
import subprocess,sys,json
from math import gcd
from certlib import cert,Bad,direct,expand
LP='./lp'
def exact(a,b,c):
    o=subprocess.run([LP,str(a),str(b),str(c),str(c),'1'],capture_output=True,text=True).stdout.split()
    return int(o[1]),int(o[2])
def gseq(a,b,c,N): return ''.join(map(str,direct((a,b,c),N)))
def decompose(X,h,T):
    """Cut X into [ (block,'P',n) | (lit,'L') ]. Stretches of period h and length at least T become powers of a block."""
    out=[];i=0;n=len(X);lit=''
    # eq[j]: is X[j]==X[j+h]?
    eq=[X[j]==X[j+h] for j in range(n-h)]+[False]*h
    # endr[j]: one more than the last index of the run of true eq that starts at j
    endr=[0]*(n+1); endr[n]=n
    for j in range(n-1,-1,-1): endr[j]=endr[j+1] if eq[j] else j
    while i<n:
        e=endr[i]+h  # X[i:e] has period h
        if e>n: e=n
        if e-i>=T:
            m=(e-i)//h
            if lit: out.append((lit,'L')); lit=''
            out.append((X[i:i+h],'P',m)); i+=m*h
        else:
            lit+=X[i]; i+=1
    if lit: out.append((lit,'L'))
    return out
def template(decs,q0):
    """Make a template of parts (w,x,y) from the decompositions at three values of q; None if they do not fit"""
    d0,d1,d2=decs
    if not(len(d0)==len(d1)==len(d2)): return None
    T=[]
    for s0,s1,s2 in zip(d0,d1,d2):
        if s0[1]!=s1[1] or s1[1]!=s2[1] or s0[0]!=s1[0] or s1[0]!=s2[0]: return None
        if s0[1]=='L': T.append((s0[0],0,1))
        else:
            al=s1[2]-s0[2]
            if s2[2]-s1[2]!=al or al<0: return None
            T.append((s0[0],al,s0[2]-al*q0)) if al>0 else T.append((s0[0]*s0[2],0,1))
    return T
def cyc_count(V,f):
    t=V+V[:len(f)-1]; return sum(1 for i in range(len(V)) if t.startswith(f,i))
def prove(a,b,r,q1,T=None,verbose=False):
    h=a+b; T=T or 3*h
    qs=[q1,q1+1,q1+2,q1+3]; cs=[h*q+r for q in qs]
    lp=[exact(a,b,c) for c in cs]
    L=[x[0] for x in lp]; P=[x[1] for x in lp]
    if any(x<0 for x in L): return {'status':'lp fail'}
    if any(L[i]-2*L[i-1]+L[i-2] or P[i]-2*P[i-1]+P[i-2] for i in (2,3)): return {'status':'nonaffine','lp':lp}
    constp = P[1]==P[0]
    if constp and h%P[0]: return {'status':'const p not dividing h','lp':lp}
    decU=[];decV=[];Vlen=[]
    for q,c,(l,p) in zip(qs[:3],cs,lp):
        PV = h*(q+1) if constp else p
        if PV<c: PV=h*(q+2)   # constant period: make the length at least c
        X=gseq(a,b,c,l+2*PV)
        decU.append(decompose(X[:l],h,T)); decV.append(decompose(X[l:l+PV],h,T)); Vlen.append(PV)
    U=template(decU,q1); V=template(decV,q1)
    if U is None or V is None: return {'status':'template mismatch','lp':lp}
    try: Q,nint,tests=cert(a,b,r,q1,U,V)
    except Bad as e: return {'status':'cert fail '+str(e),'lp':lp}
    # least period
    alpha=(L[1]-L[0])//h; beta=L[0]-alpha*cs[0]; lam=(P[1]-P[0])//h; mu=P[0]-lam*cs[0]
    Vq=[expand(V,q) for q in qs[:3]]; Uq=[expand(U,q) for q in qs[:3]]
    assert [len(u) for u in Uq]==L[:3]
    if constp:
        if not(len(V)==1 and V[0][1]>0 and len(V[0][0])==h): return {'status':'const V not single block','lp':lp}
        blk=V[0][0]; prim=next(d for d in range(1,h+1) if h%d==0 and blk==blk[:d]*(h//d))
        if prim!=P[0]: return {'status':'prim mismatch','lp':lp}
        pm='block primitive root'
    else:
        if Vlen[:3]!=P[:3]: return {'status':'V len != p','lp':lp}
        pumped=[w for w,x,y in V if x>0]
        minexp=min([x*q1+y for w,x,y in V if x>0],default=10**9)
        found=None
        for Lf in range(1,2*h+1):
            if minexp*h<2*Lf: break
            for i in range(len(Vq[0])):
                f=(Vq[0]+Vq[0])[i:i+Lf]
                if any(f in (w*(Lf//len(w)+3)) for w in pumped): continue
                if all(cyc_count(v,f)==1 for v in Vq): found=f;break
            if found: break
        if not found: return {'status':'no marker','lp':lp}
        pm='marker '+found
    # least preperiod
    if L[0]>0:
        lastU=U[-1][0][-1]
        pos_letter = V[-1][0][-1] if not constp else V[0][0][P[0]-1]
        for u,v,p in zip(Uq,Vq,P[:3]):
            assert (u+v+v)[len(u)-1]==lastU and (u+v+v)[len(u)-1+p]==pos_letter
        if lastU==pos_letter: return {'status':'preperiod not certified','lp':lp}
    return {'status':'PROVED','q1':q1,'Q':Q,'intervals':nint,'tests':tests,'l':(alpha,beta),'p':(lam,mu),
            'ptype':('const' if constp else 'c+a' if mu==a else 'c+b' if mu==b else 'other'),'minp':pm,'U':U,'V':V}
if __name__=='__main__':
    a,b,r,q1=map(int,sys.argv[1:5]); R=prove(a,b,r,q1); R.pop('U',None);R.pop('V',None); print(R)
def prove_auto(a,b,r,qstart=None,qmax=None,step=None):
    h=a+b; q=qstart or max(3,b//h+2); qmax=qmax or (3*b//a+b+40); step=step or max(1,b//8)
    last=None
    while q<=qmax:
        for T in (2*h,3*h):
            R=prove(a,b,r,q,T)
            if R['status']=='PROVED': R['T']=T; return R
            last=R
        q+=step
    last['qtried']=q; return last
