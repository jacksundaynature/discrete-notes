"""Integrate products of z^p (1-z)^q exactly, including derivative terms."""
from fractions import Fraction as Q
from math import factorial, comb
from functools import lru_cache


@lru_cache(None)
def moment(p, q):
    return Q(factorial(p)*factorial(q), factorial(p+q+1))


@lru_cache(None)
def gram(i, j, k, l):
    p, q = i+k, j+l
    return (16*moment(p, q) + i*k*moment(p-2, q)
            - (i*l+j*k)*moment(p-1, q-1) + j*l*moment(p, q-2))


def norm2(poly):
    return sum(x*y*gram(i, j, k, l) for (i, j), x in poly.items()
               for (k, l), y in poly.items())


def factor(i, k):
    return Q(comb(i, k)*(-16)**k, comb(7, k)*factorial(2*k+1))


def projected(i, j, sign, c):
    poly = {(1, 1): -c}
    for k in range(i+1):
        for l in range(j+1):
            p, q = 2*k+1, 2*l+1
            term = factor(i, k)*factor(j, l)/2
            poly[p, q] = poly.get((p, q), 0) + term
            poly[q, p] = poly.get((q, p), 0) + sign*term
    return norm2(poly)


for sign in (1, -1):
    ratios = []
    for i in range(8):
        for j in range(8):
            c = max(0, 1-Q(4*(i+j), 35)) if sign == 1 else 0
            v = projected(i, j, sign, c)
            assert 4*v <= (1-c)**2
            if c != 1:
                ratios.append((v/(1-c)**2, i, j))
    print("sign", sign, "maximum squared ratio and indices:", *max(ratios))

bad = projected(1, 0, 1, 1)/Q(4, 35)**2
assert bad == Q(505, 567) and bad > Q(1, 4)
print("control: unscaled subtraction rejected", bad)
assert projected(0, 0, 1, 0) == Q(13, 15) > Q(1, 4)
print("control: wrong reflection sign rejected")
assert Q(16**8, factorial(16))/(1-Q(16, 17*18)) < Q(1, 4000)
print("Taylor remainder bound passed")
