"""Output CDFs and closed-form Fourier integrals, including adverse cases."""
from math import atan, ceil, cos, e, erf, exp, floor, hypot, log, pi, sin, sqrt
from itertools import product


def normal(x):
    return (1 + erf(x / sqrt(2))) / 2


def interval(lam, b, center, r):
    if lam < 0:
        return interval(-lam, -b, -center, r)
    if not lam:
        if not b:
            return float(abs(center) <= r)
        return normal((center+r)/abs(b)) - normal((center-r)/abs(b))
    shift = b / (2*lam)

    def cdf(y):
        z = sqrt(max(0, y/lam + shift**2))
        return normal(z-shift) - normal(-z-shift)

    return cdf(center+r) - cdf(center-r)


def modulus(lam, b):
    return exp(-b*b / (2*(1+4*lam*lam))) / (1+4*lam*lam)**.25


def check(condition, details):
    if not condition:
        raise AssertionError(details)


def gaussian_grid():
    count = 0
    smallest = 1e100
    for lam, b in product([0, .125, .9, 1, 1.01, 2, 8, 64, 1024, -4],
                          [0, .25, 1, 2, 4, 10, 50, 500]):
        sigma = hypot(sqrt(2)*lam, b)
        h = modulus(lam, b)
        if sigma <= 2:
            check(h <= exp(-sigma**2/18)+1e-14, (lam, b))
            continue
        check(h*sqrt(sigma) < .85, (lam, b))
        for r in [1, sqrt(sigma), floor(sigma), sigma]:
            centers = [lam + sigma*j/8 for j in range(-32, 33)]
            if lam:
                centers.append(-b*b/(4*lam) + r*(1 if lam > 0 else -1))
            q = max(interval(lam, b, x, r) for x in centers)
            check(q >= sqrt(r)*h/5, (lam, b, r, q))
            if h:
                smallest = min(smallest, q/(sqrt(r)*h))
            count += 1
    print("Gaussian large-term windows:", count, "min sampled Q/(sqrt(r)*H) %.6f" % smallest)

    # Dense forms obtained by rotation have the same eigenvalue calculation.
    for n in [1, 2, 3, 10, 100, 1000]:
        terms = [(20*(-1)**i/(i+1), (i%5)/3) for i in range(n)]
        log_h = sum(log(modulus(a, b)) for a, b in terms)
        var = sum(2*a*a + b*b for a, b in terms)
        q_lower = .5/(1+sqrt(2*var)/3)
        check(exp(log_h) <= 200*q_lower, n)
        print("quadratic n=%d H=%.7g Q(3) lower=%.7g" % (n, exp(log_h), q_lower))

    # The variance-only replacement must fail at a rank-one singularity.
    a = 10**6
    check(modulus(a, 0) > 200/sqrt(2*a*a), "rank-one control")
    print("REJECT variance-only K=200 for lambda=1000000")


def variables(d, tilt, scale, n):
    # Split the input at the critical point and integrate each branch CDF.
    def phase(x):
        return scale*(x**d-x/4)

    def mass(x):
        return (exp(tilt*x)-1)/(exp(tilt)-1)

    root = (1/(4*d))**(1/(d-1))
    bins = {}
    for a, b in ((0, root), (root, 1)):
        if phase(a) > phase(b):
            a, b = b, a
        low, high = floor(phase(a)*n), ceil(phase(b)*n)
        last = mass(a)
        for j in range(low, high):
            left, right = a, b
            for _ in range(40):
                mid = (left+right)/2
                if phase(mid) < (j+1)/n:
                    left = mid
                else:
                    right = mid
            value = mass(right)
            bins[j] = bins.get(j, 0) + abs(value-last)
            last = value
    check(abs(sum(bins.values())-1)<1e-8, d)
    return bins


def sums():
    for d in (2, 3, 5):
        n = 32
        a = variables(d, 3, 60, n)
        b = variables(d, -3, -40, n)
        conv = [0.] * (max(a)+max(b)-min(a)-min(b)+1)
        start = min(a)+min(b)
        for i, u in a.items():
            for j, v in b.items():
                conv[i+j-start] += u*v
        # Each sum bin occupies an interval of length 2/n.
        window = 2*n-1
        q = max(sum(conv[i:i+window]) for i in range(len(conv)))
        h = abs(sum(p*complex(cos((i+start+1)/n), sin((i+start+1)/n))
                    for i, p in enumerate(conv)))
        check(h <= q, d)
        print("CDF convolution d=%d H=%.7f inner_mass=%.7f" % (d, h, q))


def adverse():
    for n in (32, 256, 4096, 65536):
        widths = [1.] + [log((j+1)/j) for j in range(1, n)]
        phase = sum(x/(x+2j*pi) for x in widths) / n
        t = 10*pi*n/7
        beta = 1/log(n)
        check(abs(sum(widths)-1-log(n)) < 1e-10, n)
        check(abs(phase)*t**(1-beta) >= 1/(2*e*beta), n)
        print("polygon N=%d t*abs(Im)=%.6f" % (n, -t*phase.imag))
    check(-t*phase.imag > 6, "convex control")
    print("REJECT uniform convex endpoint K=3 C=2")
    for k in (64, 1024):
        check(2*sin(.5) > 6*(2/k)**.7, k)
    print("REJECT unrestricted density K=6 alpha=0.7")


gaussian_grid()
sums()
adverse()
