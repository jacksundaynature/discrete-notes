"""Exact rational tests. A univariate factor is (callable, integral)."""
from fractions import Fraction as F


def mid(n):
    return [(F(2*i+1, 2*n), F(1, n)) for i in range(n)]


def trap(n):
    return [(F(i, n), F(1 if i in (0, n) else 2, 2*n)) for i in range(n+1)]


def apply(rule, g):
    return sum(w*g(x) for x, w in rule)


def value(blend, rule, terms):
    total = 0
    for weight, (g, j), (h, k) in terms:
        a, b = apply(rule, g), apply(rule, h)
        total += weight*(a*b + apply(blend, g)*(k-b) + (j-a)*apply(blend, h))
    return total


def integral(terms):
    return sum(w*j*k for w, (_, j), (_, k) in terms)


def corner(n, endpoint):
    c = F(1, 8*n)
    g = (lambda t: max(c-t, 0)**3, c**4/4)
    terms = [(1, g, g)]
    if endpoint:
        line = (lambda t: 1-t, F(1, 2))
        bump = (lambda t: 20*t*g[0](t)/c**5, F(1))
        terms += [(-c**3*g[1], line, bump), (-c**3*g[1], bump, line)]
    return terms


def check_data(terms, blend, nodes, traces_only_at_nodes=False):
    traces = [z for z, _ in blend]
    for x in nodes:
        for y in nodes + (traces if traces_only_at_nodes else []):
            assert sum(w*g(x)*h(y) for w, (g, _), (h, _) in terms) == 0
            assert sum(w*g(y)*h(x) for w, (g, _), (h, _) in terms) == 0
    for z, _ in blend:
        assert sum(w*g(z)*k for w, (g, _), (_, k) in terms) == 0
        assert sum(w*j*h(z) for w, (_, j), (h, _) in terms) == 0


def constant(n, endpoint):
    if endpoint:
        return F(4*n-1, 8*n-4)
    return F(1, 4) if n == 1 else F(1, 2)


def check_examples():
    square = (lambda x: x*x, F(1, 3))
    for n in range(1, 13):
        for endpoint, blend in enumerate([mid(1), trap(1)]):
            terms = corner(n, endpoint)
            nodes = [x for x, _ in mid(n) + mid(2*n)]
            check_data(terms, blend, nodes, traces_only_at_nodes=True)
            exact = integral(terms)
            assert exact == (1-32*n if endpoint else 1)*F(1, 8*n)**8/16
            a, b = [value(blend, mid(k), terms) for k in (n, 2*n)]
            assert a == b == 0 and abs(exact-b) > 0
            factor = F(1, 2) + (F(1, 4*(2*n-1)) if endpoint else 0)
            multiplier = F(4*n-1, 4*n-3) if endpoint else 1
            assert abs(exact-b) > factor*abs(exact-a)
            assert abs(exact-b) > multiplier*abs(a-b)
            poly = [(1, square, square)]
            errors = [integral(poly)-value(blend, q, poly)
                      for q in (mid(n), mid(2*n), trap(n), trap(2*n))]
            if n == 2:
                print("quadratic product", "HE"[endpoint], *errors)
            sign = 1-2*endpoint
            coarse, fine, opposite, refined = [sign*e for e in errors]
            assert 0 < fine < coarse and opposite < refined <= 0
            assert coarse-refined <= constant(n, endpoint)*(coarse-opposite)
    print("n=1..12: 24 zero-data examples, 24 polynomial cases")
    print("Rejected both source estimates on each of the 24 zero-data cases")


