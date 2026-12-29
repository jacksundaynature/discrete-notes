"""Exact disk arithmetic. Points are pairs of fractions."""
from fractions import Fraction as Q
from itertools import combinations

if not __debug__:
    raise RuntimeError("Enable assertions")


def norm(z):
    x, y = z
    return x*x + y*y


def move(a, z):
    # (a+z)/(1+conjugate(a)*z)
    h, k = a
    x, y = z
    c, d = 1+h*x+k*y, h*y-k*x
    return (((h+x)*c+(k+y)*d)/(c*c+d*d), ((k+y)*c-(h+x)*d)/(c*c+d*d))


def power(z, n):
    x, y = z
    a, b = Q(1), Q(0)
    for _ in range(n):
        a, b = a*x-b*y, a*y+b*x
    return a, b


def radial(z):
    u = norm(z)
    assert u < 1
    return (1+u)/(1-u)


def sh(x, y):
    # sinh of the signed distance from x to y on the diameter
    return 2*(y-x)*(1-x*y)/((1-x*x)*(1-y*y))


def chord(values, i, k, j):
    return (sh(grid[k], grid[j])*values[i] + sh(grid[i], grid[k])*values[j])/sh(grid[i], grid[j])


grid = [Q(i, 6) for i in range(-4, 5)]
points = [(Q(0), Q(0)), (Q(1, 2), Q(0)), (Q(0), Q(-1, 3)), (Q(1, 3), Q(2, 5))]
cases = [(b, a) for b in (Q(-2, 3), Q(0), Q(1, 3), Q(1), Q(4))
         for a in (Q(1, 3), Q(1, 2), Q(1), Q(3, 2), Q(3)) if b*(a-1) >= 0]
total = tight = accepted = 0
for p in points:
    segment = [move(p, (x, Q(0))) for x in grid]
    u = list(map(radial, segment))
    for a in points:
        for b in points:
            for n in range(5):
                v = [radial(move(b, power(move(a, z), n))) for z in segment] if n else [radial(b)]*len(grid)
                for i, k, j in combinations(range(len(grid)), 3):
                    assert u[k] == chord(u, i, k, j)
                    lower = chord(v, i, k, j)
                    assert v[k] >= lower
                    assert (v[k] == lower) == (n == 1)
                    total += 1
                    tight += v[k] == lower
                    for shift, scale in cases:
                        if u[i]+shift < scale*(v[i]+shift) and u[j]+shift < scale*(v[j]+shift):
                            accepted += 1
                            assert u[k]+shift < scale*(v[k]+shift)
print("triples", total, "equalities", tight)
print("valid parameter pairs", len(cases), "accepted endpoint tests", accepted)


def witness(p, q, degree, scale, shift):
    gaps = []
    for x in (-Q(1, 3), Q(0), Q(1, 3)):
        z = move((0, p), (x, 0))
        w = move((0, -p), z)
        image = move((0, q) if degree == 1 else (q, 0), power(w, degree))
        gaps.append(scale*(radial(image)+shift)-(radial(z)+shift))
    assert gaps[0] == gaps[2] > 0 and gaps[1] == 0
    print("rejected control", degree, *gaps)


witness(Q(1, 2), Q(0), 1, Q(2), -Q(1, 3))
for degree in (1, 2):
    witness(Q(1, 3), Q(3, 4), degree, Q(1, 2), Q(15, 14))

for at_jump in (False, True):
    def weight(z):
        c = radial(z)
        return 2*c if c > Q(5, 4) or (at_jump and c == Q(5, 4)) else c

    flags = []
    for x in (-Q(1, 3), Q(0), Q(1, 3)):
        flags.append(3*weight(move((0, Q(1, 2)), (x, 0))) < 8*weight(move((0, Q(1, 3)), (x, 0))))
    assert flags == [True, at_jump, True]
    print("jump included", at_jump, "membership", *flags)
