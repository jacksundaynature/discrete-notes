"""Exact certificates via projective differentiation of reflected lines."""
from collections import Counter
from functools import cmp_to_key
from sympy import ZZ
from sympy.polys.fields import field as make_field
from sympy.polys.rings import ring


def det(p, q):
    return p[0]*q[1] - p[1]*q[0]


def cross(p, q):
    return tuple(p[i-2]*q[i-1] - p[i-1]*q[i-2] for i in range(3))


def combine(a, p, b, q):
    return tuple(a*x + b*y for x, y in zip(p, q))


def sign(f):
    if not f:
        return 0
    assert min(f.values()) > 0 or max(f.values()) < 0
    return 1 if min(f.values()) > 0 else -1


def primitive(point, specialize=False):
    x, y, w = point
    g = w.gcd(x).gcd(y)
    if not w:
        raise ValueError('point at infinity')
    if (sign(w) if specialize else w.LC) < 0:
        g = -g
    if specialize:
        assert sign(w.exquo(g)) == 1
    return tuple(c.exquo(g) for c in point)


def report(label, gap):
    print(label, len(gap), gap.degrees(), min(gap.values()))
    assert sign(gap) == 1


def corner(high):
    # Use a rational line equation and intersect it with its derivative.
    field, A, B, G, J = make_field("A,B,G,J", ZZ)
    a = A/(A+1)
    u = (G+1)/(2*G+1) if high else 1/(G+2)
    v = (1-u if high else u)*J/(1+J)
    b = v*B/((1-u)*(1+B))

    def point(r):
        R = 1-a*r
        S = 1-b*(1-v)+b*v*(1-u)/(u-r)
        h = b*v*(1-u)/(u-r)**2
        # S X - R Y + R(1-S) = 0
        line = S, -R, R*(1-S)
        tangent = h, a, -a*(1-S)-R*h
        x, y, w = cross(line, tangent)
        return x/w-u, y/w-v

    def fixed(c, scale):
        return ((1+scale)*(c-u), (1+scale)*(c-v))

    path = [fixed(b/(1+b), b/(u+b*b*(1-u))), point(field.zero)]
    if high:
        path.append(point(2*u-1))
    path += [point((u-v)/(1-v)), fixed(1/(1+a), a/(1-v+a*a*v))]
    slack = 4*(u-v)*(1/(1+a)-b/(1+b))
    slack += sum(det(p, q) for p, q in zip(path, path[1:]))
    report("high" if high else "low", slack.numer)
    assert sign(slack.denom) == 1


def envelope(i, j, k):
    # Parameter on side i starts at the vertex event, in either direction.
    v = vertices[k]
    step = edges[i]
    h = height(j, v)
    hp = height(j, base)
    dh = det(edges[j], step)
    # Other contact = (h*p - hp*v)/(h-hp). Differentiate its lift.
    other = combine(h, base, -hp, v)
    velocity = combine(dh, base, -hp, step)
    assert other[2] and v[2] == 1
    def reflect(side, point):
        return combine(length[side]*point[2], vertices[side+3],
                       -length[side+3], combine(1, point, -point[2], vertices[side]))
    A, E = reflect(i, v), reflect(i, step)
    B, F = reflect(j, other), reflect(j, velocity)
    line = cross(A, B)
    derivative = combine(1, cross(E, B), 1, cross(A, F))
    return primitive(cross(line, derivative))


def height(i, point):
    return det(edges[i], combine(1, point, -point[2], vertices[i]))


R, d, x, z = ring("d,x,z", ZZ)
one = R.one
base = (x, d-x-z, one)
vertices = [(one,-one,one),(one,d,one),(d,one,one),
            (-one,one,one),(-one,d,one),(d,-one,one)]*2
edges = [combine(1, vertices[i+1], -1, vertices[i]) for i in range(6)]*2
length = [1+d,1-d]*6
S, t, a, b = ring("t,a,b", ZZ)
D = 1+t
nodes = [(t,t,3*D), (-S.one,2*D,2*D), (S.zero,t,D),
         (-D,t*t+t*D+2*D**2,D*(t+3*D)), (-2*D,t+D,2*D),
         (-t,t,D), (-t*t+t*D-2*D**2,D*(t+D),D*(3*D-t)),
         (-D,D,D), (-t*t-D**2,t*t+D**2,2*D**2)]


