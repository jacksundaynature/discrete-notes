"""Numerical checks in half-plane and hyperboloid coordinates."""
import cmath
from fractions import Fraction
from math import factorial
from math import acosh, asinh, cosh, exp, log, pi, sinh, sqrt, tanh


def dist(z, w):
    return 2 * asinh(abs(z - w) / (2 * sqrt(z.imag * w.imag)))


def point(r, t):
    return exp(t) * complex(tanh(r), 1 / cosh(r))


def quotient(z, w, length):
    # This finite range is used only on the bounded samples below.
    return min(dist(z, w * exp(k * length)) for k in range(-5, 6))


def midpoint(z, w):
    # Normalize the sum of two unit future vectors.
    def vector(v):
        return ((abs(v)**2 + 1) / (2*v.imag), v.real/v.imag,
                (abs(v)**2 - 1) / (2*v.imag))
    a, b, c = [x+y for x, y in zip(vector(z), vector(w))]
    return complex(b, sqrt(a*a-b*b-c*c)) / (a-c)


def rejected(test, name):
    try:
        test()
    except AssertionError:
        print("rejected:", name)
        return
    raise RuntimeError("control accepted: " + name)


def series_bounds(x, odd=False):
    # For 0 <= x <= 1.15, each tail ratio is below 1/2.
    assert 0 <= x <= Fraction("1.15")
    terms = [x**k / factorial(k) for k in range(int(odd), 14, 2)]
    lower = sum(terms[:-1])
    return lower, lower + 2 * terms[-1]


def ball_bounds():
    c, e, b, h, t = [series_bounds(Fraction(x))
                     for x in ("1", ".49", "1.15", ".5", ".01")]
    s = series_bounds(Fraction(".01"), odd=True)
    for i in (0, 1):
        # Use the opposite bound for the denominator.
        j = 1 - i
        mid_squared = (c[i]*h[i]*t[i])**2 / (1 + (c[j]*s[j])**2)
        assert Fraction("1.731") < c[i]*e[i] < Fraction("1.733")
        assert Fraction("1.737") < b[i] < Fraction("1.738")
        assert Fraction("1.739")**2 < mid_squared < Fraction("1.740")**2
    print("ball: rational enclosures verified for all three cosines")


def ball(radius):
    p, q = point(1, .49), point(1, .51)
    m = midpoint(p, q)
    assert dist(p, q) < min(dist(p, q*exp(k)) for k in range(-5, 6) if k)
    a, b, c = [quotient(v, 1j, 1) for v in (p, q, m)]
    half = dist(p, q) / 2
    predicted = cosh(1)*cosh(.5)*cosh(.01)/cosh(half)
    assert abs(cosh(c) - predicted) < 1e-12
    assert cosh(c) - cosh(1)*cosh(.5)/cosh(half) > 8e-5
    assert max(a, b) < radius < c
    print("ball: endpoint %.9f, midpoint %.9f" % (a, c))


def annulus(slope):
    def gap(t):
        image = 1 + slope * (cmath.exp(2j*pi*t) - 1)
        lift = 1j * cmath.exp(cmath.log(image) / (1j*pi))
        return quotient(point(0, t), point(2, 0), 1) - quotient(lift, 1j, 2) - 2

    h = .001
    assert max(gap(-h), gap(h)) < -1e-5
    assert abs(gap(0)) < 1e-12 and gap(.5) > .1
    for k in range(-12, 13):
        lo, hi = sorted((-h, h+k))
        assert any(lo <= j/2 <= hi for j in (0, -1))
    print("annulus: gaps %.10f, %.10f, %.10f, %.10f" %
          (gap(-h), gap(h), abs(gap(0)), gap(.5)))


def cusp(limit):
    y0, height, h = .25, .5, .0001
    y = sqrt(height**2-h**2)
    center = exp(-2*pi*height)
    level = log(height/y0)

    def gap(w):
        source = min(dist(w, k+1j*y0) for k in range(-15, 16))
        image = 1 + .05 * (cmath.exp(2j*pi*w)-center)
        lift = 1j * cmath.exp(cmath.log(image) / (1j*pi))
        return source - quotient(lift, 1j, 2) - level

    p, q = -h+1j*y, h+1j*y
    assert max(gap(p), gap(q)) < -1e-7
    assert abs(gap(midpoint(p, q))) < 1e-12
    gaps = [gap(midpoint(p, q+k)) for k in range(-12, 13) if k or not limit]
    assert min(gaps) > .1
    print("cusp: endpoint gap %.9f, smallest nonzero-winding midpoint gap %.9f"
          % (gap(p), min(gaps)))


def off_axis(limit):
    length, t = .5, .24
    level = acosh(cosh(.3)*cosh(.25))
    upper = acosh(sqrt((1 + exp(length))/2))
    assert log((1 + exp(length))/2)/2 < length/2 < level < upper
    if limit:
        print("off-axis: lower %.6f, level %.6f, upper %.6f" %
              (length/2, level, upper))
    r = acosh(cosh(level)/cosh(t))
    x = point(r, t)
    assert sinh(.25) < tanh(.3) and sinh(r)**2 < tanh(t)

    def disk(z, a):
        return (z-a)/(z-a.conjugate())

    def back(v, a):
        return (a-a.conjugate()*v)/(1-v)

    normal = disk(1j, x)
    tangent = 1j * normal/abs(normal)
    p, q = [back(sign*tangent*tanh(.0001/2), x) for sign in (-1, 1)]
    margins = []
    for start, end in ((p, q), (q, p)):
        for k in range(1 if limit else 0, 13):
            direction = disk(exp(k*length)*end, start)
            assert dist(start, exp(k*length)*end) > .005
            witness = back(tanh(.005/2)*direction/abs(direction), start)
            margins.append(quotient(witness, 1j, length) - level)
    assert min(margins) > .0005
    print("off-axis: smallest sampled excess %.8f" % min(margins))


def rays(level):
    length = .5
    start = acosh(cosh(level)/cosh(length/2))
    assert sinh(length/2) < tanh(start)
    margins = []
    for j in range(21):
        for k in range(21):
            w = point(start + j/10, (k-10)*length/20)
            a = 1j
            # Differentiate distance to one active center by a centered difference.
            step = 1e-5
            fall = (dist(complex(w.real, w.imag*exp(-step)), a)
                    - dist(complex(w.real, w.imag*exp(step)), a)) / (2*step)
            speed = tanh(dist(w, exp(length)*w)/2)
            margins.append(fall - speed)
    print("ray: minimum sampled margin %.7f" % min(margins))
    assert min(margins) > 0


ball_bounds()
ball(1.15)
annulus(.01)
cusp(True)
off_axis(True)
rays(2)
rejected(lambda: ball(1.14), "ball too small")
rejected(lambda: ball(1.16), "ball too large")
rejected(lambda: annulus(0), "constant at the target mark")
rejected(lambda: cusp(False), "positive excess required also at winding zero")
rejected(lambda: off_axis(False), "long witness on the short segment")
rejected(lambda: rays(acosh(cosh(.30)*cosh(.25))), "radial comparison alone")
