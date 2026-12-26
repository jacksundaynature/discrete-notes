"""Cover the integer points (x even, d odd, 1<=d<=rho*x, x<=X) by verified families; write them to a json-lines file."""
import sys,json,functools
from prove import *
import prove,sig
_w=sig.windows
@functools.lru_cache(None)
def W(x,d):
    for f in (14,24,45,80,150,290):
        w=_w(x,d,f)
        if w:return w
    return None
prove.windows=W
def direction_fit(x,d,dx,dd):
    """three collinear samples; affine forms along the line written with fixed integer Bezout coefficients"""
    q=[(x+i*dx,d+i*dd) for i in range(3)]
    ws=[W(*t) for t in q]
    if any(w is None for w in ws) or len({sig.sig(w) for w in ws})>1 or len({w[1] for w in ws})>1: return None
    g=gcd(dx,dd)
    A,B=next((a,b) for r in range(200) for a in range(-r,r+1) for b in (r-abs(a),abs(a)-r) if a*dx+b*dd==g)
    def aff(v):
        m=v[1]-v[0]
        if v[2]-v[1]!=m or m%g: raise Fail('not affine on the line')
        a,b=A*m//g,B*m//g; return (a,b,v[0]-a*x-b*d)
    return aff([w[0] for w in ws]),ws[0][1],[(ws[0][2][i][0],aff([w[2][i][1] for w in ws]),aff([w[2][i][2] for w in ws])) for i in range(len(ws[0][2]))]
def point(x,d):
    w=W(x,d)
    if not w: return None
    return (0,0,w[0]),w[1],[(k,(0,0,a),(0,0,b)) for k,a,b in w[2]]
def inside(R,x,d):
    """is (x,d,1) in the cone spanned by the rays?"""
    r=R
    if len(r)==1: return tuple(r[0])==(x,d,1)
    if len(r)==2:
        P=[q for q in r if q[2]];D=[q for q in r if not q[2]]
        if not D: raise Exception(r)
        (a,b,t),(u,v,_)=P[0],D[0]
        return (x*t-a)*v==(d*t-b)*u and ((x*t-a)*u>=0 if u else (d*t-b)*v>=0)
    def det(p,q,s): return p[0]*(q[1]*s[2]-q[2]*s[1])-p[1]*(q[0]*s[2]-q[2]*s[0])+p[2]*(q[0]*s[1]-q[1]*s[0])
    z=(x,d,1);sg=[det(r[i],r[(i+1)%len(r)],z) for i in range(len(r))]
    return all(t>=0 for t in sg) or all(t<=0 for t in sg)
DIRS=[(4,2),(6,4),(8,6),(10,8),(12,10),(14,12),(16,14),(10,6),(14,10),(16,12),(18,14),(18,16),(14,8),(2,0),(2,2)]
def main(X,rho,out):
    fam=[];pts=[];bad=[]
    f=open(out,'w')
    def rec(kind,T,R,x,d):
        fam.append(R.r);f.write(json.dumps(dict(kind=kind,sample=[x,d],p=T[0],s=T[1],windows=T[2],rays=R.r))+'\n');f.flush()
        print(kind,(x,d),'p=',show(T[0]),'s=',T[1],'windows',len(T[2]),'rays',R.r,flush=True)
    for x in list(range(X//2,X+1,2))+list(range(X//2-2,3,-2)):
        for d in range(1,x,2):
            if d>rho*x or any(inside(r,x,d) for r in fam): continue
            done=False
            if x>=16:
                T=anyfit(x,d)
                if T:
                    try: R=verify(T,(x,d),base());rec('cone',T,R,x,d);done=True
                    except Fail as e: print('  cone fail',x,d,e)
                if not done:
                  for dx,dd in DIRS:
                    try: T=direction_fit(x,d,dx,dd)
                    except Fail: T=None
                    if not T: continue
                    k=0
                    while x-(k+1)*dx>=4 and 1<=d-(k+1)*dd<x-(k+1)*dx: k+=1
                    try: R=verify(T,(x,d),[(x-k*dx,d-k*dd,1),(dx,dd,0)])
                    except Fail as e: print('  line fail',x,d,(dx,dd),e);continue
                    rec('line',T,R,x,d);done=True;break
            if not done:
                T=point(x,d)
                try:
                    if not T: raise Fail('no period found')
                    R=verify(T,(x,d),[(x,d,1)]);pts.append((x,d));rec('point',T,R,x,d)
                except Fail as e: bad.append((x,d));print('  POINT FAIL',x,d,e,flush=True)
    print('families',len(fam)-len(pts),'points',len(pts),'bad',bad)
if __name__=='__main__': main(int(sys.argv[1]),eval(sys.argv[2]),sys.argv[3])
