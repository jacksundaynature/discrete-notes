"""Rational Gaussian intervals. Units of printed endpoints are 10^-12."""
from fractions import Fraction as Q
from math import comb, isqrt

scale = 10**12
TERMS = 24


def log_lower(n):
    k = n.bit_length()-1

    def series(t):
        return sum(2*t**i/i for i in range(1, 50, 2))

    value = k*series(Q(1, 3))+series(Q(n-2**k, n+2**k))
    return Q(int(10**22*value), 10**22)


def arcsine(x):
    return sum(comb(2*i, i)*x**(2*i+1)/(4**i*(2*i+1)) for i in range(TERMS))


def prime(p):
    return p > 1 and all(p % i for i in range(2, isqrt(p)+1))


PI_LO = Q(3141592653589793, 10**15)
PI_HI = Q(3141592653589794, 10**15)
C_LO, C_HI = Q(241509273130, 10**11), Q(241509273132, 10**11)
LOG2_LO = log_lower(2)
LOG2_HI = LOG2_LO+Q(1, 10**19)


def interval(p):
    x = log_lower(p)
    y = x+Q(1, 10**19)               # upper bound for log p
    h_lo = x-C_HI-y/(p-1)
    h_hi = y-C_LO-x/(p-1)
    t = (3*y*y+2*y+2)/p
    z = Q(p+1, p-1)
    l = (h_lo-t-8*y/p)/z
    u = z*(h_hi+t+10*y/p)
    v = l+LOG2_LO/z
    w = z*(h_hi+LOG2_HI+t+8*y/p)
    assert 0 < l < u < v < w < 2*l and w <= z*(h_lo+Q(7, 10)+t)
    top = z*(h_hi+Q(7, 10)+t)
    assert top < 2*l
    m = 128/((p-1)*(4*l-top))
    assert 0 < m < Q(1, 10**5)
    err = Q(334, 1000)*(Q(1, p)+y*(Q(251, 1000)*m+Q(1, 10**25)))
    # 1+rho lies in [Pm, Pp]
    Pm = (h_hi+LOG2_LO)/(2*z*z*(h_hi+t+10*y/p))
    g0 = z*l
    Pp = z*z*(g0+LOG2_HI+t+8*y/p)/(2*g0)
    assert Q(1, 2) < Pm < Pp < 1
    lo = Q(1, 4)-(arcsine(1-Pm)+Q(2, 4**TERMS))/(2*PI_LO)-err
    hi = Q(1, 4)-arcsine(1-Pp)/(2*PI_HI)+err
    return int(lo*scale), int(hi*scale)+1


def start(i):
    return 500000+48000*i+100*i*i


def separated(rows):
    return min(l-h for (_, l, _), (_, _, h) in zip(rows, rows[1:]))


rows = []
for i in range(100):
    n = start(i)
    p = next(k for k in range(n, n+10000) if k % 24 == 1 and prime(k))
    b = (p+2)//3
    assert pow(b, (p-1)//2, p) == pow(p-1, (p-1)//2, p) == 1
    assert min(b, -b % p, pow(b, -1, p), -pow(b, -1, p) % p)*4 >= p
    rows.append((p, *interval(p)))
    print(*rows[-1])
gap = separated(rows)
print("minimum gap", gap)
assert gap > 0 and rows[-1][1] > 171438000000
assert not prime(500001)
assert separated([rows[0], rows[0]]) < 0       # a repeated interval is rejected
assert rows[-1][1] < 171439000000              # a stronger cutoff is rejected
print("Repeated interval and stronger cutoff rejected")
