"""Integer interval tests at outer radius 5, inner radius 1, distance 5/2."""
from fractions import Fraction as Q
from math import comb

N = 96
S = 10**50
r, e = Q(1, 5), Q(1, 2)
rho = e + r
modes = range(1, N + 1)


def scaled(x, upper):
    return -((-x * S) // 1) if upper else (x * S) // 1


def log_bounds():
    z = Q(2, 3)
    partial = sum(2 * z**k / k for k in range(1, 121, 2))
    return partial, partial + 2 * z**121 / (121 * (1 - z*z))


def factors(lam, even, upper):
    # Nonnegative factors for the original (unweighted) coefficient map.
    log5 = log_bounds()[int(upper)]
    h = lam / (6 - lam * log5) if even else Q(0)
    d = [scaled((n+lam) / (n*(n-lam)), upper) for n in modes]
    b = [scaled(h, upper)]
    b.extend(scaled(j*(j+r*lam)/(j-r*lam), upper) for j in modes)
    p = [[scaled(comb(n, j)*r**j*e**(n-j), upper) if j <= n else 0
          for n in modes] for j in range(N+1)]
    return d, b, p


def multiply(f, x):
    d, b, p = f
    y = [weight * sum(a*t for a, t in zip(row, x)) for weight, row in zip(b, p)]
    return [scale * sum(a*t for a, t in zip(column, y))
            for scale, column in zip(d, zip(*p))]


def certify(value, even, upper):
    # upper=True tests an upper bound on the operator at the LOWER endpoint.
    lam = 5 * value
    f = factors(lam, even, upper)
    x = [S] * N
    for _ in range(30):
        y = multiply(f, x)
        x = [max(1, a*S // max(y)) for a in y]
    y = multiply(f, x)
    ratios = [Q(a, t*S**4) for a, t in zip(y, x)]
    if upper:
        c = (1+lam)/(1-lam) * ((1+lam*r)/(1-lam*r) + lam/2)
        tail = 2*c*rho**(N+2)/(1-rho**2)
        assert max(ratios) + tail < 1, "upper test failed"
    else:
        assert min(ratios) > 1, "lower test failed"


for parity, left in [('even', 1609104075), ('odd', 1760828403)]:
    low, high = Q(left, 10**10), Q(left+1, 10**10)
    certify(low, parity == 'even', True)
    certify(high, parity == 'even', False)
    print(parity, low, '< sigma <', high)
    try:
        certify(high, parity == 'even', True)
    except AssertionError as exc:
        assert str(exc) == 'upper test failed'
        print('reversed endpoint rejected')
    else:
        raise RuntimeError('invalid upper test accepted')
