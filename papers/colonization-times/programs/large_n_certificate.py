"""Interval certificate for the numerical conditions of Section 7 at N = 300000. All inputs are exact rationals.

Written by Codex for the report ANS-446; only this text was changed.  Needs mpmath.
Usage: python3 large_n_certificate.py

The six-stage tail is evaluated by a finite partial-fraction formula,
not uniformization. Run in one Python process; no numerical thread pools.
"""
from fractions import Fraction as F
from math import factorial
from mpmath import iv

iv.dps = 60


def Q(n, d=1):
    return iv.mpf(n) / d


def certify(label, value, lower=F(0)):
    threshold = Q(lower.numerator, lower.denominator)
    assert value.a > threshold, (label, value, lower)
    print(label, iv.nstr(value, 25), " > ", str(lower))


# Convexity of 1/t and telescoping trapezoid errors give
# gamma > H_M - log(M) - 1/(2M).
M = 10000
g = Q(577215664, 10**9)
hm = sum((Q(1, k) for k in range(1, M + 1)), Q(0))
certify("gamma lower bound", hm - iv.log(Q(M)) - Q(1, 2 * M) - g)
N = 300000
d1, d2 = Q(3, 20), Q(2, 5)
L = iv.log(Q(N))


def constants(m):
    D = N - m
    K2 = 2 * D / (N - 2 * m - 1)
    A = 1 + K2
    kappa = A * D / (D - m)
    den = (D - m) / A - 1 - kappa
    K = (1 - m / D) ** -3 * D / den
    return K, K2, den


def hbound(delta):
    return iv.log((1 - delta) * N) + g


K1 = constants(d1 * N)[0]
certify("1 I beta=1+m", hbound(d1) - K1 - Q(7, 2), F(207145465, 10**8))
certify("2 I m=2", hbound(Q(100, N)) - 2 * (constants(Q(2))[0] + Q(5, 2)) - 1,
        F(118797999, 10**8))
certify("3 I 3..100", hbound(Q(100, N)) - Q(3, 2) * (constants(Q(100))[0] + Q(5, 2)) - Q(1, 2),
        F(443122046, 10**8))
certify("4 I >100", hbound(d1) - Q(101, 100) * (K1 + Q(5, 2)) - Q(1, 100),
        F(296190685, 10**8))
D = Q(N - 1)
K2 = 2 * D / (N - 3)
certify("5 m=1 small a", iv.log(D / (D / 25 + 1)) - 1 - K2, F(21877915, 10**8))
certify("6 m=1 large a", D / 50 * (1 - Q(183, 100) / iv.sqrt(D))
        - (3 + iv.log(D) + Q(50, 49) * K2), F(596228102344, 10**8))

slacks = []
for i in range(2000):
    p = d1 + Q(i, 8000)
    q = d1 + Q(i + 1, 8000)
    Kq = constants(q * N)[0]
    value = p * L + g - (4 * q + Q(1, N)
            + (1 - p) * (1 + iv.log(1 - q + q * Kq)))
    assert value.a > Q(16187446, 10**8), (i, value)
    slacks.append(value)
idx = min(range(len(slacks)), key=lambda i: slacks[i].a)
certify("7 II all 2000 intervals, minimum index " + str(idx), slacks[idx], F(16187446, 10**8))
certify("8 II m/2>=H_N", d1 * N / 2 - L - 1, F(2248638846224, 10**8))


def tails(x):
    ea, eb = iv.exp(-Q(5, 3) * x), iv.exp(-Q(5, 2) * x)
    P = ea * (Q(75, 2) * x*x - 225*x + 513) - eb * (25*x*x + 200*x + 512)
    psi = ea * (Q(45, 2) * x*x - 108*x + 243) - eb * (10*x*x + 88*x + 240)
    return P, psi


x0 = Q(1247, 100)
P, psi = tails(x0)
certify("9 III main", L + g - x0 - N * psi, F(4216344, 10**8))
certify("10 III residual", 1 - psi / P, F(32314770, 10**8))
print("P(x0)", iv.nstr(P, 25))
print("psi(x0)", iv.nstr(psi, 25))

# Rational verification of the inverse Laplace transform of the density:
# f(x) = exp(-a*x)(1080-450*x+125*x^2/2)
#      - exp(-b*x)(1080+450*x+125*x^2/2).
# Multiplying its Laplace transform by (s+a)^3(s+b)^3 must give a^3 b^3.
def mul(a, b):
    v = [F(0)] * (len(a) + len(b) - 1)
    for i, u in enumerate(a):
        for j, w in enumerate(b):
            v[i+j] += u*w
    return v


def power(a, k):
    v = [F(1)]
    for _ in range(k):
        v = mul(v, a)
    return v


a, b = F(5, 3), F(5, 2)
poly = [F(0)] * 6
for rate, other, cs in ((a, b, [F(1080), F(-450), F(125, 2)]),
                        (b, a, [F(-1080), F(-450), F(-125, 2)])):
    for j, c in enumerate(cs):
        term = mul(power([rate, F(1)], 2-j), power([other, F(1)], 3))
        for k, u in enumerate(term):
            poly[k] += c * factorial(j) * u
assert poly == [a**3 * b**3] + [F(0)] * 5, poly
print("Exact density Laplace-transform identity passed")

# The all-N extension also has a direct check without any IFR citation.
# P-psi = exp(-a*x) A(x) - exp(-b*x) B(x).
# A/B increases for x>=5 since A'B-AB'=3435*x^2+60*x-62064>0.
assert 3435 * 25 + 60 * 5 - 62064 > 0
certify("P(x0)-psi(x0)", P - psi)

certify("K denominator, worst endpoint delta=.40", constants(d2 * N)[2])
certify("H_N <= (N-1)/4", Q(N-1, 4) - L - 1)
certify("N-u* >= 2H_N", Q(8, 15) * N - 2 * (L + 1))
peak = (4 + 2 * iv.sqrt(Q(3))) * iv.exp(-(1 + iv.sqrt(Q(3))) / 2)
certify("1.91 analytic bound", Q(191, 100) - peak)
certify("1.83 analytic bound", Q(183, 100) - Q(191, 100) * iv.sqrt(iv.pi)/2 * Q(50, 49)**Q(3, 2))
print("ALL TEN CONDITIONS AND AUXILIARY CERTIFICATES PASSED")
