"""Recompute continuous examples and certify separate finite transport problems."""
from fractions import Fraction as Q
from itertools import product
from math import prod, log
from functools import lru_cache
import warnings
import numpy as np
from scipy.optimize import linprog, OptimizeWarning
from scipy.sparse import coo_matrix


def require(ok):
    if not ok:
        raise AssertionError("check failed")


def reject(test):
    try:
        test()
    except AssertionError:
        return
    raise AssertionError("control escaped")


def integral(f, a, b, degree):
    # Integrate the interpolant at equally spaced nodes by exact arithmetic.
    total = Q(0)
    for i in range(degree + 1):
        poly = [Q(1)]
        for j in range(degree + 1):
            if i == j:
                continue
            coeff = [Q(0)] * (len(poly) + 1)
            for m, c in enumerate(poly):
                coeff[m] -= c * j / (i - j)
                coeff[m + 1] += c / (i - j)
            poly = coeff
        weight = sum(c * degree**(m+1) / (m + 1) for m, c in enumerate(poly))
        total += weight * f(a + (b - a) * i / degree)
    return total * (b - a) / degree


@lru_cache(None)
def constant(d):
    k = d - 1
    def residual(x):
        return log((1-k*x)/x) - d*(1-d*x)
    lo, hi = Q(0), Q(1, d*k)
    for _ in range(64):
        x = (lo + hi)/2
        if residual(x) > 0:
            lo = x
        else:
            hi = x
    require(abs(residual(x)) < 1e-12)
    reject(lambda: require(abs(residual(x*101/100)) < 1e-12))
    r = 1-k*x
    v, w = log(x), log(r)
    mean = (r*w - x*v)/(r-x) - 1
    require(abs(mean - (w-(w-v)/d)) < 1e-12)
    require(abs(d*mean - log(x*r**k)) < 1e-12)
    reject(lambda: require(abs(mean - (v+x*(w-v)/(r-x))) < 1e-12))
    return d*integral(lambda z: z*(1-k*z)**k, Q(0), x, d) + (r-x)*x*r**k


def formula(p, n, maximum=False):
    d = len(p)
    a = sorted([Q(min(i, n-i), n) for i in p], reverse=True)
    if sum(2*i > n for i in p) % 2 != maximum:
        a[0] = 1-a[0]
    # The first intersection is the largest of the affine lower bounds
    # from prefixes with more than two active coordinates.
    b = max([Q(0)] + [(sum(a[:j])-1)/(j-2) for j in range(3, d+1)])
    R = max(2*b, 1-sum(a))
    require(sum(max(x-b, 0) for x in a) == 1-R)
    c = min(a[0], 1-a[0])
    endpoint = sum(max(x-c, 0) for x in a) + 2*c - 1
    require(b <= c and endpoint == min(2*a[0]-1, 0))
    if a == [Q(2,5)]*3:
        require(b == Q(1,5) and endpoint == -Q(1,5))
    cuts = sorted(set([b] + [x for x in a if x > b]))
    outer = Q(0)
    for l, h in zip(cuts, cuts[1:]):
        active = [i for i, x in enumerate(a) if x >= h]
        def branch(t):
            mass = sum(max(x-t, 0) for x in a)
            y = [1-mass-min(t, x) for x in a]
            return sum(t*prod(y[:i]+y[i+1:]) for i in active)
        outer += integral(branch, l, h, d)
    if sum(a) < 1:
        inner = -(R**(d+1))*constant(d)
    else:
        ranks = sorted({Q(0), R, *(2*x for x in a if 2*x < R)})
        inner = sum(integral(lambda u: prod(max(u/2, u-x) for x in a), l, h, d)
                    for l, h in zip(ranks, ranks[1:]))
    return (1 if maximum else -1)*(outer+inner)