rows = "025 235 358 586 387 687 137 467".split()


def coverage():
    boundary = Counter()
    def add(i,j):
        if boundary[j,i]:
            boundary[j,i] -= 1
        else:
            boundary[i,j] += 1
    for row in rows:
        i,j,k = map(int,row)
        if sign(det3(nodes[i],nodes[j],nodes[k])) < 0:
            i,j = j,i
        assert sign(det3(nodes[i],nodes[j],nodes[k])) == 1
        add(i,j)
        add(j,k)
        add(k,i)
    for i,j in zip("02317465","23174650"):
        add(int(j),int(i))
    assert not +boundary
    for x0,z0,w in nodes:
        y0 = t*w-D*(x0+z0)
        for f in (y0-D*x0,D*z0-y0,w+x0,w-z0):
            assert sign(f)>=0
    for side in ("0231","0564"):
        pts = [nodes[int(i)] for i in side]
        for q,r in zip(pts,pts[1:]):
            assert sign(q[0]*r[2]-r[0]*q[2])==1
        assert all(det3(pts[0],pts[-1],q)==0 for q in pts)
    print("coverage verified")


def chamber(row):
    U,V,T = [nodes[int(c)] for c in row]
    X,Z,W = combine(1, combine(a,U,b,V), 1,T)
    # Homogenize d,x,z to the common denominator D W.
    args = (t*W, D*X, D*Z, D*W)
    def evaluate(f, degree):
        ans = S.zero
        for powers, c in f.items():
            term = S(c)
            for arg, power in zip(args, (*powers, degree-sum(powers))):
                term *= arg**power
            ans += term
        return ans

    def direction(f):
        return sign(evaluate(f, max(map(sum, f)))) if f else 0

    rays = [combine(1,v,-1,base) for v in vertices[:6]]
    for i in range(6):
        assert direction(height(i, base)) == 1
        for j in range(i):
            assert direction(det(rays[i],rays[j]))
    rays = [rays[0]]+[combine(direction(det(rays[0],r)),r,0,r) for r in rays[1:]]
    order = sorted(range(6), key=cmp_to_key(lambda i,j: -direction(det(rays[i],rays[j]))))
    assert order[0] == 0
    points = []
    for k,l in zip(order,order[1:]+[0]):
        ray = combine(1,rays[k],1 if l else -1,rays[l])
        sides = [direction(det(ray,combine(1,v,-1,base))) for v in vertices[:6]]
        assert all(sides)
        hits = [i for i in range(6) if sides[i]!=sides[(i+1)%6]]
        assert len(hits)==2
        for event in (k,l):
            i,j = hits
            if event not in (i,(i+1)%6):
                i,j = j,i
            assert event in (i,(i+1)%6)
            assert event not in (j,(j+1)%6)
            pt = envelope(i,j,event)
            if not points or points[-1]!=pt:
                points.append(pt)
    if points[-1]==points[0]:
        points.pop()
    assert len(points)==9
    chain = []
    for m,n,w in points:
        coords = (m+w*x,n+w*(d-x-z),w*d)
        degree = max(max(map(sum, f)) for f in coords)
        raw = tuple(evaluate(f,degree) for f in coords)
        assert all(f.evaluate(t,0)==0 for f in raw)
        chain.append(primitive(tuple(f.exquo(t) for f in raw), True))

    # Area by a fan, with the first denominator kept outside the running sum.
    anchor = chain[0]
    total, product = S.zero, S.one
    for p,q in zip(chain[1:],chain[2:]):
        total = total*q[2] + det3(anchor,p,q)*product
        product *= p[2]
    full = product*anchor[2]*chain[-1][2]
    gap = total+16*full
    report(row,gap)
    if row=="025":
        bad = gap-full
        value = bad.evaluate([(t,0),(a,1),(b,1)])
        assert value<0
        print("rejected 15 at (0,1,1):",value,"negative terms",sum(c<0 for c in bad.values()))


def det3(p,q,r):
    return sum(i*j for i,j in zip(p,cross(q,r)))


if __name__ == "__main__":
    print("case terms degrees minimum")
    corner(False)
    corner(True)
    coverage()
    for row in rows:
        chamber(row)
