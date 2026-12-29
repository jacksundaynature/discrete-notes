"""Numerical tests from the kernel and the arclength definition."""
from math import cos, sin, pi, sqrt, fsum, exp, expm1, log, isclose


def require(test, label):
    if not test:
        raise ArithmeticError(label)


def reject(test, label):
    require(not test, "false control accepted: " + label)
    print("rejected: " + label)


def kernel(z, pole=1):
    return (1 - abs(z)**2) / abs(z - pole)**2


def midpoint(f, left, right, n):
    step = (right - left) / n
    return step * fsum(f(left + (i + 0.5)*step) for i in range(n))


def circle(mass):
    def value(t):
        z = complex(cos(t), sin(t)) / 2
        return sqrt(1 + mass * kernel(z)) / 2
    return midpoint(value, 0, 2*pi, 4096) / (2*pi)


threshold = 2*(1 + sqrt(2))
print("spike ratios in units of sqrt(2*pi)")
for mass in (1, 1000):
    value = circle(mass)
    print(mass, format(value, ".8f"))
    if mass == 1:
        reject(value > threshold, "small spike violates the printed bound")
    else:
        require(value > threshold, "large spike")


def segment(weight):
    # x = sin(t). Factor the numerator and denominator to avoid cancellation.
    def value(t):
        x = sin(t)
        plus = (1 + x)**2
        minus = cos(t)**4 / plus
        return sqrt(weight * plus + (1-weight) * minus)
    return midpoint(value, -pi/2, pi/2, 32768)


equal = segment(0.5)
unequal = segment(0.25)
print("diameter at p=1/2, equal and unequal masses", f"{equal:.8f}", f"{unequal:.8f}")
reject(unequal >= equal, "unequal masses do at least as well")


def one_side(j):
    # t = (1-x)/2 = u**(1/(1-p)). Integrate from u=0 to 1.
    n = 2**j
    p = 1 - 1/n
    return 2 * midpoint(lambda u: (-expm1(n*log(u)))**p, 0, 1, 65536)


print("j, scaled double segment, scaled analytic bound")
for j in range(1, 10):
    eps = 2.0**(-j)
    p = 1 - eps
    double = 2*one_side(j)
    analytic = 4*pi*eps/sin(pi*eps/2)
    formula = 4*pi*p*eps/sin(pi*eps)
    require(isclose(double, formula, abs_tol=2e-7), "beta integral")
    print(j, f"{double:.6f}", f"{analytic:.6f}")
reject(double/2 > 3.9, "one side suffices at j=9")


def rectangle(h, weight):
    rho = 1-h
    def value(z):
        return sqrt(weight*kernel(rho*z) + (1-weight)*kernel(rho*z, -1))
    # Integrate on the right half using x = 1 - exp(-s).
    def horizontal(s):
        d = exp(-s)
        return d * value(complex(1-d, h))
    def vertical(y):
        return value(complex(1-h, y))
    return 4*(midpoint(horizontal, 0, -log(h), 16384)
              + midpoint(vertical, 0, h, 2048))


print("k, two-pole rectangles at p=1/2")
for k in (3, 6, 9, 12, 15):
    integral = rectangle(2.0**(-k), 0.5)
    print(k, f"{integral:.6f}")
    require(integral < 2*equal, "sampled rectangle comparison")
require(abs(integral - 2*equal) < 0.08, "thin rectangle")
print("PASS")
