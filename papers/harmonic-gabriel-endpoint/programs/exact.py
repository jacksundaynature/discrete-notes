"""Rational tests. Powers with denominator three are compared by cubing."""
from fractions import Fraction as Q
from itertools import product


def check(condition, name):
    if not condition:
        raise ArithmeticError(name)


def circle(t):
    return ((1-t*t)/(1+t*t), 2*t/(1+t*t))


def dot(u, v):
    return u[0]*v[0] + u[1]*v[1]


def sub(u, v):
    return u[0]-v[0], u[1]-v[1]


def poisson(z, pole):
    d = sub(z, pole)
    return (1-dot(z, z))/dot(d, d)


units = [circle(Q(i, 4)) for i in range(-8, 9)] + [(Q(-1), Q(0))]
radii = [Q(1, 18), Q(1, 2), Q(9, 10), Q(511, 512)]
count = 0
for r, direction, tangent, pole in product(radii, units[::3], units, units[::4]):
    z = (r*direction[0], r*direction[1])
    a = abs(dot(z, tangent))
    h = (1-dot(z, z))/2
    v = sub(z, pole)
    d2 = dot(v, v)
    x = 1-dot(z, pole)
    turn = abs(v[0]*tangent[1]-v[1]*tangent[0])/d2
    b = max(1, a**3/h)
    check(h <= x and x**2 <= d2, "distance")
    check(b**2*h**2 <= h**2 + a**6, "cubic weight cost")
    check(a**3 <= b*h, "weighted tangent")
    remainder = poisson(z, pole)-1-2*turn
    check(max(0, remainder)**2*d2 <= 4*a*a, "kernel decomposition")
    count += 1
print("exact kernel and weight cases", count)

pairs = 0
for i, pole in product(range(1, 100), units):
    x = Q(i, 100)
    pair = (poisson((x, 0), pole)+poisson((-x, 0), pole))/2
    bound = (1+x*x)/(1-x*x)
    check(pair <= bound and ((pair == bound) == (pole[1] == 0)), "pair")
    pairs += 1
print("exact diameter cases", pairs)

for n in (18, 17):
    r = Q(1, n)
    m = (1+r)/(1-r)
    c = (2-2*r/(1-r*r))/m
    print("radius", r, "gap", 2*c-3*m)
    check((2*c > 3*m) == (n == 18), "radius control")

# At p=2/3, H=1/512 and |a|=1/2, cubing removes the radicals.
a = Q(1, 2)
h = Q(1, 512)
rhs = 1+a*a*64
check((a*a/h)**2 > rhs**3, "quadratic control was accepted")
check((a**3/h)**2 <= rhs**3, "cubic bound")
print("rejected quadratic cost bound at p=2/3")
print("PASS")
