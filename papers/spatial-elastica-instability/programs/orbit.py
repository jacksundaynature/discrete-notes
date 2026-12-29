"""Floating-point experiment. No part of the proof depends on this run."""
from math import sin, cos, sqrt, pi

a, K, H = 0.8013007881336113, 0.10297864420756266, 11.894063617456735
c = sqrt(1-a*a)


def dot(x, y):
    return sum(v*w for v, w in zip(x, y))


def rhs(state):
    u, speed, phi = state
    z = a - (2*K/3)*(u**1.5-1)
    k = K*sqrt(u)
    return speed, k*z + c*c/u**3, c*k/(u*(1-z*z))


def step(x, h):
    def move(v, dt):
        return tuple(t+dt*w for t, w in zip(x, v))
    k1 = rhs(x)
    k2 = rhs(move(k1, h/2))
    k3 = rhs(move(k2, h/2))
    k4 = rhs(move(k3, h))
    return tuple(t+h*(b+2*d+2*f+g)/6 for t,b,d,f,g in zip(x,k1,k2,k3,k4))


def sample(n):
    h = 6*H/n
    state = (1., 0., 0.)
    points = []
    for i in range(n+1):
        u, v, phi = state
        z = a - (2*K/3)*(u**1.5-1)
        r = sqrt(1-z*z)
        x, y = cos(phi), sin(phi)
        points.append(((r*x,r*y,z), [(-y,x,0.),(-z*x,-z*y,r)]))
        if i == n//3:
            drift = abs(phi-4*pi/3)
        for substep in range(8):
            state = step(state, h/8)
    gap = max(abs(x-y) for x,y in zip(points[0][0],points[-1][0]))
    mean = max(abs(sum(row[0][j] for row in points[:-1]))/n for j in range(3))
    return points[:-1], h, drift, gap, mean


def inertia(points, h, sigma):
    # Hessian of the normalized polygonal tangent energy plus sigma times mass.
    # Border the matrix by three mean constraints and eliminate in path order.
    n = len(points)
    size = 2*n
    rows = [dict() for _ in range(size+3)]

    def add(i, j, value):
        if i > j:
            i, j = j, i
        rows[i][j] = rows[i].get(j, 0.)+value

    for i,(t,frame) in enumerate(points):
        j = (i+1)%n
        s, other = points[j]
        diff = tuple((y-x)/h for x,y in zip(t,s))
        k = sqrt(dot(diff,diff))
        for l,v in enumerate(frame):
            idx = 2*i+l
            add(idx,idx,h*(sigma+K*K*t[2]))
            for b in range(3):
                add(idx,size+b,h*v[b])
        fields = [(2*i+l,tuple(-x/h for x in v),t,1) for l,v in enumerate(frame)]
        fields += [(2*j+l,tuple(x/h for x in v),s,-1) for l,v in enumerate(other)]
        for l,(idx,v,base,sign) in enumerate(fields):
            add(idx,idx,sign*k*dot(diff,base))
            for col,w,_,_ in fields[l:]:
                add(idx,col,h*(k*dot(v,w)+dot(diff,v)*dot(diff,w)/k))
    negatives = 0
    for i,row in enumerate(rows):
        pivot = row.pop(i)
        assert abs(pivot)>1e-10
        negatives += pivot < 0
        items = sorted(row.items())
        for l,(j,v) in enumerate(items):
            for k,w in items[l:]:
                add(j,k,-v*w/pivot)
    return negatives-3


for n in (600,1200,2400):
    points,h,drift,gap,mean = sample(n)
    lower = inertia(points,h,0.0001)
    upper = inertia(points,h,-0.0001)
    print(f'n={n} angle_error={drift:.3e} tangent_gap={gap:.3e} mean_error={mean:.3e} counts={lower},{upper}')
    assert max(drift,gap,mean)<1e-5 and 2 <= lower <= upper
    if n == 2400:
        assert inertia(points,h,5.) == 0
print('Large positive mass shift removes negative directions.')
