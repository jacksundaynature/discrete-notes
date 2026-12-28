"""Exact checks on the scaled cusp paths. Run without -O."""
from itertools import product
from math import comb


def multiply(g, h):
    a, b, c, d = g
    e, f, r, s = h
    return a*e+b*r, a*f+b*s, c*e+d*r, c*f+d*s


def inverse(g):
    a, b, c, d = g
    assert a*d-b*c == 1
    return d, -b, -c, a


def character(g, upper, lower):
    a, b, c, d = g
    assert a % 2 and d % 2 and b % 2 == c % 2 == 0
    return upper**((b//2) % 2) * lower**((c//2) % 2)


def group_check():
    group = [g for g in product(range(4), repeat=4)
             if (g[0]*g[3]-g[1]*g[2]) % 4 == 1 and g[1]%2 == g[2]%2 == 0]
    assert len(group) == 8
    for u, v in product((-1, 1), repeat=2):
        for g, h in product(group, repeat=2):
            assert character(multiply(g, h), u, v) == character(g, u, v)*character(h, u, v)
    assert sum(g[1] == g[2] == 0 for g in group) == 2
    print("Gamma(2) mod 4: 8 elements, all four sign characters verified.")


def split(w, endpoint, upper, lower, reverse=False):
    # Oriented Farey edges, with the columns ordered as image of infinity, image of zero.
    edges = [(1, 0, endpoint, 1), (1, endpoint, 0, 1)]
    result = {}
    for index, g in enumerate(edges):
        a, b, c, d = g
        sign = 1
        if endpoint < 0:
            positive = (1, 0, 1, 1) if index == 0 else (1, 1, 0, 1)
            sign = character(multiply(g, inverse(positive)), upper, lower)
        if reverse and index == 0:
            sign *= -1
        for j in range(w+1):
            coefficient = comb(w, j)*(a-endpoint*c)**j*(b-endpoint*d)**(w-j)
            if coefficient:
                result[index, j] = sign*coefficient
    return result


def residual(w, upper=-1, lower=-1, parity=1, reverse=False):
    left = split(w, 1, upper, lower)
    right = split(w, -1, upper, lower, reverse)
    keys = left.keys() | right.keys()
    return sorted((key, left.get(key, 0)+parity*right.get(key, 0)) for key in keys
                  if left.get(key, 0)+parity*right.get(key, 0))


if not __debug__:
    raise RuntimeError("Assertions must be enabled")
group_check()
for k in range(2, 128, 2):
    w = k-2
    assert not residual(w)
    assert residual(w, upper=1) == [((1, w), 2)]
    assert residual(w, lower=1) == [((0, 0), 2)]
    assert residual(w, parity=-1) == [((0, 0), 2), ((1, w), 2)]
    assert residual(w, reverse=True) == [((0, 0), 2)]
print("Even weights 2..126: zero residuals for both negative signs.")
print("Flipped upper sign, flipped lower sign, odd part, reversed first edge: all rejected.")
