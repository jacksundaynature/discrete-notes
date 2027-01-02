"""Exact covering radius of a planar convex polygon with rational vertices w.r.t. Z^2.
f(p)=min_z g(p-z), g = gauge of P about an interior point. The maximum of the
piecewise-linear f is attained where three affine pieces l_k(p-z)=t meet; we
enumerate all such triples in a window (numpy float filter), then evaluate the
best candidates exactly with Fractions.  Returns (mu, deep hole p)."""
from fractions import Fraction as F
import numpy as np, itertools, math

def hull(pts):
    pts=sorted(set((F(x),F(y)) for x,y in pts))
    def cr(o,a,b): return (a[0]-o[0])*(b[1]-o[1])-(a[1]-o[1])*(b[0]-o[0])
    lo=[];up=[]
    for p in pts:
        while len(lo)>=2 and cr(lo[-2],lo[-1],p)<=0: lo.pop()
        lo.append(p)
    for p in reversed(pts):
        while len(up)>=2 and cr(up[-2],up[-1],p)<=0: up.pop()
        up.append(p)
    return lo[:-1]+up[:-1]

def facets(V):
    c=(sum(v[0] for v in V)/len(V), sum(v[1] for v in V)/len(V))
    W=[(v[0]-c[0],v[1]-c[1]) for v in V]
    out=[]
    for i in range(len(W)):
        (x1,y1),(x2,y2)=W[i],W[(i+1)%len(W)]
        d=x1*y2-x2*y1  # >0 for ccw
        out.append(((y2-y1)/d,(x1-x2)/d))
    return out,c

def g(fs,p): return max(a*p[0]+b*p[1] for a,b in fs)

def covering_radius(pts, gridN=60):
    V=hull(pts); fs,c=facets(V)
    ff=np.array([[float(a),float(b)] for a,b in fs])
    # crude upper bound U from grid
    xs=(np.arange(gridN)+0.5)/gridN; X,Y=np.meshgrid(xs,xs,indexing='ij')
    # window of translates: g(q)<=U needs q in U*P'; bound by vertex coords
    R=[max(abs(float(v[0]-c[0])) for v in V), max(abs(float(v[1]-c[1])) for v in V)]
    def fgrid(U):
        rx=int(math.ceil(U*R[0]))+2; ry=int(math.ceil(U*R[1]))+2
        Z=[(i,j) for i in range(-rx,rx+1) for j in range(-ry,ry+1)]
        return Z
    Z=fgrid(1.5)
    best=np.full(X.shape,1e18)
    for i,j in Z:
        best=np.minimum(best,(ff[:,0,None,None]*(X-i)+ff[:,1,None,None]*(Y-j)).max(0))
    U=best.max()+2.0/gridN*np.abs(ff).sum(1).max()
    Z=fgrid(U)
    # pieces: (k,z) with l_k(p-z) for p in unit square possibly active (g(p-z)<=U)
    pieces=[]
    for (i,j) in Z:
        corners=[(x-i,y-j) for x in (0,1) for y in (0,1)]
        # min over square of g <= U ? approximate via grid best; keep if min over square corners region plausible
        if min(max(a*u+b*v for a,b in ff) for u,v in corners) <= U+np.abs(ff).sum(1).max():
            for k in range(len(fs)): pieces.append((k,i,j))
    P=np.array([[ff[k,0],ff[k,1],ff[k,0]*i+ff[k,1]*j] for k,i,j in pieces])
    n=len(P); idx=np.array(list(itertools.combinations(range(n),3)))
    A=np.stack([np.stack([P[idx[:,r],0],P[idx[:,r],1],-np.ones(len(idx))],1) for r in range(3)],1)
    b=np.stack([P[idx[:,r],2] for r in range(3)],1)
    det=np.linalg.det(A); ok=np.abs(det)>1e-12
    sol=np.linalg.solve(A[ok],b[ok][...,None])[...,0]; idx=idx[ok]
    px=sol[:,0]%1; py=sol[:,1]%1; t=sol[:,2]
    keep=(t>0)&(t<=U+1e-9)
    px,py,t,idx=px[keep],py[keep],t[keep],idx[keep]
    # float f at candidates
    fv=np.full(len(px),1e18)
    for i,j in Z:
        fv=np.minimum(fv,(ff[:,0,None]*(px-i)+ff[:,1,None]*(py-j)).max(0))
    order=np.argsort(-fv)
    # exact check of every candidate whose float value is within 1e-7 of the float maximum
    order=[o for o in order if fv[o]>=fv[order[0]]-1e-7][:400]
    Zs=Z
    bestv=F(-1); bestp=None
    for o in order:
        tri=[pieces[m] for m in idx[o]]
        # exact solve
        M=[[fs[k][0],fs[k][1],F(-1)] for k,i,j in tri]; rhs=[fs[k][0]*i+fs[k][1]*j for k,i,j in tri]
        s=solve3(M,rhs)
        if s is None: continue
        p=(s[0]-math.floor(s[0]), s[1]-math.floor(s[1]))
        v=min(g(fs,(p[0]-i,p[1]-j)) for i,j in Zs)
        if v>bestv: bestv,bestp=v,p
    # return deep hole in original coordinates (gauge centre c): point q = p + c mod Z^2
    q=((bestp[0]+c[0])%1,(bestp[1]+c[1])%1)
    return bestv,q,float(U)

def solve3(M,r):
    import copy
    A=[row[:]+[r[i]] for i,row in enumerate(M)]
    for col in range(3):
        piv=next((i for i in range(col,3) if A[i][col]!=0),None)
        if piv is None: return None
        A[col],A[piv]=A[piv],A[col]
        for i in range(3):
            if i!=col and A[i][col]!=0:
                f=A[i][col]/A[col][col]; A[i]=[a-f*bb for a,bb in zip(A[i],A[col])]
    return [A[i][3]/A[i][i] for i in range(3)]
