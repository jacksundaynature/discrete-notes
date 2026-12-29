"""Planar conformal example, evaluated by harmonic extension of boundary data."""
from math import cos, sin, pi


def sample(b, t, height, modes):
    # The bottom is at z = -1. Use horizontal Im and vertical Re.
    z = complex(-cos(t), -sin(t))
    point = z + b*z*z
    tangent = 1j*z*(1 + 2*b*z)
    scale = abs(tangent)
    # Pull back -|w|^2/4 plus the harmonic extension of |w|^2/4.
    radial = (point.conjugate() * (z + 2*b*z*z)).real / 2
    extension = sum(k*(c*z**k).real for k, c in enumerate(modes))
    g = (radial - extension) / scale
    x = point.imag
    y = height + point.real + 1 - b
    speed = (y - x*tangent.real/tangent.imag) / g**2
    return x, y, g, speed


def solve(b, height, size, omit=False):
    # The boundary data have degree at most one. Include an extra mode.
    data = []
    for j in range(size):
        t = 2*pi*j/size
        z = complex(cos(t), sin(t))
        data.append((z, abs(z+b*z*z)**2/4))
    modes = [sum(value*z.conjugate()**k for z, value in data)*2/size
             for k in range(3)]
    if omit:
        modes[1] = 0
    step = 2*pi/size
    lo, mid, hi = [sample(b, t, height, modes) for t in (-step, 0, step)]
    def second(i):
        return (lo[i] + hi[i] - 2*mid[i])/hi[0]**2
    return mid[2], second(1), second(2), second(3)


def require(ok):
    if not ok:
        raise AssertionError("unexpected sign or error")


for size in (128, 512, 2048, 8192):
    for height in (1, -1):
        g, curvature, gxx, rate = solve(0.25, height, size)
        require(abs(g-0.625) < 1e-11 and abs(curvature) < 12*(2*pi/size)**2)
        require(abs(gxx+3) < 60*(2*pi/size)**2)
        # The outward normal points down, so support is minus height.
        require(abs(rate-6*height/0.625**3) < 600*(2*pi/size)**2)
        print("N=%4d H=%+d  g=%.6f  graph''=%.6f  g''=%.6f  speed''=%+.5f"
              % (size, height, g, curvature, gxx, rate))
    require(abs(solve(0, 1, size)[2]) < 1e-7)
    require(abs(solve(0.25, 1, size, omit=True)[0]-0.625) > 0.1)
    require(solve(0.25, -1, size)[3] < 0)
print("circle check passed, omitted harmonic and reversed height rejected")
