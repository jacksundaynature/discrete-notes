"""Direct periodic quadrature. Integers are only used for support tests."""
from math import sin, cos, pi, fsum
from itertools import product

def mean(f, n=257):
    return fsum(f(2*pi*i/n) for i in range(n))/n

def check(a, b):
    # A translated cycle and a centered cycle with a sheared phase response.
    c = lambda t: cos(t)
    shifted = lambda t: 1 + c(t)
    zx = lambda t: -sin(t) + .4*(-2*c(t)+sin(t))*c(t)
    def average(x, z):
        return mean(lambda t: z(t)*(x(t+a)*x(t+b)-x(t)**2))
    assert abs(average(shifted, lambda t: -sin(t))-(sin(a)+sin(b))/2)<1e-12
    translated = average(shifted, lambda t: -sin(t)-.5*c(t))
    assert abs(translated-(sin(a)+sin(b)-.5*(cos(a)+cos(b)-2))/2)<1e-12
    target = (6-4*cos(a-b)-2*cos(a+b)-sin(a+b))/20
    assert abs(average(c, zx)-target)<1e-12
    assert abs(average(c, lambda t: -sin(t)+.5*c(t)))<1e-12
    def probe(t):
        return -sin(t)*(shifted(t+a)**2-shifted(t)**2)*(shifted(t+b)**2-shifted(t)**2)
    value = mean(probe)
    def cross(u, v):
        return (sin(2*v-u)+sin(u)-sin(2*v))/4
    assert abs(value-cross(a,b)-cross(b,a))<1e-12
    if a == b:
        assert abs(value-sin(a)*(1-cos(a)))<1e-12
    return value

grid = [2*pi*i/24 for i in range(24)]
values = {(a,b): check(a,b) for a,b in product(grid, repeat=2)}
assert abs(values[0,0])<1e-12 and abs(values[pi,pi])<1e-12
assert abs(values[pi/2,pi/2])>.49
mixed = fsum(v*sin(2*a-b) for (a,b),v in values.items())/len(values)
assert abs(mixed-.125)<1e-12
print("24 x 24 lags, 257 samples: translated product and probe, shear, radial control OK")
print("equal lags 0, pi/2, pi: 0, 1, 0; mixed sine moment 1/8")
for j, a in enumerate(grid):
    b = grid[(j+12)%24]
    assert abs(values[a,b]+sin(2*a)/2)<1e-12
assert abs(values[grid[3],grid[15]]+0.5)<1e-12
print("opposite senders: 24 lags agree with -sin(2a)/2; (pi/4, 5pi/4) gives -1/2")

# An independent test of first detection, including receiver factors and repeats.
for m in range(2, 15, 2):
    support = {0}
    for degree in range(1,m+1):
        support = {j+k for j in support for k in (-m,-1,1,m)}
        if degree%2 == 0:
            assert bool(support.intersection({-1,1})) == (degree == m)
    def witness(t):
        def h(u):
            return cos(m*u)*cos(u)**(m-1)
        return -sin(t)*(h(t+pi/2)-h(t))
    assert abs(mean(witness)-2.0**(-m))<1e-12
    assert abs(mean(lambda t: -sin(t)*cos(m*t)*cos(t)**(m-1)))<1e-12
print("even m = 2,...,14: support threshold and lagged monomial OK")

# A transverse coordinate with constant sensitivity needs receiver modulation
# to see a Fourier mode involving all three phases.
def mixed_moment(modulate):
    def term(a,b):
        def integrand(t):
            return (cos(t) if modulate else 1)*(cos(t+a)-cos(t))*(cos(t+b)**2-cos(t)**2)
        return mean(integrand, 31)*cos(a-2*b)
    return fsum(term(a,b) for a,b in product(grid,repeat=2))/len(grid)**2
assert abs(mixed_moment(False))<1e-12
assert abs(mixed_moment(True)-1/16)<1e-12
print("constant transverse response: mixed cosine moment 0 -> 1/16")
