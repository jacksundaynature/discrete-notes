"""Exact sphere integrals from the coefficients of the boundary one-form."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import prod


class Poly(dict):
    def __add__(self, other):
        out = Poly(self)
        for powers, v in other.items():
            out[powers] = out.get(powers, 0) + v
        return Poly({p: v for p, v in out.items() if v})

    def __rmul__(self, c):
        return Poly({p: c*v for p, v in self.items() if c*v})

    def __mul__(self, other):
        out = Poly()
        for a, v in self.items():
            for b, w in other.items():
                p = tuple(i+j for i, j in zip(a, b))
                out[p] = out.get(p, 0) + v*w
        return out

    def diff(self, i):
        out = Poly()
        for p, v in self.items():
            if p[i]:
                q = list(p)
                q[i] -= 1
                out[tuple(q)] = p[i]*v
        return out


@lru_cache(None)
def moment(p):
    if any(i % 2 for i in p):
        return Q(0)
    return Q(prod(prod(range(1, i, 2)) for i in p), prod(range(1, sum(p)+2, 2)))


def avg(h):
    return sum(v*moment(p) for p, v in h.items())


def scale(h, v):
    return [h*a for a in v]


def add(*vs):
    return [sum(row, Poly()) for row in zip(*vs)]


def dot(v, w):
    return sum((a*b for a, b in zip(v, w)), Poly())


def grad(h):
    return [h.diff(i) for i in range(3)]


def surface(h):
    d = grad(h)
    return add(d, scale(-1*dot(x, d), x))


def lap(h):
    return sum((h.diff(i).diff(i) for i in range(3)), Poly())


x = [Poly({p: Q(1)}) for p in ((1,0,0), (0,1,0), (0,0,1))]
r2 = dot(x, x)
s4 = sum((a*a*a*a for a in x), Poly())
s6 = sum((a*a*a*a*a*a for a in x), Poly())
f = Q(1,16)*(231*s6 + (-315)*r2*s4 + 90*r2*r2*r2)
m = avg(f*f)
assert not lap(f) and avg(f) == 0 and m == Q(9,104)
df = surface(f)
assert avg(dot(df,df)) == 42*m
print("mean square", m, "gradient energy", 42*m)

# Form the transverse part by subtraction, with no scalar rotation potential.
# Test its harmonic extension componentwise using homogeneous polynomials.
for i, y in enumerate(x):
    lower = Q(1,13)*f.diff(i)
    upper = f*y + (-1)*r2*lower
    assert not lap(lower) and not lap(upper)
    dy = surface(y)
    h5 = surface(lower)
    h7 = surface(upper)
    transverse = add(scale(f, dy), scale(Q(1,6), h5), scale(Q(-1,7), h7))
    solid = add(scale(f, grad(y)), scale(Q(1,6)*r2, grad(lower)),
                scale(Q(-1,7), grad(upper)), scale(Q(-11,6)*lower, x))
    assert all(not lap(a) for a in solid)
    assert avg(dot(add(transverse,scale(-1,solid)),add(transverse,scale(-1,solid)))) == 0
    assert not dot(x, solid)
    assert not sum((a.diff(j) for j,a in enumerate(solid)), Poly())

    # Independent variables K, 1/d5, d6, 1/d7. Interpolation grid for
    # degrees (2,1,1,1), with additional points for sign controls.
    for K, z5, d6, z7 in product((0,4,7), (0,Q(1,5)), (0,6), (0,Q(1,7))):
        a = 1-Q(K,2)
        c5, c7 = 1+Q(K,12), 1-Q(K,14)
        pol = add(scale(-c5,h5), scale(-c7,h7))
        tor = scale(Q(K,2),transverse)
        first = add(scale(a*f,dy), scale(y,df), pol, tor)
        assert avg(dot(first,first)) == 0
        if K and not (z5 or z7 or d6):
            wrong = add(first,scale(-2,tor))
            assert avg(dot(wrong,wrong)) > 0
        # Use r times the tangential field, before the cancellations in G.
        radial = (-30*c5*z5)*lower + (-56*c7*z7)*upper
        tangential = add(scale(-c5*(30-K)*z5,h5), scale(-c7*(56-K)*z7,h7),
                         scale(d6,tor))
        second = add(scale(-1*f*f,dy), scale((-2)*f*y + radial,df),
                     scale(f,tangential))
        target = Q(K*d6,2)-2 - Q(6,13)*Q((60+5*K)**2,60)*z5 - Q(7,13)*Q((112-8*K)**2,112)*z7
        for j in range(3):
            value = 3*avg(dot(second,surface(x[j])))/m
            assert value == (target if i==j else 0)
        if K == 7 and z5 and z7 and d6:
            wrong = add(second,scale(-2*d6*f,tor))
            assert 3*avg(dot(wrong,dy))/m != target
print("3 x 3 projection on 24 tuples verified")
print("controls rejected: reversed transverse field and reversed transverse derivative")
