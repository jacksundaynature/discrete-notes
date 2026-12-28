"""Numerical cross-checks. Run without optimization so controls stay enabled."""
import math
from fractions import Fraction as Q

import mpmath as mp
from scipy.integrate import quad
from scipy.optimize import brentq

if not __debug__:
    raise RuntimeError("Use Python without -O")
mp.mp.dps = 38
half = mp.pi / 2


def radial(h, tau, a):
    # Integrate the increasing branch via the turning polynomial.
    den = 2 * (1 + h*h)
    mid = (1 + 2*a*h*h) / den
    rad = mp.sqrt(1 + 4*h*h*a*(1-a)) / den
    split = mp.acos((mid-a)/rad)

    def velocity(u):
        t = mid - rad*mp.cos(u)
        return h*(t-a)*mp.sqrt((1-t+tau*tau*t)/t)/(2*tau*(1-t)*mp.sqrt(1+h*h))

    return -mp.quad(velocity, [0, split]), mp.quad(velocity, [split, mp.pi])


def angle(h, tau, a):
    # Solve the quadratic for tan(rho) at signed tangent sine.
    def speed(x):
        y = mp.sin(x)
        r = mp.sqrt(y*y+4*h*h*a*(1-a))
        tangent = (r+y)/(2*h*(1-a))
        t = tangent**2/(1+tangent**2)
        return y*mp.sqrt(t*(1-t+tau*tau*t))/(tau*r)

    return -mp.quad(speed, [-half, 0]), mp.quad(speed, [0, half])


def spectral(h, tau, a):
    def kernel(u):
        x = tau*tau + u*u
        return -2*h*u*u/(x+h*h*(1-a+a*x)**2)**mp.mpf("1.5")
    return mp.quad(kernel, [0, 1, mp.inf])


def require(value, low, high):
    if not low < value < high:
        raise ValueError("outside bounds")


def reject(value, low, high):
    try:
        require(value, low, high)
    except ValueError:
        return
    raise AssertionError("negative control accepted")


def check_examples():
    cases = [
        ("1.5", ".65", ".97", 25, 31), ("1.5", ".65", ".99", -34, -20),
        ("1", ".15", ".51", 420, 425), ("1", ".15", ".53", -484, -478),
        ("1", ".05", ".501", 150, 164), ("1", ".05", ".51", -1125, -1110)]
    for row in cases:
        h, tau, a = map(mp.mpf, row[:3])
        lo, hi = row[3:]
        minus, plus = radial(h, tau, a)
        value = (plus-minus)*10000
        require(value, lo, hi)
        reject(-value, lo, hi)
        print(*row[:3], "scaled half-period", mp.nstr(value, 10))
    for params in [("0.24", "0.09", "0.46"), ("1", ".15", ".52"),
                   ("1.5", ".65", ".99"), ("4", "1", ".35"), ("2", "2.5", ".8")]:
        h, tau, a = map(mp.mpf, params)
        pair = radial(h, tau, a)
        for lhs, rhs in zip(pair, angle(h, tau, a)):
            require(abs(lhs-rhs), -1, mp.mpf("1e-27"))
        def period(b):
            minus, plus = radial(h, tau, b)
            return 2*tau*(plus-minus)
        step = mp.mpf("1e-10")
        slope = (period(a+step)-period(a-step))/(2*step)
        target = spectral(h, tau, a)
        require(abs(slope/target-1), -1, mp.mpf("1e-15"))
        reject(abs(slope/target+1), -1, mp.mpf("1e-15"))
    print("5 branch pairs and 5 energy derivatives agree")
    A, B, P = Q(62,169), Q(231,169), Q(4,13)
    assert (A-B*P*Q(7,9))/2-P*A*A/4 == Q(10607,1113879)
    assert Q(36,25) < Q(338,231)
    print("rational band margins verified")


def width_test():
    # Rationalize the difference to retain the thin interval at small h.
    def limit(lam):
        return mp.quad(lambda w: lam*(1-w*w)/(2*(mp.sqrt(1+lam*w*w)+1)), [0, 1])
    lam = mp.findroot(lambda v: limit(v)-1, (6, 9))
    b = mp.sqrt(lam)
    require(abs((2*lam-1)*mp.asinh(b)-3*b*mp.sqrt(1+lam)), -1, mp.mpf("1e-30"))
    reject(limit(6), .999, 1.001)
    print("limiting coefficient", mp.nstr(2*lam, 13), "integral at lambda=6", mp.nstr(limit(6), 10))

    def integrate(fun, end):
        return quad(fun, 0, end, epsabs=1e-12, epsrel=1e-12, limit=200)[0]

    for h in (.01, .001, .0001, 1.e-12, 1.e-40):
        # y = h sinh u in the endpoint equation, with the last arc in x.
        def endpoint(tau):
            def left(u):
                return math.hypot(tau, math.sinh(u))/(math.cosh(u)*math.sqrt(1-(h*math.sinh(u))**2))
            def right(x):
                return math.hypot(tau*h, math.sin(x))/(h*h+math.sin(x)**2)
            return (integrate(left, math.asinh(.5/h)) +
                    integrate(lambda x: right(x+math.pi/6), math.pi/3))

        upper = h*brentq(lambda j: math.pi*j-2*endpoint(j*h), .1, 200)
        def difference(lam_test, tau):
            a = 1/(1+lam_test*tau*tau)
            p = 2*h*a*math.sqrt(lam_test)*tau
            def integrand(u):
                w = math.exp(-2*u)
                v2 = lam_test*tau*tau*w
                return math.sinh(u)*w*(lam_test/(math.sqrt(1+lam_test*w)+1)-lam_test*tau*tau)/(
                    (1+v2)*math.sqrt(1-(p*math.sinh(u))**2))
            # Truncate the long hyperbolic tail at 35
            # for small p. On the last arc use x itself.
            def tail(x):
                y = math.sin(x+math.pi/6)
                r = math.hypot(y,p)
                w = (p/(r+y))**2
                return y/r*w/p*(lam_test/(math.sqrt(1+lam_test*w)+1)-lam_test*tau*tau)/(1+lam_test*tau*tau*w)
            return (integrate(integrand, min(35, math.asinh(.5/p))) +
                    integrate(tail, math.pi/3)-math.atan(p)/p)

        def scaled_gap(tau):
            lam_test = brentq(lambda v: difference(v,tau), 4, 12)
            d = lam_test*tau*tau/(1+lam_test*tau*tau)
            def kernel(w):
                x = tau*tau+math.exp(w)
                u = d+(1-d)*x
                q = math.hypot(math.sqrt(x), h*u)
                r = math.hypot(math.sqrt(x), h*x)
                return math.exp(1.5*w)*(x+u)/((x*q+u*r)*q*r)
            # Rationalized affine average, x = T + exp(w).
            length = 2*math.log(1/h)
            mass = sum(quad(kernel, x, y)[0] for x,y in
                       [(2*math.log(tau)-40, 2*math.log(tau)), (2*math.log(tau), 0),
                        (0, length), (length, length+40)])
            return h*d*mass/upper**3
        def residual(j):
            tau = upper*(1-j*upper**2)
            slope_term = 2*(endpoint(upper)-endpoint(tau))*h/upper**3
            return math.pi*j-scaled_gap(tau)-slope_term

        ratio = brentq(residual, 1, 25)
        print("h", h, "width / U^3", format(ratio, ".5f"))
    require(ratio, 14.0, 14.6)
    reject(ratio, 11.9, 12.1)
    print("all 13 negative controls rejected")


check_examples()
width_test()
