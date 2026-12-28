"""Rational tangent and two-point certificates on a circular arc."""
from fractions import Fraction as F
from functools import lru_cache
from math import log, sqrt

unit = 10**16
half = F(1, 2)
error = F(1, 10**13)


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def parameters(r):
    q = (1-r)/(2+2*r*r)
    return half+r*q, half-q


def series(x):
    # 2 atanh(x), 18 terms. Each term is rounded down.
    n, d = x.numerator, x.denominator
    a, b = n, d
    total = 0
    for i in range(1, 36, 2):
        total += (2*unit*a)//(i*b)
        a *= n*n
        b *= d*d
    return total


log2 = series(F(1, 3))


@lru_cache(maxsize=256)
def ln(z):
    require(isinstance(z, F) and F(1, 10**6) < z < 16, 'log domain')
    j = z.numerator.bit_length() - z.denominator.bit_length()
    v = z / F(2)**j
    if v < 1:
        v *= 2
        j -= 1
    require(1 <= v < 2 and abs(j) <= 20, 'reduction')
    return F(series((v-1)/(v+1)) + j*log2, unit)


def nodes(r):
    # Only the proposal uses floating point. No root enclosure is needed.
    a, b = map(float, parameters(r))
    s = a+b
    lo, hi = -0.8, 0.
    for _ in range(48):
        c = (lo+hi)/2
        mid = (b-a+s*c)/(2*(1+s))
        radius = sqrt(mid*mid+(1+(a-b)*c)/(1+s))
        u, v = mid-radius, mid+radius
        def height(x):
            return log(abs(x-c))+a*log(1-x)+b*log(1+x)
        if height(u) < height(v):
            lo = c
        else:
            hi = c
    return tuple(F(round(x*10**11), 10**11) for x in (c, u, v))


def upper(r, triple):
    a, b = parameters(r)
    c, u, v = triple
    require(-1 < u < c < v < 1, 'peak order')
    def tangent(x):
        slope = 1/(x-c) - a/(1-x) + b/(1+x)
        return ln(abs(x-c))+a*ln(2*(1-x))+b*ln(2*(1+x))+2*abs(slope)
    return max(tangent(u), tangent(v))+4*error


def lower(r, pair):
    a, b = parameters(r)
    u, v = pair
    require(-1 < u < v < 1, 'node order')
    def deficit(x):
        return a*ln(2*a/((a+b)*(1-x)))+b*ln(2*b/((a+b)*(1+x)))
    A, B = deficit(u), deficit(v)
    require(abs(A-B) < 2, 'difference')
    return ln(v-u)-(A+B)/2-(A-B)**2/8-10*error


def cell(l, r, left, right, factor=1):
    a, b = parameters(l)
    P = r*(half-b)
    m = F(3, 2)+b
    Z = 2*(F(694, 1000)+3*P)/m+F(23, 100)
    target = F(17, 8)*Z**2*P**2/(m**2*(1+a+b))
    require(max(left, right)+30*(r-l)**2+factor*target < 0, 'initial margin')
    _, u, v = nodes((l+r)/2)
    for x in (u, v):
        require(1-abs(x) >= F(1, 100000), 'log bound')
    gap = min(lower(t, (u, v)) for t in (l, r))
    require(gap > (120+1/b)*(r-l)**2/8, 'degree zero')


def check(size=256, factor=1):
    l = F(1, 1024)
    left = upper(l, nodes(l))
    count = 0
    for j in range(10):
        for i in range(1, size+1):
            r = 1-F(2*size-i, 2**(j+1)*size)
            if r <= l:
                continue
            right = upper(r, nodes(r))
            cell(l, r, left, right, factor)
            count += 1
            l, left = r, right
    require(l == F(1023, 1024), 'coverage')
    return count


if __name__ == '__main__':
    print('Verified cells:', check())
    print('Both strict inequalities passed on [1/1024, 1023/1024].')
