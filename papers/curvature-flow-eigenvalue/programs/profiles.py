"""Independent low-dimensional estimates. All endpoints are rational."""
from fractions import Fraction as Q


def planar(length):
    # Keep the full product eigenvalue on the inner rectangle.
    eps = Q(1, length**6)
    ratio = 1 / (1 - Q(3, length)) + Q(1, length)
    axial = 1 - 1 / ratio
    # Two unit intervals on the ends. Bound the losses separately.
    gain = 1 / (length**2 * eps)
    end_flux = 2 * axial / (length * Q(3, 8) * Q(1, 2))
    loss = 3 * end_flux / (length * eps) + 32 * length**2
    return gain - loss


def spatial(length, a, pieces):
    # The squared radius P is decreasing on [0,1].
    def data(t):
        return (1 - a*t*t - (1-a)*t**4,
                2*a*t + 4*(1-a)*t**3,
                2*a + 12*(1-a)*t*t)

    # Upper rectangles for the meridional term in H dS.
    left, slope, _ = data(Q(0))
    total = 0
    scale = 10**12
    for k in range(1, pieces+1):
        right, next_slope, second = data(Q(k, pieces))
        upper = (next_slope**2 + 2*left*second) / (4*length**2*right + slope**2)
        total += -((-upper * scale) // 1)
        left, slope = right, next_slope
    integral = 2 * (1 + Q(total, pieces * scale))
    volume = 2 * (1 - a/3 - (1-a)/5)
    # Product test on |s| <= 1/4, using the square containing the disk.
    spectral = 1 / data(Q(1, 4))[0] + Q(8, length**2)
    return 2 / spectral - Q(4, 3) * integral / volume


def check(label, value, expected):
    if (value > 0) != expected:
        raise ValueError(label)
    print(label, "lower bound in [%d, %d) / 1000000" %
          (value * 10**6 // 1, value * 10**6 // 1 + 1))


for length in (32, 256):
    check("IMCF n=2 L=%d" % length, planar(length), length == 256)
for pieces in (256, 2048):
    for a in (Q(1, 256), Q(1)):
        check("MCF n=3 L=16 a=%s N=%d" % (a, pieces),
              spatial(16, a, pieces), a != 1)
