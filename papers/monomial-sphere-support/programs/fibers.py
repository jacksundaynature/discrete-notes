"""Check polynomial identities on complete rational product fibers."""
from fractions import Fraction as F
from itertools import product
from math import isqrt


def root(q):
    a, b = isqrt(q.numerator), isqrt(q.denominator)
    if a*a == q.numerator and b*b == q.denominator:
        return F(a, b)


def check(delta, a, b, x, y, z, corners, mutate=False):
    # Evaluate normal forms by the recurrence for powers of x and y.
    c, w = 1-z*z, x*y
    i = min(a, b)
    h, k = (x, y) if a >= b else (y, x)
    power = abs(a-b)
    if delta == 1:
        low, high = h, c*h-w*k
    else:
        low, high = F(1), h*h
    for _ in range(power//2):
        low, high = high, c*high-w*w*low
    if delta == 0:
        # The symmetric even powers satisfy the same recurrence.
        low, high = F(1), c/2
        for _ in range(power//2):
            low, high = high, c*high-w*w*low
    elif delta == 2 and b > a:
        # Substitute y^2 = c - x^2 in the initial conditions.
        low, high = F(1), c-x*x
        for _ in range(power//2):
            low, high = high, c*high-w*w*low
    if mutate:
        low += 1
    values = []
    for p, q in corners:
        term = p**a*q**b
        if delta == 0:
            term = (term + p**b*q**a)/2
        values.append(term)
    if not min(values) <= w**i * low <= max(values):
        raise ValueError("outside corner range")
    if x*x+y*y == c and w**i * low != values[corners.index((x, y))]:
        raise ValueError("wrong boundary trace")


count = [0]*3
interior = 0
for i, j, k in product(range(9), repeat=3):
    x, y, z = F(i, 8), F(j, 8), F(k, 8)
    c = 1-z*z
    if x*x+y*y > c:
        continue
    u, v = root(c+2*x*y), root(c-2*x*y)
    if u is None or v is None:
        continue
    corners = [((s*u+t*v)/2, (s*u-t*v)/2) for s,t in product((-1,1), repeat=2)]
    interior += x*x+y*y < c
    for a in range(17):
        for b in range(17-a):
            for delta in range(3):
                if (a-b-delta) % 2 == 0:
                    check(delta, a, b, x, y, z, corners)
                    count[delta] += 1
print("Eighth-grid interior points with rational corners:", interior)
print("Tests by difference 0, 1, 2 through pair degree 16:", count)
assert interior > 0
try:
    check(2, 2, 0, F(1), F(0), F(0), [(F(1), F(0)), (F(0), F(1))], True)
except ValueError:
    print("Rejected shifted quadratic representative")
else:
    raise AssertionError("mutation accepted")
# At x=y=1/2 the linear cubic reduction changes x^3 by the slack times x.
x = y = F(1, 2)
assert x - x*y*y - x**3 == F(1, 4)
print("Naive cubic extension changes the value at (1/2,1/2) by 1/4")
