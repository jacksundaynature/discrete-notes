"""Finite rational checks for the degree-two separation argument."""
from fractions import Fraction as Q
from math import comb, factorial


def require(condition, message):
    if not condition:
        raise ValueError(message)


def trial(r, delta):
    # sin(k*(pi/4+delta)), represented by a lower bound in Q(sqrt(2)).
    # Use real Taylor polynomials with the Lagrange error for |sin|, |cos| <= 1.
    def lower(x, parity):
        value = sum((-1)**j * x**(2*j+parity) / factorial(2*j+parity)
                    for j in range(4))
        return value - abs(x)**(8+parity)/factorial(8+parity)

    a = 2*comb(4, 4)*2**r*lower(2*delta, 0)
    b = comb(4, 3)*(lower(delta, 0)+lower(delta, 1))
    return a, b


def certificate(r, p, step=1):
    B = 2**(r+1)
    a, b = trial(r, Q(step, B))
    require(0 < 4*p <= Q(1, 4), "remainder")
    require(24/(1-4*p) <= 32, "second moment")
    require(1-32*p > 0 and b > 0, "norm estimate")
    require(3**2*2 > 4**2 and 2*B >= 8, "elementary bound")
    require((2*B**2-2)**2 > 32*B**2, "size of K")
    require(32*p*3*B < Q(2, B), "loss")
    # Exact comparison after moving the rational terms to the right.
    gap = B - a*(1-32*p)
    excess = b*(1-32*p)-4
    require(gap >= 0 and excess > 0 and 2*excess**2 > gap**2, "strict gap")


def signs(r, a2, b1, b2):
    a1 = -(2**(r+1))*a2
    def derivative(k):
        if k % 2:
            return (-1)**(k//2) * (b1 + 2**k*b2)
        return (-1)**(k//2) * (a1 + 2**k*a2)
    require(derivative(r+1) == 0, "centering")
    left, mid, right = (derivative(r+j) for j in (2, 3, 4))
    require(mid != 0 and left*right < 0, "triple")


def reject(label, test, expected):
    try:
        test()
    except ValueError as error:
        require(str(error) == expected, "unexpected rejection")
        print("Rejected", label, "at", error)
    else:
        raise RuntimeError("control passed: " + label)


for r in range(1, 256, 2):
    B = 2**(r+1)
    certificate(r, Q(1, 64*B**2))
    certificate(r, Q(1, 128*B**2))
    for a2 in (-2, -1, 1, 2):
        for b1 in range(-8, 9):
            for b2 in (Q(1, 7), 1, 2):
                if b1 + 2**r*b2 - B > 0 and (b1 + 2**r*b2 - B)**2 > 32:
                    signs(r, a2, b1, b2)
print("Separation and derivative tests passed for 128 odd orders from 1 to 255.")
# Inverse-conjugate pairs with four radii, sorted by group.
# The two possible pairs have identical or distinct phases.
for i in range(1, 33):
    for j in range(1, 33):
        x, y = Q(32, i), Q(32, j)
        h = 1/(x*y)
        radii = (x, y, 1/x, 1/y)
        error = h*sum(s + 1/s - 2 for s in radii)/2
        require(error <= 2*(1-h), "paired radii")
        require(error**2 <= 8*(1-h)**2, "phase interpolation")
print("Reciprocal-root error estimate passed for 1024 pairs.")
reject("p=1/32", lambda: certificate(1, Q(1, 32)), "norm estimate")
reject("zero displacement", lambda: certificate(1, Q(1, 1024), 0), "strict gap")
reject("zero even harmonic", lambda: signs(1, 0, 7, 2), "triple")

# 2i z^2 (-5 sin x + 2 sin 2x) = (z^2-1)(2 z^2-5z+2).
roots = [Q(1), Q(-1), Q(2), Q(1, 2)]
poly = [2]
h = Q(1)
for root in roots:
    h /= max(1, abs(root))
    new = [0]*(len(poly)+1)
    for k, c in enumerate(poly):
        new[k] -= root*c
        new[k+1] += c
    poly = new
require(poly == [-2, 5, 0, -5, 2], "root control coefficients")
reject("individual lower bound", lambda: require(
    all(h*abs(z) >= h for z in roots), "small radius"), "small radius")
