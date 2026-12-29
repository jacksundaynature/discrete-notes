"""Exact real Schur samples and floating-point samples of disk geodesics."""
from fractions import Fraction as Q
from math import asinh, cos, sin, sqrt, tanh


def phi(a, z):
    return (z-a)/(1-a.conjugate()*z)


def schur(data):
    values = {}
    for z, w in data:
        if abs(z) >= 1 or abs(w) >= 1 or values.setdefault(z, w) != w:
            return False
    while values:
        a, b = values.popitem()
        values = {z: phi(b, w)/phi(a, z) for z, w in values.items()}
        for w in values.values():
            if abs(w) >= 1:
                return abs(w) == 1 and all(y == w for y in values.values())
    return True


nodes = [Q(j, 7) for j in range(-5, 6)]
for f in (lambda x: x, lambda x: x*x, lambda x: phi(Q(1, 3), x)**3,
          lambda x: Q(1, 4)):
    pairs = [(x, f(x)) for x in nodes]
    assert schur(pairs) and schur(pairs[::-1] + pairs)
    assert not schur(pairs + [(nodes[0], Q(6, 7))])
assert not schur([(Q(0), Q(0)), (Q(1, 3), Q(1, 2))])
assert not schur([(Q(0), Q(1, 3)), (Q(1, 2), Q(1, 2)), (Q(0), Q(0))])
assert not schur([(Q(1, 2), Q(0)), (Q(1, 3), Q(1, 3)), (Q(0), Q(0))])
print("Schur: 8 feasible lists, 7 infeasible controls")


def distance(a, b):
    return 2 * asinh(abs(a-b)/sqrt((1-abs(a)**2)*(1-abs(b)**2)))


def sample(level):
    count = 0
    for a in (0, .3j, -.5):
        for b in (0, .5, -.6j):
            for f in (lambda z: z*z, lambda z: phi(.4j, z),
                      lambda z: .8*phi(.25, z)**3, lambda z: .6j):
                def gap(z):
                    return distance(z, a) - distance(f(z), b) - level

                for j in range(24):
                    direction = complex(cos(j*.25), sin(j*.25))
                    line = [phi(-.2j, direction*tanh(k/20)) for k in range(-30, 31)]
                    indices = [i for i, z in enumerate(line) if gap(z) < -1e-8]
                    if len(indices) >= 2:
                        count += 1
                        assert all(gap(z) < 0 for z in line[indices[0]:indices[-1]+1])
    return count


for mu in (-1, -.25, 0):
    print("level %g: %d sampled intervals" % (mu, sample(mu)))

# At positive level a zero of the target distance can split a diameter.
def positive(t):
    z = 1j*tanh(t/2)
    return distance(z, tanh(.5)) - distance(.5*z, 0) - 1


assert positive(-.01) < 0 and positive(.01) < 0
assert abs(positive(0)) < 1e-12
print("positive-level control: excluded center between included endpoints")
