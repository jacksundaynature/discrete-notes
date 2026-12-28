"""Finite rational checks from ray casting and angular speeds."""
from fractions import Fraction as F
from functools import cmp_to_key
from itertools import combinations


def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])


def shift(a,t,b):
    return (a[0]+t*b[0],a[1]+t*b[1])


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def twice(path):
    return sum(det(a,b) for a,b in zip(path,path[1:]+path[:1]))


def intersection(a,b,c,d):
    v,w = sub(b,a), sub(d,c)
    return shift(a,det(sub(c,a),w)/det(v,w),v)


def polygon(widths,d):
    h,i,j = [F(sum(widths)-a,2) for a in widths]
    return [(h,-i),(h,d-h+j),(d-i+j,i),(-h,i),(-h,d+h-j),(d+i-j,-i)]


def sample(widths,d,p):
    V = polygon(widths,d)*2
    E = [sub(V[i+1],V[i]) for i in range(6)]*2
    rays = [sub(v,p) for v in V[:6]]
    assert all(det(rays[i],E[i])>0 for i in range(6))
    css = [intersection(V[i],V[i+3],V[i+1],V[i+4]) for i in range(3)]
    area = -twice(css)/2
    assert area == d*d*F((sum(widths)-widths[0])*(sum(widths)-widths[1])*
                          (sum(widths)-widths[2]),4*widths[0]*widths[1]*widths[2])
    def orient(r):
        if r[1]<0 or (not r[1] and r[0]<0):
            return (-r[0],-r[1])
        return r
    events = sorted(set(map(orient,rays)),key=cmp_to_key(lambda a,b:-det(a,b)))
    events = [a for a,b in zip(events,events[1:]+[(-events[0][0],-events[0][1])])
              if det(a,b)]
    assert len(events)>=3
    events.append((-events[0][0],-events[0][1]))
    chain, lines = [], []
    for r,s in zip(events,events[1:]):
        mid = shift(r,1,s)
        pair = [i for i in range(6) if det(mid,rays[i])*det(mid,rays[(i+1)%6])<0]
        assert len(pair)==2
        def contact(i,ray):
            u = det(rays[i],ray)/det(ray,E[i])
            assert 0<=u<=1
            b = shift(V[i+3],u,E[i+3])
            w = shift(rays[i],u,E[i])
            speed = (w[0]**2+w[1]**2)/det(w,E[i])
            return b,(speed*E[i+3][0],speed*E[i+3][1])
        for ray in (r,s):
            (a,da),(b,db) = [contact(i,ray) for i in pair]
            if ray==r:
                lines.append((a,b))
            w = sub(b,a)
            alpha,beta = det(da,w),det(w,db)
            assert alpha>0 and beta>0
            chain.append(shift(a,alpha/(alpha+beta),w))
    upper = -twice(chain)/2
    triangles = []
    for l,m,n in combinations(lines,3):
        tri = [intersection(*i,*j) for i,j in [(l,m),(m,n),(n,l)]]
        triangles.append(abs(twice(tri))/2)
    lower = max(triangles)
    assert 0<=lower<=upper<=4*area
    return area,lower,upper


def local(a,b,u,v,split):
    def q(c,f):
        return ((c-u)*(1+f),(c-v)*(1+f))
    def arc(r):
        s = 1-v-v*(1-u)/(u-r)
        A,B = (1-a*r,1),(0,b*s)
        m = b*v*(1-u)/(u-r)**2
        f = a*(1-B[1])/(a*(1-B[1])+m*A[0])
        return sub(shift(A,f,sub(B,A)),(u,v))
    seq = [q(b/(1+b),b/(u+b*b*(1-u))),arc(0)]
    if split:
        seq.append(arc(2*u-1))
    seq.extend([arc((u-v)/(1-v)),q(1/(1+a),a/(1-v+a*a*v))])
    return sum(det(i,j) for i,j in zip(seq,seq[1:]))+4*(u-v)*(1/(1+a)-b/(1+b))


for widths in [(1,1,1),(2,3,4),(7,11,13)]:
    for d in map(F,["1/6","1/3","1/10","2/3"]):
        V = polygon(widths,d)*2
        css = [intersection(V[i],V[i+3],V[i+1],V[i+4]) for i in range(3)]
        h = [F(sum(widths)-a,2) for a in widths]
        assert twice(css)==-4*d*d*h[0]*h[1]*h[2]/(widths[0]*widths[1]*widths[2])
print("12 signed CSS checks")

for d in map(F,["1/1000","1/10","1/6","1/3","2/3","99/100"]):
    p = (d/3,d/3)
    area,lo,hi = sample((1,1,1),d,p)
    assert lo/area>=4*(d*d+3)/(7*d*d+6*d+3)
    print("centre",d,area,lo,hi)
    if d==F(1,6):
        assert area==F(1,18) and lo>=F(218,1359)
    if d==F(1,1000):
        assert lo>F(15,4)*area
        print("rejected constant 15/4")
    c = 2*d*(1-d)/((3+d)*(1+d))
    w = d/3-(1-d/3)**2/(1+d/3)
    assert 0<1+w<1+d
    for X,Y in [(-1,1),(1-(1-d)*(1+w)/(1+d),-1)]:
        assert X+(1-c)*Y==-c and X+(1+c)*Y!=-c
print("rejected wrong line sign in all six cases")
print("outside",*sample((1,1,1),F(1,6),(-F(1,2),F(1,6))))
print("unequal",*sample((2,3,4),F(1,3),(F(7,216),F(5,36))))
for a,u,v,split,expected in [
        (F(999,1000),F(19,20),F(1,20),False,-1),
        (F(999,1000),F(19,20),F(1,20),True,1),
        (F(99,100),F(51,100),F(1,100),True,-1)]:
    gap = local(a,a,u,v,split)
    assert expected*gap>0
    print("corner",a,u,v,split,gap)
