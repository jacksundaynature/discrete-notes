"""Certificates for all (x,d) with x>=4 even, d odd, in the sectors k/(k+1) <= d/x < (k+1)/(k+2), k=0..K.
Points of sector k are exactly Q_k + i*u + j*v (i,j>=0), u=(2k+2,2k), v=(2k+4,2k+2), Q_k the only point of
(even,odd) in the half-open parallelogram spanned by u and v (det(u,v)=4)."""
import sys,json
from sweep import *
from sweep import W as WW
def base_point(k):
    u=(2*k+2,2*k);v=(2*k+4,2*k+2);S=[]
    for x in range(0,4*k+7,2):
        for d in range(1,4*k+3,2):
            i=x*v[1]-d*v[0];j=u[0]*d-u[1]*x          # i=4*alpha, j=4*beta
            if 0<=i<4 and 0<=j<4:S.append((x,d))
    assert len(S)==1;return S[0],u,v
def main(ks,out):
    f=open(out,'a')
    for k in ks:
        Q,u,v=base_point(k);at=lambda i,j:(Q[0]+i*u[0]+j*v[0],Q[1]+i*u[1]+j*v[1])
        def rec(kind,T,R,s,**kw):
            f.write(json.dumps(dict(sector=k,kind=kind,sample=s,p=T[0],s=T[1],windows=T[2],rays=R.r,**kw))+'\n');f.flush()
            print(f'k={k}',kind,kw,'sample',s,'p=',show(T[0]),'s=',T[1],'windows',len(T[2]),'rays',R.r,flush=True)
        # cone with u,v among its rays
        cone=None
        for m in range(2,40):
            x,d=at(m,m);T=anyfit(x,d)
            if not T: continue
            try: R=verify(T,(x,d),base())
            except Fail: continue
            if all(any(r[2]==0 and r[0]*w[1]==r[1]*w[0] for r in R.r) for w in (u,v)): cone=R;break
        if not cone: print('k',k,'NO CONE');return
        IJ=min(((i+j,i,j) for i in range(60) for j in range(60) if inside(cone.r,*at(i,j))))
        _,I,J=IJ;rec('cone',T,cone,(x,d),I=I,J=J)
        todo=[('u',j,u,lambda i,j=j:at(i,j)) for j in range(J)]+[('v',i,v,lambda j,i=i:at(i,j)) for i in range(I)]
        for nm,idx,w,pt in todo:
            start=None
            for m in range(0,60):               # is a tail of the line already inside the cone?
                if inside(cone.r,*pt(m)): start=m;break
            if start is None:
                for m in list(range(1,30)):
                    x,d=pt(m)
                    if x<4: continue
                    try:
                        T=direction_fit(x,d,*w)
                        if not T: continue
                        lo=0 if pt(0)[0]>=4 else 1
                        R=verify(T,(x,d),[(*pt(lo),1),(*w,0)])
                        P=[r for r in R.r if r[2]]
                        if len(R.r)!=2 or len(P)!=1: continue
                    except Fail as e: continue
                    start=next(t for t in range(lo,m+1) if inside(R.r,*pt(t)))
                    rec('line',T,R,(x,d),dir=nm,index=idx,start=start);break
                else: print('  NO LINE',k,nm,idx);continue
            for t in range(start):
                x,d=pt(t)
                if x<4 or inside(cone.r,x,d): continue
                T=point(x,d)
                try:
                    if not T: raise Fail('no period')
                    R=verify(T,(x,d),[(x,d,1)]);rec('point',T,R,(x,d))
                except Fail as e: print('  POINT FAIL',x,d,e,flush=True)
        print('sector',k,'done',flush=True)
if __name__=='__main__': main(range(int(sys.argv[1]),int(sys.argv[2])+1),sys.argv[3])
