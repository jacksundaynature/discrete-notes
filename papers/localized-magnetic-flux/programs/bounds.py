"""Exact tests of the geometric inclusions and the inequalities used for gaps."""
from fractions import Fraction as F


def require(condition, name):
    if not condition:
        raise ValueError(name)


def ellipse(exponent, outer_x):
    a = F(1, 2**exponent)
    b = 4*a*a/3
    require(0 < b < F(1, 8) and 3*b/4 == a*a, "area")
    require(F(1, 8)**2 + (b/2)**2 < F(1, 4)**2, "inner radius")
    for x in (F(1, 8), outer_x):
        require((x/F(3, 4))**2 + F(1, 4) < 1, "corner")
    # Use pi < 4 and log(2) > 1/2.
    share = 2*(outer_x-F(1, 2))/3
    require(share == F(1, 12), "share")
    mass = (F(1, 2)**2 - F(1, 4)**2)/2
    lower = 1 / (1/(mass*4*share**2) + F(5, 2))
    upper = 1 / (F(3, 8) * (exponent-1)/2)
    require(lower > upper, "separation")
    return lower, upper


def margin(scale):
    # Q < mu < 5/2. The omitted mass and angular losses per epsilon.
    loss = 2*F(5, 2)*10 + F(5, 2)/F(7, 16)**2 + 14
    require(loss < 100, "trace losses")
    cutoff = F(5, 2)*(2**3-1)/3
    require(cutoff < 10 and F(1, 8)-F(10, scale) > F(1, 16), "cutoff")
    gap = F(1, 16)-F(100, scale)
    require(gap > 0, "gap")
    return gap


def split(phi, scale, p):
    delta = min(abs(phi-m) for m in range(-1, 10))
    gamma = F(1, 4)-delta**2
    e = gamma/scale
    h = e*e/8
    require(0 < p < 1 and 0 < e < F(1, 16), "parameters")
    require(3*h < e**2 and 1-3*h > (1-e)**2, "supports")
    # Upper bound for the base area using pi < 4.
    base = h*e/(8*phi)*4*(1-2*h)**2/8
    require(h+base < 2*h < 3*e**2, "area bound")
    for integral in (F(1, 3), F(1)):
        for inside in (0, base):
            flux = phi*(p*h*integral+inside)/(h*integral+base)
            require(abs(flux-F(1, 2)) < e, "flux profile")
    return gamma


def reject(test, name):
    try:
        test()
    except ValueError as error:
        require(str(error) == name, "unexpected failure")
        print("rejected", name)
        return
    raise ValueError("control accepted: " + name)


lower, upper = ellipse(4097, F(5, 8))
require((lower, upper) == (F(2, 773), F(1, 768)), "ellipse constants")
print("ellipse lower and disk upper", lower, upper)
gap = margin(4096)
count = 0
for j in range(1, 513):
    phi = F(j, 64)
    if phi <= F(1, 2):
        for m in range(-9, 10):
            require((m-phi)**2 >= phi**2, "radial mode")
    elif j % 64 != 32:
        gamma = split(phi, 4096, 1/(2*phi))
        count += 1
        if j == 48:
            require(gamma*gap == F(117, 16384), "example")
require(count == 473, "case count")
print("flux j/64, 1 <= j <= 512: 32 radial cases,", count, "gap cases")
print("gap coefficient", gap)
reject(lambda: ellipse(9, F(5, 8)), "separation")
reject(lambda: ellipse(4097, F(11, 16)), "corner")
reject(lambda: margin(1024), "gap")
reject(lambda: split(F(3, 4), 4096, F(1, 3)), "flux profile")
reject(lambda: split(F(3, 2), 4096, F(1, 3)), "parameters")
require((1-F(33, 64))**2 < F(33, 64)**2, "mode control")
print("mode zero loses at the outer edge at 33/64")
