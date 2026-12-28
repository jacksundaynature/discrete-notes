"""Mutations of the arc checks, a phase test and direct norm bounds."""
from fractions import Fraction as F
from math import ceil, cos, floor, gcd, pi, sqrt
from arc import cell, check, nodes, upper, lower


def reject(call, reason):
    try:
        call()
    except ValueError as exc:
        if str(exc) == reason:
            print('Rejected:', reason)
            return
        raise
    raise RuntimeError('accepted corrupted test')


def phase(offset):
    # The first inner slit tip has t=0 and phase pi*a.
    a = F(3, 5)
    if abs(cos(pi*(a-offset))-1) > 1e-12:
        raise ValueError('slit phase')


def reflection(factor):
    # On width pi use identical unit-mass box traces on [-1/10, 1/10].
    # The center derivative retains at least 9/10 of the point-mass norm.
    if factor < 2*F(9, 10)**2:
        raise ValueError('reflection factor')


def direct(a, b):
    # Use the definition. A degree-one trial and a three-point lower bound
    # for degree two. Floating point selects data only.
    def w(x):
        return (1-x)**float(a)*(1+x)**float(b)

    def peaks(c):
        m = (float(b-a)+float(a+b)*c)/(2*(1+float(a+b)))
        d = sqrt(m*m+(1+float(a-b)*c)/(1+float(a+b)))
        return m-d, m+d

    low, high = -0.9, 0.
    for _ in range(50):
        c = (low+high)/2
        u, v = peaks(c)
        if (c-u)*w(u) < (v-c)*w(v):
            low = c
        else:
            high = c
    c = F(round(c*10**10), 10**10)
    u, v = peaks(float(c))
    points = [-0.94, -0.15, 0.8]

    def cost(xs):
        i, j, k = xs
        return 1/(w(i)*(j-i)*(k-i))+1/(w(j)*(j-i)*(k-j))+1/(w(k)*(k-i)*(k-j))

    for _ in range(20):
        for j in range(3):
            lo = -1 if j == 0 else points[j-1]
            hi = 1 if j == 2 else points[j+1]
            def trial(x):
                xs = points.copy()
                xs[j] = x
                return cost(xs)
            for _ in range(55):
                d = (hi-lo)/3
                if trial(lo+d) < trial(hi-d):
                    hi -= d
                else:
                    lo += d
            points[j] = (hi+lo)/2

    # Exact verification by powering and integer binary search.
    N = a.denominator*b.denominator//gcd(a.denominator, b.denominator)
    scale = 10**9
    def bounds(x, y):
        power = (1-x)**int(a*N)*(1+y)**int(b*N)
        lo, hi = 0, 8*scale
        while hi-lo > 1:
            mid = (lo+hi)//2
            if mid**N*power.denominator <= scale**N*power.numerator:
                lo = mid
            else:
                hi = mid
        return F(lo, scale), F(hi, scale)

    def peak_bound(t):
        x = F(round(t*scale), scale)
        l, r = x-F(2, scale), x+F(2, scale)
        def g(y):
            return 1-y*y+(y-c)*(b-a-(a+b)*y)
        if not (-1 < l < r < 1 and (r < c or l > c) and g(l)*g(r) < 0):
            raise ValueError('peak bracket')
        return 2*max(abs(l-c), abs(r-c))*bounds(l, r)[1]

    if not -1 < c < 1 or not u < c < v:
        raise ValueError("trial order")
    top = max(peak_bound(u), peak_bound(v))
    xs = [F(round(t*scale), scale) for t in points]
    if not -1 < xs[0] < xs[1] < xs[2] < 1:
        raise ValueError('dual points')
    denom = F(0)
    for x in xs:
        term = bounds(x, x)[0]
        if term <= 0:
            raise ValueError("weight lower bound")
        for y in xs:
            if x != y:
                term *= abs(x-y)
        denom += 1/term
    bottom = 4/denom
    if not top < bottom:
        raise ValueError('strict comparison')
    print(a, b, 'W1 <=', ceil(top*10**6), '/ 10^6, W2 >=',
          floor(bottom*10**6), '/ 10^6')
    return top, bottom


if __name__ == '__main__':
    r = F(1, 2)
    c, u, v = nodes(r)
    reject(lambda: upper(r, (u, u, v)), 'peak order')
    reject(lambda: lower(r, (v, u)), 'node order')
    reject(lambda: check(factor=2), 'initial margin')
    reject(lambda: cell(F(19, 20), F(49, 50), F(-1), F(-1)), 'degree zero')
    phase(F(3, 5))
    reject(lambda: phase(0), 'slit phase')
    reflection(2)
    reject(lambda: reflection(1), 'reflection factor')
    direct(F(3, 5), F(3, 10))
    high, low = direct(F(61, 100), F(57, 500))
    if high >= F(121181, 100000) or low <= F(121183, 100000):
        raise ValueError('exterior example')
