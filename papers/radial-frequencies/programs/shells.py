"""Enclose two Fourier norms by integrating cosine over a sphere in R^3."""
from fractions import Fraction as Q
from math import sin, sqrt

SCALE = 10**30
DEN = 200000


def bounds(j):
    # Enclose the cosine average at j/DEN by backward recurrence.
    # The degree-24 polynomial is above the kernel. The degree-22
    # polynomial is below. Round outwards at each recursion.
    low = 0
    high = SCALE
    for k in range(12, 0, -1):
        div = DEN**2 * (2*k) * (2*k+1)
        low, high = (SCALE - (j*j*high + div-1)//div,
                     SCALE - (j*j*low)//div)
    return low, high


def require(ok):
    if not ok:
        raise ArithmeticError("comparison failed")


# Weights in hundredths. Thresholds are in units of 10^-5.
upper = (85126, 85354)
lower = (85120, 85350)
failures = [0, 0]
peaks = [(0, 0), (0, 0)]
for i in range(5000, 80001):
    a, b = bounds(10*i)
    c, d = bounds(i)
    t = i/20000
    direct = (sin(t), .99*sin(t)+.1*sin(t/10))
    for n, (lo, hi) in enumerate(((100*a, 100*b), (99*a+c, 99*b+d))):
        require(lo <= hi)
        require(i*max(-lo,hi)**2*10**10 < 20000*(upper[n]*100*SCALE)**2)
        if lo > 0 and i*lo**2*10**10 > 20000*(lower[n]*100*SCALE)**2:
            failures[n] += 1
        peaks[n] = max(peaks[n], (abs(direct[n])/sqrt(t), i))

require(failures == [435, 269])
require([i for _, i in peaks] == [23311, 23444])
for n, (peak, i) in enumerate(peaks):
    print("P%d: 75001 upper checks passed, false bound rejected at %d points" %
          (n, failures[n]))
    print("grid t=%.5f M=%.9f J1=%.9f J2=%.9f" %
          (i/20000, peak, peak*sqrt([1,.991][n]), peak*[1,.9901][n]**.25))

# Extend from the grid by a derivative bound and compare exact powers.
a0, a1 = (Q(x, 100000) for x in lower)
b0, b1 = (Q(x+5, 100000) for x in upper)
require(Q(109,200) < a0 < b0 < a1 < b1)
require(Q(991,1000)*b1**2 < a0**2)
require(Q(9901,10000)*a1**4 > b0**4)
print("M1 > M0, J1(P1) < J1(P0), J2(P1) > J2(P0)")
