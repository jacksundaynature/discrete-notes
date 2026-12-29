"""Exact checks for the two strict comparisons and the normalized interval."""
from fractions import Fraction as Q


def check(condition):
    if not condition:
        raise AssertionError("failed rational inequality")


def margins(s, lower3, upper2, lower7, lower_root):
    return (lower3 - 2 + s * (2 * lower_root + 4 - 4 * upper2),
            lower7 - 2 - 4 * s * (upper2 - 1))


def atan_partial(n, terms):
    return sum(Q((-1)**k, (2*k+1)*n**(2*k+1)) for k in range(terms))


def verify():
    # Machin identity and alternating series with denominators 5 and 239.
    pi_lo = 16*atan_partial(5, 6) - 4*atan_partial(239, 3)
    pi_hi = 16*atan_partial(5, 7) - 4*atan_partial(239, 2)
    check(Q("3.14159") < pi_lo < pi_hi < Q("3.14160"))
    print("Machin bounds: 3.14159 < pi < 3.14160.")
    s = Q(5, 13)
    a, b = Q("1.73205"), Q("1.73206")
    c, d = Q("1.41422"), Q("2.64575")
    r = Q("1.1872")
    check(a*a < 3 < b*b and c*c > 2 and d*d < 7)
    check(r*r < Q("3.14159") - b)
    check(Q("3.14160") - a < 4 * (a/2) / (1 + a/2))
    m3, m6 = margins(s, a, c, d, r)
    check(m3 > Q("0.008") and m6 > Q("0.008"))
    print("At s = 5/13, strict lower bounds for gaps (3;9), (6;6):", m3, m6)
    check(margins(Q(7, 20), a, c, d, r)[0] < 0)
    check(margins(Q(9, 20), a, c, d, r)[1] < 0)
    print("Controls: lower-bound test rejects 7/20 and 9/20 as expected.")


verify()
