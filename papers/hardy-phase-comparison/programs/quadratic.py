"""Exact circle quadrature and checks of the fourth-power phase gap."""
from fractions import Fraction as Q
from itertools import product
from math import comb

# Each row gives 5 Re z, 5 Im z, and the weight for both conjugates together.
nodes = [(5, 0, 351), (-5, 0, 351), (3, 4, 625), (-3, 4, 625), (0, 5, 352)]
for k, target in enumerate([1, 0, Q(1, 2), 0, Q(3, 8)]):
    assert sum(Q(w, 2304) * Q(u, 5)**k for u, v, w in nodes) == target


def multiply(left, right):
    a, b = left
    c, d = right
    return a*c-b*d, a*d+b*c


def fourth(multiplier):
    """Integrate the original residual by pairing z and its conjugate."""
    total = 0
    for u, v, weight in nodes:
        for sign in (-1, 1):
            y5 = sign*v
            common = (5+4*u, 4*y5)
            if multiplier is None:
                # J = (5-2z)/(10-z) when the circle point is z/5.
                a, b = multiply((5-2*u, -2*y5), common)
                x, y = 5*(50-a), -5*b
            else:
                numerator = multiply((10-u, -y5), common)
                a, b = multiply(multiplier, numerator)
                x, y = 250-a, -b
            total += weight*(x*x+y*y)**2
    return Q(total, 4608*250**4)


def verify(inner_value, slope):
    assert fourth(None) == inner_value
    for u, v, weight in nodes:
        delta = 1-Q(u, 5)
        for sign in (-1, 1):
            assert fourth((u, sign*v)) == inner_value+16+slope*delta+4*delta**2


def reject(value, slope):
    try:
        verify(value, slope)
    except AssertionError:
        return
    raise RuntimeError("a false phase identity was accepted")


assert __debug__
inner = Q(5537, 16)
verify(inner, 32)
reject(inner+1, 32)
reject(inner, -32)
print("16 times inner and best phase:", 16*inner, 16*fourth((5, 0)))
print("8 phases, 5 real parts: checked. Wrong value and slope rejected.")

# Sum over ordered quadruples directly, both with and without aliasing.
def scaled(coeffs, period):
    return sum(coeffs[i]*coeffs[j]*coeffs[k]*coeffs[l]
               for i, j, k, l in product(range(3), repeat=4)
               if (i+j-k-l) % period == 0)


for n in (5, 9):
    assert scaled([1, -2, 8], n) == 5537
    assert scaled([0, -7, 4], n) == 5793
assert scaled([1, -2, 8], 4) == 5665
assert 5793**16 > 2*5537**16
assert 5793**8 < 2*5537**8
assert sum(Q(comb(16, j), 22**j) for j in range(4)) > 2
print("Periods 5 and 9 pass. Period 4 aliases to 5665.")
print("Interval test passes at 1/16 and fails at 1/8.")
