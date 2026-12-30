"""Exact counts by support size and integer moments."""
from collections import Counter
from itertools import product
from math import comb, isqrt
from fractions import Fraction


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def histogram(d, cap):
    # Start with ordered lists of nonzero entries. Insert the zeros at the end
    # of the calculation by choosing positions for the list.
    partial = Counter({(0, 0): 1})
    totals = Counter()
    for r in range(min(cap, d) + 1):
        following = Counter()
        choices = comb(d, r)
        for (m, s), number in partial.items():
            totals[m, s] += choices * number
            for a in range(1, isqrt(cap - m) + 1):
                following[m + a*a, s + a] += number
                following[m + a*a, s - a] += number
        partial = following
    return totals


def cone(d, k, m, s):
    # Compare sqrt(A) + sqrt(2)*abs(s) with sqrt(B) + sqrt(2)*k.
    a = d * (d*m - s*s)
    b = d * k * (d-k)
    h = k - abs(s)
    if h < 0:
        a, b, h = b, a, -h
        gap = a - b - 2*h*h
        return gap >= 0 and gap*gap >= 8*b*h*h
    gap = a - b - 2*h*h
    return gap <= 0 or gap*gap <= 8*b*h*h


def shifted(d, k):
    # Center each orbit modulo the diagonal using -d/2 <= sum < d/2.
    # In this strip s^2/d <= m/2. At F <= t_k one has m <= 2*t_k^2.
    cap = 4*k
    # Cauchy gives t_k^2 <= k*(1+2/d) <= 2k for d >= 2.
    require(2 <= d and k <= d, 'radius domain')
    counts = Counter()
    for (m, s), number in histogram(d, cap).items():
        if not -d <= 2*s < d:
            continue
        for j in range(-isqrt(4*k)-1, isqrt(4*k)+2):
            if cone(d, k, m + 2*j*s + d*j*j, s + j*d):
                counts[j, m, s] += number
    return counts


def compare():
    for d in range(2, 7):
        brute = Counter((sum(a*a for a in y), sum(y))
                        for y in product(range(-2, 3), repeat=d)
                        if sum(a*a for a in y) <= 7)
        require(brute == histogram(d, 7), 'moment table')
    for d, k in [(4, 1), (6, 2), (8, 3)]:
        direct = Counter()
        for y in product(range(-2, 3), repeat=d):
            m, s = sum(a*a for a in y), sum(y)
            if 2*d*m - s*s <= 2*d*k - k*k:
                direct[m, s] += 1
        require(direct == Counter({key: v for key, v in histogram(d, k).items()
                                   if key[0] < k or abs(key[1]) == k}), 'ellipsoid')
    # Test nonzero shifts in a small dimension.
    d, k = 5, 2
    direct = Counter()
    for y in product(range(-3, 4), repeat=d):
        s = sum(y)
        if cone(d, k, sum(a*a for a in y), s):
            j = (2*s+d)//(2*d)
            direct[j, sum((a-j)**2 for a in y), s-d*j] += 1
    require(direct == shifted(d, k), 'shift comparison')
    require(any(j for j, m, s in direct), 'missed translate control')
    print("Grid vs support counts passed for d=2..6, energy <=7.")
    print("Ellipsoid grid comparisons passed for (4,1), (6,2), (8,3).")
    print("Cone grid comparison (5,2) total:", sum(direct.values()))


def check_counts():
    for k in range(1, 15):
        for factor in (2, 3, 5, 10):
            d = factor*k*k
            size = sum(histogram(d, k-1).values())
            require(d*size <= 2*k*2**k*comb(d, k), 'lower shells')
    print("Lower shell bound passed for k=1..14 and d/k^2 in 2,3,5,10.")
    d = 5000
    hist = histogram(d, 30)
    peaks = Counter()
    for k in range(1, 16):
        sums = Counter()
        for (m, s), number in hist.items():
            if 2*d*m-s*s <= 2*d*k-k*k:
                sums[s] += number
        total = sum(sums.values())
        for s, number in sums.items():
            peaks[s] = max(peaks[s], Fraction(number, total))
        top = comb(d, k)
        require(total == 2*top + sum(n for (m, s), n in hist.items() if m < k), 'shell')
        if 2*k*2**k <= d:
            require(total <= 3*top, 'ellipsoid mass')
        if k in (1, 8, 10, 15):
            print("Ellipsoid d=5000 k=%d weight %.8f" % (k, Fraction(top, total)))
    print("Ellipsoid sum marginal maximum norm %.6f" % (sum(x*x for x in peaks.values())**0.5))
    peaks = Counter()
    for k in range(8, 17):
        for d in (isqrt(64*k**3*4**k - 1) + 1, 50000):
            counts = shifted(d, k)
            top = comb(d, k)
            for sign in (-1, 1):
                require(counts[0, k, sign*k] == top, 'missing extreme')
            require(all(m < k or (j == 0 and m == k and abs(s) == k)
                        for j, m, s in counts), 'cone shell')
            total = sum(counts.values())
            if d*d >= 64*k**3*4**k:
                require(total <= 3*top, 'cone mass')
            if d == 50000:
                sums = Counter()
                for (j, m, s), number in counts.items():
                    sums[j*d+s] += number
                for s, number in sums.items():
                    peaks[s] = max(peaks[s], Fraction(number, total))
                print("Cone d=50000 k=%d weight %.8f, nonzero shifts %d" %
                      (k, Fraction(top, total), sum(n for (j, m, s), n in counts.items() if j)))
    print("Cone sum marginal maximum norm %.6f" % (sum(x*x for x in peaks.values())**0.5))
    for d in (2, 3, 5, 10, 20, 100):
        # Integrate u^2 against d*(1-u)^(d-1) by expanding u^2=(1-(1-u))^2.
        axial = Fraction(d*d, 2)*(Fraction(1,d)-Fraction(2,d+1)+Fraction(1,d+2))
        transverse = Fraction(d, (d+1)*(d+2))
        require(axial == transverse and 2*axial != transverse, 'cone covariance')
    require(cone(50000, 6, 6, 0), 'early cone control')
    require(2*5000*2 + 0**2 <= 2*5000*2 + 2**2, 'compressed ellipsoid control')
    require(2*5000*2 - 0**2 > 2*5000*2 - 2**2, 'tilted ellipsoid')
    print("Rejected dropping translates, cone k=6 isolation, reversed ellipsoid sign, doubled axial variance.")


compare()
check_counts()