def grid(p, n, maximum):
    d = len(p)
    tuples = list(product(range(n), repeat=d))
    costs = [(-1 if maximum else 1)*prod(2*j+1-2*i for j, i in zip(t, p))
             for t in tuples]
    # Unit marginal weights. Each column records one complete tuple.
    rows = [i*n+j for t in tuples for i, j in enumerate(t)]
    cols = np.repeat(np.arange(len(tuples)), d)
    matrix = coo_matrix((np.ones(len(rows)), (rows, cols)), shape=(d*n, len(tuples)))
    with warnings.catch_warnings():
        warnings.filterwarnings("ignore", message="Unrecognized options.*", category=OptimizeWarning)
        sol = linprog(costs, A_eq=matrix, b_eq=np.ones(n*d), method="highs-ds",
                      options={"threads": 1})
    require(sol.success)
    weights = {t: Q(float(w)).limit_denominator(10**6)
               for t, w in zip(tuples, sol.x) if w > 1e-9}
    dual = [Q(float(v)).limit_denominator(10**6) for v in sol.eqlin.marginals]
    def primal(w):
        totals = [Q(0)]*(n*d)
        for t, mass in w.items():
            require(mass >= 0)
            for i, j in enumerate(t):
                totals[i*n+j] += mass
        require(totals == [1]*(n*d))
    def bound(v):
        for t, cost in zip(tuples, costs):
            require(sum(v[i*n+j] for i, j in enumerate(t)) <= cost)
    primal(weights)
    bound(dual)
    require(sum(weights.get(t, 0)*cost for t, cost in zip(tuples, costs)) == sum(dual))
    altered = weights.copy()
    del altered[next(iter(altered))]
    reject(lambda: primal(altered))
    reject(lambda: bound([v+1 for v in dual]))
    return (-1 if maximum else 1)*sum(dual)/(n*(2*n)**d)


formula((2,2,2), 5)
print("Cutoff (2/5, 2/5, 2/5): b = 1/5, g(c) = -1/5")
for power in range(7):
    require(integral(lambda z: z**power, Q(0), Q(1), 6) == Q(1,power+1))
for d in (3, 4, 5, 6):
    print("C", d, format(float(constant(d)), ".14f"))
print("Log means for d = 3 through 6 agree with the upper endpoint and log product per coordinate.")
for p, n, low, high in [
        ((3,)*3, 7, -Q(81,448), Q(337,1792)),
        ((1,)*3, 5, -Q(17,320)+constant(3)/20, Q(257,1280)),
        ((4,3,3), 8, -Q(1835,49152), Q(1835,49152))]:
    scale = Q(1) if p[0] == 4 else Q(n,4)**3
    for maximum, target in enumerate((low,high)):
        value = scale*formula(p,n,maximum)
        require(value == target)
        print("example", p, maximum, value if value.denominator < 10**8 else f"{float(value):.12f}")
reject(lambda: require(formula((4,3,3),8)+Q(1,512) == -Q(1835,49152)))
reject(lambda: require(Q(7,4)**3*formula((3,3,3),7,True) == Q(175,1024)))
for n, p in [(7,(3,3,3)), (5,(1,1,1)), (6,(2,)*4), (6,(4,)*4),
             (6,(3,2,1)), (8,(4,3,3)), (8,(3,2,1)), (8,(6,1,1)),
             (8,(6,2,1)), (6,(3,2,2,2)), (12,(9,3,2)), (12,(5,5,4)),
             (8,(4,4,3,1)), (5,(1,1,1,1,1)), (16,(7,5,4))]:
    values = []
    for maximum in (False, True):
        opt = grid(p,n,maximum)
        exact_or_approx = formula(p,n,maximum)
        gap = (1 if maximum else -1)*(exact_or_approx-opt)
        error = prod(Q(max(i,n-i),n)+Q(1,2*n) for i in p)-prod(Q(max(i,n-i),n) for i in p)
        require(-1e-13 <= gap <= error+1e-13)
        values.append(opt)
    print(n, p, *values)
print("All controls rejected: root perturbations, missing central term, wrong maximum, deleted rows, raised prices.")