def check_hinges(n, endpoint):
    blend = trap(1) if endpoint else mid(1)
    sign = 1-2*endpoint
    meshes = [mid(n), mid(2*n), mid(3*n), trap(n), trap(2*n)]
    grid = [F(i, 8*n) for i in range(8*n+1)]
    factors = [(lambda x, t=t: max(x-t, 0), (1-t)**2/2) for t in grid]
    samples = [[apply(q, g) for g, _ in factors] for q in meshes + [blend]]
    maximum = 0
    for i, (x, j) in enumerate(factors):
        for k, (y, h) in enumerate(factors):
            u, v = samples[-1][i], samples[-1][k]
            signed = []
            for row in samples[:-1]:
                a, b = row[i], row[k]
                signed.append(sign*(j*h - a*b - u*(h-b) - v*(j-a)))
            coarse, fine, triple, old, new = signed
            assert 0 <= fine <= coarse and 0 <= triple <= coarse
            assert old <= new <= 0
            both_flat = i % 8 not in (3, 4, 5) and k % 8 not in (3, 4, 5)
            edge = min(i, k, 8*n-i, 8*n-k)
            equal = both_flat or edge <= (0 if endpoint else 2)
            assert (fine == coarse) == equal
            if coarse != old:
                maximum = max(maximum, coarse/(coarse-old))
            if i % 4 == k % 4 == 0:
                assert new == 0
            elif i and k and i < 8*n and k < 8*n:
                assert new < 0
    assert maximum == constant(n, endpoint)
    return len(grid)**2


def tent_primitive(t, h):
    # Second derivative is the unit-mass tent of radius h centered at t.
    def diff(x, power):
        return (max(x-t+h, 0)**power - 2*max(x-t, 0)**power
                + max(x-t-h, 0)**power)
    return (lambda x: diff(x, 3)/(6*h*h), diff(1, 4)/(24*h*h))


def check_sharpness(n, endpoint):
    blend = trap(1) if endpoint else mid(1)
    u = F(1, 2*n)
    v = u if endpoint or n == 1 else F(1, n)
    h = F(1, 100000*n)
    terms = [(1, tent_primitive(u, h), tent_primitive(v, h))]
    exact = integral(terms)
    a, b = [value(blend, q, terms) for q in (mid(n), trap(n))]
    ratio = abs(exact-a)/abs(a-b)
    c = constant(n, endpoint)
    assert c-F(1, 10000) < ratio <= c
    # Non-nested panel counts need not improve the error.
    if n >= 2:
        bump = tent_primitive(F(1, n), h)
        terms = [(1, bump, bump)]
        old, new = [abs(integral(terms)-value(blend, mid(k), terms))
                    for k in (n, n+1)]
        assert new > old


def check_moments(n, endpoint, eps):
    # g''(t)=1+t. Replace it by two symmetric tents per interval.
    knots = [x for x, _ in trap(2*n)]
    atoms = []
    width = eps/(4*n)
    for a, b in zip(knots, knots[1:]):
        mass = b-a+(b*b-a*a)/2
        first = (b*b-a*a)/2+(b**3-a**3)/3
        left, right = a+2*width, b-2*width
        w = (right*mass-first)/(right-left)
        assert 0 < w < mass
        atoms.extend([(left, w), (right, mass-w)])

    def smooth(x):
        # Twice-integrated tents, evaluated at knots outside their supports.
        return sum(w*(x-t) for t, w in atoms if t < x)

    def original(x):
        return x*x/2+x**3/6

    j = F(5, 24)
    # Variance of the normalized tent is width squared divided by six.
    avg = sum(w*((1-t)**2+width**2/6)/2 for t, w in atoms)
    for z in knots:
        assert smooth(z) == original(z)
    g, h = (original, j), (smooth, avg)
    affine = (lambda x: F(2, 3)*x if endpoint else original(F(1, 2)),
              F(1, 3) if endpoint else original(F(1, 2)))
    delta = (lambda x: original(x)-smooth(x), j-avg)
    change = [(1, h, h), (-1, g, g), (1, delta, affine), (1, affine, delta)]
    blend = trap(1) if endpoint else mid(1)
    check_data(change, blend, knots)
    assert value(blend, trap(2*n), change) == 0
    return abs(value(blend, trap(2*n), [(1, g, g)]) - j*j - integral(change))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    check_examples()
    count = sum(check_hinges(n, e) for n in range(1, 9) for e in (0, 1))
    print("Hinge pairs including both grids, n=1..8:", count)
    for n in range(1, 13):
        for e in (0, 1):
            check_sharpness(n, e)
    print("Rejected 24 lowered coefficients and 22 non-nested comparisons")
    for n in (1, 2, 3, 5):
        for e in (0, 1):
            residuals = [check_moments(n, e, F(1, k)) for k in (8, 32, 128)]
            assert residuals[0] > residuals[1] > residuals[2] > 0
            print("fixed data", n, "HE"[e], *residuals)
