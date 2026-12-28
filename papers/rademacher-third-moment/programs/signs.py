"""Integer checks from sign patterns. No symbolic or numerical packages."""

from itertools import combinations_with_replacement, product
from math import comb


def sign(x):
    return (x > 0) - (x < 0)


def one_root(a, b, d):
    """Sign of a + b sqrt(d), d positive."""
    if a * b >= 0:
        return sign(a + b)
    return sign(a) * sign(a * a - b * b * d)


def gap(n, v, w, raw, flat, scale=1000000):
    """Sign of the deficit with constant (scale/10^6) c."""
    # Multiply by 2^n n^2 V^2. Compare two nonnegative radical sums.
    p = 1000000 * v**2 * flat
    t = scale * 2**n * n * (n*w - v*v)
    r = 1000000 * n**2 * raw
    # Square (p sqrt(n) + 6t sqrt(2)) and (r sqrt(v) + 5t sqrt(3)).
    a = p*p*n - r*r*v - 3*t*t
    b = 12*p*t
    d = 10*r*t
    left = one_root(a, b, 2*n)
    if d == 0 or left < 0:
        return left
    return one_root(a*a + b*b*2*n - d*d*3*v, 2*a*b, 2*n)


def check(n, alphabet):
    # Simultaneous sign reversal allows fixing the first sign.
    signs = [(e, sum(e)) for e in product((-1, 1), repeat=n) if e[0] == 1]
    flat = 2 * sum(abs(y)**3 for _, y in signs)
    linear = 2 * sum(abs(y) for _, y in signs)
    assert linear == n * comb(2*(n//2), n//2) * 2**(n%2)
    assert flat == (2*n - n%2) * linear
    count = equal = 0
    for a in combinations_with_replacement(alphabet, n):
        total = sum(a)
        if total == 0:
            continue
        count += 1
        v = sum(x*x for x in a)
        w = sum(x**4 for x in a)
        raw = mixed = removed = gradient = signed = 0
        for e, y in signs:
            t = sum(x*s for x, s in zip(a, e))
            raw += abs(t)**3
            mixed += abs(y)*t*t
            signed += y*t*abs(t)
            removed += abs(t-a[0])**3
            gradient += 3*t*abs(t)
        assert signed <= mixed
        assert 2*removed >= 2*raw - a[0]*gradient
        assert 2*n*(n-1)*mixed == n*(n-1)*v*linear + (total**2-v)*(flat-n*linear)
        expected = a[0] == a[-1] or (n == 3 and a[0] == 0 and a[1] == a[2])
        assert gap(n, v, w, 2*raw, flat) == (0 if expected else 1), a
        equal += int(expected)
    print(f"n={n:2d} tuples={count:5d} equality={equal}")


for dimension in range(1, 11):
    check(dimension, range(7))

# (0,1,1) has raw cubic sum 32 and the three-sign flat sum is 60.
assert gap(3, 2, 2, 32, 60) == 0
assert gap(3, 2, 2, 32, 60, 1000001) < 0
print("Control rejected: multiply the sharp constant by 1000001/1000000.")
# After averaging squared entries 1/2 and 0 the gain ratio is 10-7 sqrt(2).
# 10 - sqrt(2) < 5 sqrt(3) follows on squaring.
assert one_root(27, -20, 2) < 0
print("Control rejected: the sharp gain at every extreme-pair averaging step.")
