"""Rational bounds from the original phase and its partial derivative."""
from fractions import Fraction as Q
from math import isqrt

N = 32768
scale = 10**22
unit = Q(1, scale)


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


def root(y):
    n = isqrt((scale**2 * y.numerator) // y.denominator)
    return Q(n, scale)


def atan_bounds(z):
    require(0 < z < 1, "series domain")
    low = sum((-1)**j * z**(2*j+1) / (2*j+1) for j in range(40))
    return low, low + z**81 / 81


u, v = atan_bounds(Q(1, 2))
w, z = atan_bounds(Q(1, 3))
half_pi = (2*(u+w), 2*(v+z))


def segment(b, end, sign):
    # v=i/j. Use integers for the two weighted sums.
    m, d = b.as_integer_ratio()
    h2 = d*d - m*m
    start = 1 - end
    j = N * end.denominator
    total = deriv = 0
    for index in range(N+1):
        i = start.numerator*N + index*end.numerator
        L = j*j + i*i
        H = sign * (j*j - i*i)
        A, B = d*L + m*H, d*L - m*H
        g = isqrt((scale**2 * 2*h2*d*L*j**4) // (A*B*B))
        num = -2*m*d*A*B + d*H*h2*(2*A-B)
        den = 2*h2*A*B
        weight = 1 if index in (0, N) else 4 if index%2 else 2
        total += weight*g
        deriv += weight*(g*num // den)
    factor = end/(3*N*scale)
    return total*factor, deriv*factor


def phase(b, x):
    base, slope = segment(b, Q(1), 1)
    tail, velocity = segment(b, 1-1/x, -1)
    error = Q(2*24*300*8**4, 180*N**4) + 32*unit
    return base+tail-error, base+tail+error, slope+velocity-error, slope+velocity+error


def scaled(lo, hi):
    require(lo <= hi, "inverted interval")
    return (lo*10**11).__floor__(), (hi*10**11).__ceil__()


def check(b, left, right, positive):
    def sine(x):
        return 2*x/(1+x*x)

    def cosine(x):
        return (1-x*x)/(1+x*x)

    sl, sh = sine(right), sine(left)
    cl, ch = cosine(right), cosine(left)
    dl, dh = 1+b*cl, 1+b*ch
    h2 = 1-b*b
    require(Q(79,100) < b < Q(4,5) and 1 < left < right and ch < -b, "wrong branch")
    # Bounds on tan(alpha), f and alpha_b throughout the bracket.
    tl = b*sl/(root(h2*dh/2)+unit)
    th = b*sh/root(h2*dl/2)
    fl = root(h2*dl/2)/(2*dh-h2)
    fh = (root(h2*dh/2)+unit)/(2*dl-h2)
    al = tl/(1+th**2)*(1/(b*h2)-ch/(2*dh))
    ah = th/(1+tl**2)*(1/(b*h2)-cl/(2*dl))
    bounds = []
    for x in (left, right):
        low, high, db_low, db_high = phase(b, x)
        t = b*sine(x)
        rad = h2*(1+b*cosine(x))/2
        arcl = atan_bounds(t/(root(rad)+unit))[0]
        arch = atan_bounds(t/root(rad))[1]
        residual = scaled(low-arch-half_pi[1], high-arcl-half_pi[0])
        bounds.append((db_low, db_high))
        print('b', b, 'x', x, 'residual', residual)
        require(residual[1] < 0 if x == left else residual[0] > 0, "shooting bracket")
    # The derivative integrand is negative on the reciprocal tail added here.
    require(-b/h2 + 1/(2*dl) - 1/2 < 0 and ch < -Q(9,10), "tail sign")
    low = bounds[1][0] - ah
    high = bounds[0][1] - al
    require(low <= high < 0, "phase derivative")
    ml = sl*fl - b*(b+cl)*low
    mh = sh*fh - b*(b+ch)*high
    print('M interval', scaled(ml, mh))
    require(ml > 0 if positive else mh < 0, "derivative sign")


def radius(b, x, side):
    p = 2*b*x/(1+b+(1-b)*x*x)
    return half_pi[side] + atan_bounds(p)[side]


def main():
    lo, hi = Q('0.79572489'), Q('0.79572490')
    xmin, xmax = Q('16.637580265'), Q('16.637581335')
    check(lo, xmin, Q('16.637580270'), True)
    check(hi, Q('16.637581325'), xmax, False)
    require((1-xmin*xmin)/(1+xmin*xmin) < -hi, "rectangle")
    rmin, rmax = radius(lo, xmax, 0), radius(hi, xmin, 1)
    require(Q('1.9968450374') < rmin < rmax < Q('1.9968450855'), "radius")
    print('a in (0.397862445, 0.397862450)')
    print('R in (1.9968450374, 1.9968450855)')


if __name__ == '__main__':
    main()
