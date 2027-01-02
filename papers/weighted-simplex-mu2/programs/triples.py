"""Independent check (no floats): covering radius of the triangle
T(p,q,r)=conv((p,0),(0,q),(-r,-2r)) as the largest t = b0(z0)+b1(z1)+b2(z2)-1
over lattice triples whose open region {z: l_k(z) > l_k(z_k), k=0,1,2} has no
lattice point (b_k barycentric coordinates, l_k facet functionals).
z0 = 0 by translation; z1, z2 range over a window."""
import sys, itertools
from fractions import Fraction as F
def setup(p,q,r):
    V=[(-r,-2*r),(F(p),F(0)),(F(0),F(q))]
    def bary(z):
        (x0,y0),(x1,y1),(x2,y2)=V; x,y=z
        det=(x1-x0)*(y2-y0)-(x2-x0)*(y1-y0)
        b1=((x-x0)*(y2-y0)-(x2-x0)*(y-y0))/det
        b2=((x1-x0)*(y-y0)-(x-x0)*(y1-y0))/det
        return (1-b1-b2,b1,b2)
    return bary
def radius(p,q,r,W=4):
    p,q,r=F(p),F(q),F(r); bary=setup(p,q,r)
    # l_k(z) > l_k(z_k)  <=>  b_k(z) < b_k(z_k)  (l_k = 1 - b_k/lambda_k)
    best=(F(-10),None)
    pts=[(i,j) for i in range(-W,W+1) for j in range(-W,W+1)]
    B={z:bary(z) for z in pts}
    for z1 in pts:
        for z2 in pts:
            z0=(0,0)
            t=B[z0][0]+B[z1][1]+B[z2][2]-1
            if t<=best[0] or t<=0: continue
            # region {b_k(z) < b_k(z_k)} is a homothet of -T with factor t: its lattice points lie in a box
            free=True
            for z in pts_in_region(bary,(B[z0][0],B[z1][1],B[z2][2]),t,p,q,r):
                free=False;break
            if free: best=(t,(z0,z1,z2))
    return best
def pts_in_region(bary,c,t,p,q,r):
    # region lies within distance t*diam(T) of z0=(0,0)... use crude box
    R=int(t*(abs(p)+abs(q)+3*abs(r)))+2
    for i in range(-R,R+1):
        for j in range(-R,R+1):
            b=bary((i,j))
            if b[0]<c[0] and b[1]<c[1] and b[2]<c[2]: yield (i,j)
if __name__=='__main__':
    def G(p,q,r): return (p+q+2*r)/(p*q+2*p*r+q*r)
    vals=[F(1),F(5,4),F(3,2),F(2),F(5,2),F(3),F(4),F(6)]
    if len(sys.argv)>1 and sys.argv[1]=='quick': vals=[F(1),F(3,2),F(3)]
    bad=0;n=0
    for r in [F(1)]:
        for p in vals:
            for q in vals:
                t,tr=radius(p,q,r)
                g=G(p,q,r); n+=1
                if t!=g: bad+=1
                print(p,q,r,'triple-max',t,'G',g,'OK' if t==g else 'DIFF',tr,flush=True)
    print('cases',n,'differences',bad)
