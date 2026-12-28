"""Exact signs and rational enclosures from direct orthogonal projections."""
from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise SystemExit("Enable assertions")

TAIL = F(2 * 7**82, factorial(82))
assert TAIL < F(1, 10**50)
EPS = F(1, 10**21)


def polynomial(mu, t):
    # Coefficients in x^2 of the truncation of j_mu(t x).
    assert mu >= F(-1, 2) and 0 <= t <= 7
    terms = [F(1)]
    for i in range(1, 41):
        terms.append(-terms[-1]*t*t/(4*i*(mu+i)))
    return terms


def sign(mu, t):
    val = sum(polynomial(mu, t))
    assert abs(val) > TAIL
    return 1 if val > 0 else -1


def root(mu, k):
    lo, hi = F(3*k), F(3*k+1)
    left = sign(mu, lo)
    assert sign(mu, hi) == -left
    for _ in range(76):
        mid = (lo+hi)/2
        if sign(mu, mid) == left:
            lo = mid
        else:
            hi = mid
    assert hi-lo == F(1, 2**76)
    return (lo+hi)/2


def mean(poly, p):
    return (p+1)*sum(v/(p+1+2*i) for i, v in enumerate(poly))


def projection(f, y, p):
    return sum(a*b/(p+1+2*i+2*j)
               for i, a in enumerate(f) for j, b in enumerate(y))


def around(x):
    return (x-EPS, x+EPS)


def times(a, b):
    products = [x*y for x in a for y in b]
    return min(products), max(products)


def divide(a, b):
    assert b[0]*b[1] > 0
    return times(a, (1/b[1], 1/b[0]))


def show(pair):
    i = pair[0]*10**10
    n = i.numerator//i.denominator
    assert n < pair[0]*10**10 <= pair[1]*10**10 < n+1
    return f"{'-' if n < 0 else ''}{abs(n)//10**10}.{abs(n)%10**10:010d}"


print("Floor in units of 1e-10, each upper endpoint is one unit higher")
print("alpha Q c w1 w2")
for label in ("-0.49", "-0.40", "-0.30", "-0.272"):
    alpha = F(label)
    p = 2*alpha+1
    Q, q2 = (root(alpha+1, k) for k in (1, 2))
    f = polynomial(alpha+1, Q)
    c = around(mean(f, p))
    weights = []
    for q in (Q, q2):
        y = polynomial(alpha, q)
        endpoint = around(sum(y))
        inner = around(projection(f, y, p))
        w = divide(times((-2, -2), inner), times(c, endpoint))
        assert w[0] > 0 and w[1] < 1
        wrong = divide(times((2, 2), inner), times(c, endpoint))
        assert wrong[1] < 0
        weights.append(w)
    print(label, *map(show, [around(Q), c, *weights]))
    if alpha == F("-0.49"):
        x = F(49, 25)
        target = divide(around(sum(polynomial(alpha+1, Q*x))), c)
        mode = divide(around(sum(polynomial(alpha, Q*x))),
                      around(sum(polynomial(alpha, Q))))
        contribution = times(weights[0], mode)
        first = (target[0]+contribution[0], target[1]+contribution[1])
        assert first[1] < -weights[0][1]
        assert first[0] > -1
        print("First-mode signed error at x=49/25:", show(first))
print("Eight reversed projection signs rejected")
print("First mode plus absolute tail allowance exceeds one at the test point")
