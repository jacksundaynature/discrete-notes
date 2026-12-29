"""Test the radial identity and the early decrease."""
from fractions import Fraction
from itertools import product
from math import atan, pi


def radii():
    x, y = Fraction(1), Fraction(0)
    values = [x*x+y*y]
    for _ in range(2):
        factor = 25/(x*x+(y-2)**2)
        x, y = x+factor*x, y-factor*(y-2)
        values.append(x*x+y*y)
    return values


def evaluate(x, y, t, a, b):
    z = complex(x, y)
    q = a*z + 1j*b + 1/(z-1j*t) - 1j*t/(1+t*t)
    offset = ((t > 0) - (t < 0))*pi/2
    h = a*x*y + b*x + atan((y-t)/x) + offset - x*t/(1+t*t)
    v = (y-t)/x
    kernel = a*x**3/y + (x/y+v)/(1+v*v) + atan(v) + offset
    return h, (z*q).real, kernel


def check():
    squares = radii()
    assert squares == [1, 136, Fraction(481, 4)]
    assert squares[2] < squares[1]
    print("Squared radii:", *squares)
    print("Strict increase from the start: rejected")
    total = wrong = bad = 0
    for x, y, t, a, b in product([0.25, 1, 4, 32], [0.5, 2, 16],
                                 [-20, -1, 0, 1, 10], [0, 1], [-2, 0, 3]):
        h, j, kernel = evaluate(x, y, t, a, b)
        assert abs(h + x/y*j - kernel) < 1e-9
        assert kernel >= (pi/2 if 0 < t <= y else 0)
        wrong += abs(h - x/y*j - kernel) > 1e-9
        if j <= 0:
            assert h >= kernel - 1e-9
            bad += 1
        total += 1
    assert wrong and bad
    print("Kernel cases:", total, "with nonpositive component:", bad)
    print("Rejected reversed radial sign:", wrong)


if __name__ == "__main__":
    check()
