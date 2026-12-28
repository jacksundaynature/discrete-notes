"""Exact Galerkin check, using squared frequency and solid harmonic polynomials."""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, prod


def add(*terms):
    out = {}
    for p in terms:
        for k, v in p.items():
            out[k] = out.get(k, 0) + v
    return {k: v for k, v in out.items() if v}


def scale(s, p):
    return {k: v*s for k, v in p.items() if v*s}


def mul(p, q):
    out = {}
    for (a,b,c), u in p.items():
        for (x,y,z), v in q.items():
            k = a+x,b+y,c+z
            out[k] = out.get(k, 0) + u*v
    return out


def diff(p, i):
    out = {}
    for k, v in p.items():
        if k[i]:
            key = list(k)
            key[i] -= 1
            out[tuple(key)] = v*k[i]
    return out


def odd(n):
    return prod(range(1, n+1, 2))


@lru_cache(None)
def moment(k):
    if any(t%2 for t in k):
        return Q(0)
    return Q(prod(odd(t-1) for t in k), odd(sum(k)+1))


def inner(p, q):
    return sum(u*v*moment((a+x,b+y,c+z)) for (a,b,c), u in p.items()
               for (x,y,z), v in q.items())


axes = range(3)
X = [{tuple(int(i == j) for i in axes): Q(1)} for j in axes]
one = {(0,0,0): Q(1)}


def harmonic(l, m, phase):
    # Seed Re or Im of (x+iy)^m and solve the Laplace equation by z powers.
    seed = {(m-j,j,0): Q(comb(m,j)*(-1)**(j//2))
            for j in range(phase,m+1,2)}
    out = {}
    for i in range((l-m)//2+1):
        a = l-m-2*i
        out = add(out, mul(seed, {(0,0,a): Q(1)}))
        if a >= 2:
            seed = scale(Q(-a*(a-1),4*(i+1)*(m+i+1)),
                         mul(seed, add(mul(X[0],X[0]),mul(X[1],X[1]))))
    assert not add(*(diff(diff(out,i),i) for i in axes))
    return out


def basis(l):
    return [harmonic(l,m,p) for m in range(l+1) for p in range(min(m,1)+1)]


def grad(h,l):
    return [add(diff(h,i),scale(-l,mul(h,X[i]))) for i in axes]


def rot(h):
    return [add(mul(X[i-2],diff(h,i-1)),scale(-1,mul(X[i-1],diff(h,i-2))))
            for i in axes]


def dot(a,b):
    return add(*(mul(x,y) for x,y in zip(a,b)))


def run(parts,c):
    f = add(*parts.values())
    df = [add(*(grad(h,l)[i] for l,h in parts.items())) for i in axes]
    mean2 = inner(f,f)
    s = 2*c
    # p(r)=r*j_l(sqrt(s)*r)/j_l(sqrt(s)), p(1)=1.
    # Taylor coefficients in the relative eigenvalue, from the radial ODE.
    a = 1-c
    b = (-s-a)/4
    ratios = [0,Q(0)]
    for l in range(2,max(parts)+2):
        ratios.append(s/(l-ratios[-1])-l)
    sources = [[add(scale(2*a,mul(f,v)),scale(2,mul(X[i],df[j])))
                for j,v in enumerate(grad(X[i],1))] for i in axes]
    # Surface mass matrix of coordinate gradients is (2/3) I.
    A = [[-3*inner(one,g[j])/(2*a) for j in axes] for g in sources]
    assert sum(A[i][i] for i in axes) == 0
    assert A == list(map(list,zip(*A)))
    sq = sum(t*t for row in A for t in row)
    residual = [[add(g[j],*(scale(a*A[i][k],grad(X[k],1)[j]) for k in axes))
                 for j in axes] for i,g in enumerate(sources)]
    direct = -4*mean2+2*b*sq/3-s*sum(A[i][j]*inner(f,grad(X[j],1)[i])
                                     for i in axes for j in axes)
    electric = magnetic = 0
    for l in range(1,max(parts)+2):
        L = l*(l+1)
        for y in basis(l):
            norm = L*inner(y,y)
            for tor in (False,True):
                if l == 1 and not tor:
                    continue
                field = rot(y) if tor else grad(y,l)
                for i,g in enumerate(sources):
                    coeff = -sum(inner(h,v) for h,v in zip(g,field))/norm
                    if coeff:
                        for j in axes:
                            residual[i][j] = add(residual[i][j],scale(coeff,field[j]))
                        if tor:
                            magnetic += coeff*ratios[l]*inner(f,field[i])
                        else:
                            electric += coeff*((L-s)*inner(f,field[i])
                                               +L*inner(y,df[i]))/ratios[l]
    assert not any(inner(h,h) for row in residual for h in row)
    # Add the volume correction for the path R=1+t*f.
    def trace(tor):
        return -(direct+electric+tor)/(2*a)+2*mean2
    return sq/3, trace(magnetic), trace(0)


def predicted(parts,c):
    d = c-1
    u = (1+c/2)/d
    r = [0,Q(0)]
    for i in range(2,max(parts)+2):
        r.append(2*c/(i-r[-1])-i)
    total = split = Q(0)
    for n,h in parts.items():
        if n == 1:
            continue
        m = inner(h,h)
        z = c*r[n]+2*c-4-2*(n+2)*(n+1-c)**2/((2*n+1)*r[n+1])
        if n == 2:
            split = 8*m*u*u/5
            z += (d-1)*4*u*u/5-8*u/5
        else:
            z -= 2*(n-1)*(n+c)**2/((2*n+1)*r[n-1])
        total += m*z/d
    return split,total+split/4


samples = {l:add(*(scale((-1)**i*(i+1),v) for i,v in enumerate(basis(l))))
           for l in range(1,7)}
for c in [Q(37639,10000),Q(941,250)]:
    for degrees in [(1,),(2,),(3,),(4,),(5,),(6,),(1,2,3,4)]:
        parts = {l:samples[l] for l in degrees}
        sq,tr,bad = run(parts,c)
        assert (sq,tr) == predicted(parts,c)
        if degrees == (3,):
            assert bad < 0 < tr
        if degrees == (2,):
            assert sq > 0 and tr-sq/4 != tr
    print(c, "degrees 1 to 6 and mixed 1+2+3+4 matched, both controls rejected")
