"""Three nodes, one at zero. Integrate in radius and signed ratio."""
from itertools import product
from math import fsum, sqrt


def direct(s, u):
    nodes = (0., s, s*u)
    coeff = []
    for i, x in enumerate(nodes):
        a, b = nodes[i-2], nodes[i-1]
        d = (x-a)*(x-b)
        coeff.append((1/d, -(a+b)/d, a*b/d))

    def norm(a, b, c):
        vals = [a+c-b, a+c+b]
        if a and abs(b) < 2*abs(a):
            vals.append(c-b*b/(4*a))
        return max(map(abs, vals))

    m = max(norm(*p) for p in coeff)
    leb = max(norm(*(sum(e*v for e, v in zip(signs, col))
                     for col in zip(*coeff))) for signs in product((-1, 1), repeat=3))
    return m, leb


def radius_check():
    comparisons = 0
    for i in range(1, 21):
        s = i/20
        for j in range(1, 40):
            v = j/40
            plus = (1+s)/(s*s*v*(1-v))
            middle = (1+s)*(1-s*v)/(s*s*v)
            left = (1+s)/(s*s*v*(1+v))
            inner = 1/(4*v*(1+v))
            for u, pair in [(v, (plus, 2*plus+1)), (-v, (max(middle, left), 1+2*max(middle, inner)))]:
                norms = direct(s, u)
                for a, b in zip(norms, pair):
                    assert abs(a-b) <= 1e-11*b
                for t in (2, 3, 10, 100, 10000, 1000000):
                    for lebesgue, norm in enumerate(norms):
                        if abs(norm-t) <= 1e-10*t:
                            continue
                        side, opposite = edges(s, t, lebesgue)
                        # Include the midpoint when the two side strips meet.
                        active = min(v, 1-v) <= side if u > 0 else v <= opposite
                        assert active == (norm > t)
                        comparisons += 1
    print("off-boundary threshold checks:", comparisons)
    print("signed polynomial extrema: 1560 triples")


def edges(s, t, lebesgue):
    # See Section 6. For t >= 2 the interior negative peak F can
    # exceed (t-1)/2 only where the central negative peak D is larger.
    if t < 2:
        raise ValueError("tail thresholds must be at least two")
    # On positive ratios the tail is at both edges. On negative ratios
    # it is next to zero. Use stable roots of the threshold equations.
    d = (1+s)/(s*s)
    p = 2*d/(t-1) if lebesgue else d/t
    side = 0.5 if p >= 0.25 else 2*p/(1+sqrt(1-4*p))
    opposite = p/(1+s*p)
    if not lebesgue:
        opposite = max(opposite, 2*p/(1+sqrt(1+4*p)))
    return side, min(1., opposite)


def integral(t, cells, lebesgue):
    def strip(s):
        w, v = edges(s, t, lebesgue)

        def density(u):
            return (6*t*t*s**4 * abs(u*(1-u)) *
                    (1/(2+s**3) + 1/(2+abs(s*u)**3)))

        def simpson(a, b):
            h = (b-a)/8
            return h/3*sum(c*density(a+k*h) for k, c in
                           enumerate((1, 4, 2, 4, 2, 4, 2, 4, 1)))
        return simpson(-v, 0) + simpson(0, w) + simpson(1-w, 1)
    return fsum(strip((i+0.5)/cells) for i in range(cells))/cells


if __name__ == "__main__":
    radius_check()
    for size, threshold in [(4000, 10000), (16000, 1000000)]:
        M = integral(threshold, size, False)
        L = integral(threshold, size, True)
        print("cells=%d t=%d scaled M=%.5f Lambda=%.5f ratio=%.5f" %
              (size, threshold, M, L, L/M))
    assert abs(M-19.10842) < 0.02 and abs(L-76.43368) < 0.05
    assert abs(L/M-4) < 0.005 and abs(L/M-2) > 1
    print("rejected: tail ratio 2")
