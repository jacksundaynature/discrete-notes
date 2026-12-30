"""Floating point stress tests, independent of the rational endpoint checks."""
from math import cos, exp, fsum, gamma, lgamma, log, pi, sin, sqrt


def sphere(d, x):
    # x = z / sqrt(d). Return K and z K' from the even moments.
    terms = [1.]
    for j in range(1, 64):
        terms.append(-terms[-1] * (x*x/2) * d / ((d+2*j-2)*j))
    return fsum(terms), fsum(2*j*a for j, a in enumerate(terms))


def require(flag):
    if not flag:
        raise ArithmeticError("failed kernel check")


for d in [2, *range(4, 33), 64, 128, 1024]:
    p = .5 if d == 2 else 1.
    b = p/4
    cost = (3**(b/2) * gamma((p-b)/2)/gamma(p/2)
            * exp((b/2)*log(d/2)+lgamma((d-b)/2)-lgamma(d/2)))
    for j in range(1, 401):
        x = j/100
        k, dk = sphere(d, x)
        if x*x <= 2:
            require(k > 0 and k-dk > 1)
        else:
            require(abs(k)*cost < (1+x*x/6)**(-p/2))
print("d = 2, 4..32, 64, 128, 1024: inner sign and outer bound passed at x = 0.01..4 by 0.01")

# Direct composite Simpson integration, comparing the two sides without division.
def sinc(z):
    return sin(z)/z if z else 1.


def integral(x):
    h = x/1000
    return h/3 * (1+sinc(x)+fsum((2+2*(i%2))*sinc(i*h) for i in range(1,1000)))


for j in range(1, 1001):
    z = j*pi/100
    if j < 100:
        require(2*sinc(z) > 1+cos(z) and sinc(z) > 0)
    else:
        require(integral(4*z/9) > 4*abs(sin(z))/3)
print("d = 3: sign and integral checks passed at j*pi/100, j = 1..1000")
require(2*sinc(2*pi) < 1+cos(2*pi))
require(1-sinc(1)+(cos(1)-sinc(1))/2 > 0)
print("controls rejected: inner sign at 2*pi and negative variation at alpha=2, z=1")
