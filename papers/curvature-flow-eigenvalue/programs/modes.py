"""Floating point sign checks on implicit Helmholtz level curves."""
from math import cos, factorial, pi, sin


def bessel(m, x):
    term = (x/2)**m / factorial(m)
    total = term
    for k in range(1, 21):
        term *= -x*x / (4*k*(k+m))
        total += term
    return total


def derivative(m, x):
    return m*bessel(m, x)/x - bessel(m+1, x)


def at_angle(m, t, theta):
    c, s = cos(m*theta), sin(m*theta)
    radius = zero
    for _ in range(6):
        value = bessel(0, radius) + t*bessel(m, radius)*c
        slope = derivative(0, radius) + t*derivative(m, radius)*c
        radius -= value/slope
    r = radius
    value = bessel(0, r) + t*bessel(m, r)*c
    ur = derivative(0, r) + t*derivative(m, r)*c
    ua = -m*t*bessel(m, r)*s
    uaa = -m*m*t*bessel(m, r)*c
    ura = -m*t*derivative(m, r)*s
    urr = -value - ur/r - uaa/r**2
    dr = -ua/ur
    ddr = -(urr*dr**2 + 2*ura*dr + uaa)/ur
    ds = (r*r + dr*dr)**0.5
    curvature = (r*r + 2*dr**2 - r*ddr)/ds**3
    if abs(value) > 1e-13 or ur >= 0 or curvature <= 0:
        raise ValueError("bad root or curvature")
    return r, ds, curvature, ur*ur + (ua/r)**2


def rates(m, t, count):
    rows = [at_angle(m, t, 2*pi*k/count) for k in range(count)]
    area = pi * sum(r*r for r, _, _, _ in rows)/count
    # The dilation identity fixes the normalization of the raw solution.
    norm = pi * sum(r*r*q for r, _, _, q in rows)/count
    for inverse in (True, False):
        total = 0
        for _, ds, h, q in rows:
            speed = 1/h if inverse else -h
            total += (1/area - q/norm)*ds*speed
        yield 2*pi*total/count


zero = 2.4
for _ in range(7):
    zero += bessel(0, zero)/bessel(1, zero)
for count in (128, 256):
    if max(map(abs, rates(2, 0, count))) > 1e-12:
        raise ValueError("disk control failed")
    for m in range(2, 6):
        alpha = 1 + zero*derivative(m, zero)/bessel(m, zero)
        for t in (0.04, 0.02):
            amplitude = t*bessel(m, zero)/(zero*bessel(1, zero))
            predicted = (-2*m*m*alpha*amplitude**2,
                         -2*(m*m-2)*alpha*amplitude**2/zero**2)
            ratios = []
            for actual, target in zip(rates(m, t, count), predicted):
                if actual >= 0 or abs(actual/target-1) > 0.02:
                    raise ValueError("mode control failed")
                ratios.append(actual/target)
            print("N=%d m=%d t=%.2f ratios %.4f %.4f" %
                  (count, m, t, *ratios))
print("Disk zero checks passed. Rejected positive derivative for both speeds on every sampled mode.")
