"""Rational checks of the cylinder constants and two edge cases."""
from fractions import Fraction as Q


def require(condition):
    if not condition:
        raise ValueError("inequality failed")


def reject(condition):
    try:
        require(condition)
    except ValueError:
        return
    raise RuntimeError("bad inequality accepted")


def lower_ratio(H, delta, tau, width):
    length = delta - tau
    error = 2*(tau + delta/H**4) + 8/(width*H**4)
    return 1 / (H*(error + 1/(length*H**2)))


for j in range(4, 101):
    H = j*j
    delta = Q(j-1, 2*j*H)
    tau = Q(1, H**4)
    w = delta/H
    collar = 2*(delta + delta**2)
    require(0 < tau < delta < delta+delta**2 < Q(1, 3))
    require(w <= delta - tau)
    cost = H*(collar + 2*w) + collar + Q(1, H)
    require(cost <= 1-Q(1, j)+Q(4, H) <= 1)
    ratio = lower_ratio(H, delta, tau, w)
    require(0 < ratio < Q(1, 2))
    require(Q(1, 2)-ratio <= Q(1, 2*j)+Q(12, H))
    # A full-width connector would use up the entire allowance and more.
    reject(H*(2*(delta-tau) + (1-2*delta)*delta) <= 1)
    # A much narrower connector fails even by a trial function.
    thin = delta/H**3
    ramp_bound = 6*(2*thin*H**4 + Q(1, H**4))
    reject(ramp_bound >= H/2)
    if j in (4, 8, 16, 32, 64, 100):
        print(f"H={H} cost upper={cost} scaled lower={ratio}")
print("97 square heights: bounds passed and both controls rejected at each height.")
