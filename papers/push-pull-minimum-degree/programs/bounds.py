"""The table after Theorem 1.1 and the values w_d of Theorem 1.2, in exact arithmetic (fractions).

usage: bounds.py [FACTOR]     default 1.   control: FACTOR 21/20 multiplies every w_delta by 21/20
Exit status 3 if for some delta the largest Delta is smaller than delta, or w_delta is not attained at beta = 1.
"""
import sys
from fractions import Fraction as F


def w(delta):
    """(w_delta, smallest beta that attains it).  For beta >= max m(delta+1-m) the value is (delta+1)/beta, so the search is finite."""
    best = None
    for b in range(1, (delta + 1) ** 2 // 4 + 1):
        x = F(1, b) + sum(F(1, max(b, m * (delta + 1 - m) - b)) for m in range(1, delta + 1))
        if best is None or x > best[0]:
            best = x, b
    return best


def H(m):
    return sum(F(1, i) for i in range(1, m + 1))


def main():
    factor = F(sys.argv[1]) if len(sys.argv) > 1 else F(1)
    bad = 0
    print('delta, w_delta, smallest beta that attains it, largest Delta allowed in Theorem 1.1, delta*w_delta/(2(delta+1))')
    for d in range(2, 61):
        x, b = w(d)
        x *= factor
        D = min(int(2 * (d + 1) / x), 2 * d)
        while D * H(d) / (d + 1) > d - F(2, 3):
            D -= 1
        bad += D < d or b != 1
        print(' %2d  %.5f  %d  %3d  %.5f' % (d, x, b, D, d * x / 2 / (d + 1)))
    print('factor', factor, ' values of delta with a failure:', bad)
    sys.exit(3 if bad else 0)


if __name__ == '__main__':
    main()
