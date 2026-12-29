"""Local tests of the corrected primitive in normalized coordinates."""
from cmath import phase
from itertools import product
from math import sqrt


def make_map(a, b, c, e):
    def g(z):
        v = e*(z-1)/(z+1)
        return (c+v)/(1+c.conjugate()*v)

    def p(z):
        f = (z-1)/(z+1)*g(z)
        return 1j*b + a*(1+f)/(1-f)

    return p, g


def integrate(p, lam):
    # Composite Simpson rule on the actual segment.
    m = 128
    values = [(lam/p(1 + lam*(k/m))).imag for k in range(m+1)]
    return (values[0]+values[-1]+4*sum(values[1::2])+2*sum(values[2:-1:2]))/(3*m)


def correction(z, step):
    return (phase(step) - phase(2+step/z.real))/2


def check():
    failures = [0, 0]
    total = 0
    for a, b, t, e in product([1/16, 1/64, 1/256], [-1/16, 0, 1/16],
                              [-64, -4, -1, 0, 1, 4, 64], [0, 0.5j, -1, 1]):
        c = (1 + 1j*t)/(1 - 1j*t)
        if e:
            c *= 0.875
        lam = complex(a, b)
        w = 1 + lam
        p, g = make_map(a, b, c, e)
        assert abs(p(1) - lam) < 1e-15
        r = abs(lam)/sqrt(w.real)
        s = abs(p(w))/sqrt(w.real*(w+p(w)).real)
        defect = a*(1-g(w).real)
        if t == e == 0:
            assert abs(r-s) < 1e-15 and abs(integrate(p, lam)) < 1e-15
            continue
        assert r-s >= abs(lam)*defect/3 > 0
        dh = integrate(p, lam)
        dg = correction(w, p(w)) - correction(1, lam)
        assert abs(dh+dg) <= 60*(r-s)
        failures[0] += abs(dh-dg) > 60*(r-s)
        failures[1] += abs(dh) > 60*(r-s)
        total += 1
    assert all(failures)
    print("Steps:", total)
    print("Rejected reversed sign:", failures[0])
    print("Rejected omitted correction:", failures[1])


if __name__ == "__main__":
    check()
