"""separate check of the segment sets printed by slp.py: random points on the torus, exact free chord through each point in each of the 3 directions (no critical-event argument)."""
import sys,re,numpy as np
np.seterr(all='ignore')
D=np.array([[1,0],[0,1],[1,1]],float);G=np.random.default_rng(5)
def chords(lat,segs,npt,rng=6.0,ext=0.0):
    (a,b,c)=lat;worst=[0,0,0]
    P=np.stack([G.random(npt),G.random(npt)],1);P=np.stack([P[:,0]*a+P[:,1]*b,P[:,1]*c],1)
    cop=[]
    for d,x,y in segs:
        x,y=x-b*np.floor(y/c),y-c*np.floor(y/c)
        J=int(np.ceil((rng+2)/c))+1
        for j in range(-J,J+1):
            X=x+j*b;Y=y+j*c
            lo=int(np.floor((-rng-2-max(b,0)-X)/a))-1;hi=int(np.ceil((rng+2+a+abs(b)-X)/a))+1
            for i in range(lo,hi+1):cop.append((d,X+i*a,Y))
    cop=np.array(cop);out=[]
    for d in range(3):
        f=np.full(npt,rng);g=np.full(npt,rng)
        for t in range(3):
            if t==d:continue
            C=cop[cop[:,0]==t][:,1:]
            if not len(C):continue
            # P + r D[d] = C + u D[t]
            M=np.linalg.inv(np.array([D[d],-D[t]]).T)
            W=C[None]-P[:,None];r=W@M[0];u=W@M[1]
            assert np.isfinite(r).all() and np.isfinite(u).all()
            ok=(u>=-ext)&(u<=1+ext)
            f=np.minimum(f,np.where(ok&(r>=0),r,rng).min(1));g=np.minimum(g,np.where(ok&(r<0),-r,rng).min(1))
        out.append((f+g).max())
    return out
if __name__=='__main__':
    for fn in sys.argv[1:]:
        for l in open(fn):
            if l.startswith('end') or 'segs' not in l:continue
            N=int(l.split()[1]);q=re.search(r'lattice \(([-\d.]+),0\),\(([-\d.]+),([-\d.]+)\)',l);lat=tuple(map(float,q.groups()))
            s=[(int(z[0]),*map(float,z[2:].split(','))) for z in l.split('segs')[1].split()]
            for ext in (0.0,3e-4):
             ch=chords(lat,s,40000,ext=ext);m=max(ch)
             print(fn.split('/')[-1],'N',N,'dirs',[sum(z[0]==d for z in s) for d in range(3)],'area',round(lat[0]*lat[2],4),'ext',ext,'N/area',round(N/lat[0]/lat[2],4),'longest free chord by direction',np.round(ch,4),'=> true rho',round(N*max(1,m)**2/lat[0]/lat[2],4))
