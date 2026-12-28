"""Exact endpoint computations and negative controls. Python 3."""
from fractions import Fraction as Q


def angular_bound(radius):
    if radius == 2:
        return Q(7)
    return radius**2 + 2 + radius**2 * (radius**2 + (radius-1)**2)/(2*radius-1)**3


def bounds(radius, width, offset):
    inner = 1 + width
    assert 1 <= inner < radius and 0 <= offset < radius - 1
    square = radius**2
    trace = (square + inner**2) / (square - inner**2)
    lower = radius / ((radius + width)**2 * (trace + width / radius))
    delta = square - offset**2
    energy = square - square / delta**2
    mass = radius * (square + 2 + 1 / delta)
    collar = width * angular_bound(radius) / radius
    return lower, (energy + collar) / mass


def require_gap(low, high, cut):
    if not low > cut > high:
        raise ValueError("threshold does not separate the estimates")


def reject(label, low, high, cut):
    try:
        require_gap(low, high, cut)
    except ValueError:
        print("Rejected:", label)
        return
    raise AssertionError("control passed unexpectedly")


R = Q(2)
t = Q(3, 4)
h = Q(1, 125)
cut = Q(47, 160)
lower, upper = bounds(R, h, t)
require_gap(lower, upper, cut)
print("Width", h, "lower", lower, "cut", cut, "upper", upper)
assert (lower, upper) == (Q(22765625000, 77336184539), Q(111607, 380600))
center = Q(3, 10)
assert bounds(R, Q(0), Q(0)) == (center, center)
reject("centered far trial", lower, bounds(R, h, Q(0))[1], cut)
reject("width 1/100", *bounds(R, Q(1, 100), t), cut)
reject("discarding all higher modes in the mass", lower, upper * (6 + 1/(4-t*t)) / Q(25, 4), cut)

# Smaller example and the coarser one-mode mass and energy estimates.
small = Q(1, 400)
near, far = bounds(R, small, t)
coarse = (4 - 4/(4-t*t)**2 + 8*small) / Q(25, 2)
assert near == Q(40891648000000, 137114410826133)
assert far < coarse == Q(22273, 75625)
require_gap(near, coarse, Q(59, 200))
print("Width", small, "lower", near, "cut", Q(59, 200), "coarse upper", coarse)

for radius in (Q(3, 2), Q(2), Q(5), Q(10)):
    H = (radius - 1)/2
    base = bounds(radius, Q(0), Q(0))[0]
    slope = base**2 * (1/bounds(radius, H, Q(0))[0] - 1/base)/H
    for j in range(1, 10):
        offset = (radius-1)*j/10
        disk = bounds(radius, Q(0), offset)[1]
        D = radius**2 - offset**2
        cost = angular_bound(radius) / (radius**2 * (radius**2 + 2 + 1/D))
        width = min(H, offset/2, (base-disk)/(2*(slope+cost)))
        low, high = bounds(radius, width, offset)
        assert 0 < width < offset and low > high
        assert low >= base - width*slope and high <= disk + width*cost
print("Explicit width: 36 rational comparisons passed")
