"""Floating-point checks from the offspring law. Standard library only."""
from itertools import product
from math import cos, exp, fsum, pi


def quadrature(n):
    for i in range(n):
        x = cos(pi*(i+0.75)/(n+0.5))
        for _ in range(12):
            p, q = 1.0, x
            for k in range(2, n+1):
                p, q = q, ((2*k-1)*x*q-(k-1)*p)/k
            slope = n*(p-x*q)/(1-x*x)
            if abs(q/slope) < 2e-16:
                break
            x -= q/slope
        yield (1+x)/2, 1/((1-x*x)*slope*slope)


def basis(t):
    return t*t*(1-t)**2, 2*t-6*t*t+4*t**3, 2-12*t+12*t*t


def sample(kind, scale, bad_sign=False):
    points = []
    for (a, wa), (b, wb), (c, wc) in product(quadrature(14), repeat=3):
        u, v, w = map(basis, (a, b, c))
        delta = u[0]*v[2]*w[0] + (1 if bad_sign else -1)*u[1]*v[0]*w[1]
        if kind == "positive":
            row = (2-a, 2+a-b, 2+b-c, 2+c, 2)
            tilt = 1
        else:
            shift = int(kind == "shifted")
            row = (a+shift, b+shift, c+shift)
            tilt = exp(scale*(a+b+c))
        points.append((wa*wb*wc, delta*tilt, tuple(scale*t for t in row)))
    return points


def means(points, values):
    return tuple(fsum(w*(1+e*h)*v for (w, h, _), v in zip(points, values))
                 for e in (0, 1))


def sink_process(points, rates, parameters):
    # Update both laws separately, from the last generation back to the root.
    avg = (1., 1.)
    blocks = (1.,)*len(rates)
    for s in reversed(parameters):
        child = blocks
        values = [exp(fsum(m*(s*t-1) for m, t in zip(row, child)))
                  for _, _, row in points]
        cubes = means(points, values)
        blocks = tuple(exp(d*(s*blocks[0]-1)) for d in rates)
        avg = tuple((sum(blocks)+q)/4 for q in cubes)
    return avg


def reset_process(points, rates, parameters, e):
    avg = 1.
    blocks = (1.,)*len(rates)
    for s in reversed(parameters):
        tail = blocks + (avg,)
        cube = fsum(w*(1+e*h)*exp(fsum(m*(s*t-1) for m, t in zip(row, tail)))
                    for w, h, row in points)
        blocks = tuple(exp(d*(s*avg-1)) for d in rates)
        avg = (cube+sum(blocks))/5
    return avg


def check(kind, lam, scale, offset):
    points = sample(kind, scale)
    reset = kind == "positive"
    rates = tuple(lam*(j+offset) for j in range(4 if reset else 3))
    assert abs(means(points, [1.]*len(points))[1]-1) < 3e-14
    errors = []
    args = (0.2, 0.9, 0.7, 0.3, 0.6, 0.4)
    for depth in range(1, 7):
        for params in [args[:depth], args[::-1][:depth], (0.8,)*depth]:
            if reset:
                pair = [reset_process(points, rates, params, e) for e in (0, 1)]
            else:
                pair = sink_process(points, rates, params)
            errors.append(abs(pair[0]-pair[1]))
    assert max(errors) < 3e-14
    # Two children, both with one child, truncated at depth two.
    probs = [d*exp(-d) for d in rates]
    if reset:
        probs.append(2*lam*exp(-2*lam))
    gap = fsum(w*h*exp(-sum(row))*sum(m*p for m, p in zip(row, probs))**2/2
               for w, h, row in points)/(len(rates)+1)
    if reset:
        expected = lam**4*exp(-6*lam)*(1-exp(-lam))**2/(125*30**3)
    else:
        expected = scale**2*exp(-3*scale*offset)*lam**2*exp(-2*(1+offset)*lam)/(4*30**3)
    assert gap > 0 and abs(gap/expected-1) < 1e-8
    if not reset:
        # All grandchildren must be leaves for the exact finite tree.
        full = fsum(w*h*exp(-sum(row))*
                    sum(m*p*exp(-rates[0]) for m, p in zip(row, probs))**2/2
                    for w, h, row in points)/4
        assert abs(full/(expected*exp(-2*rates[0]))-1) < 1e-8
        print(kind, "exact tree gap %.9e" % full)
    print(kind, "lambda", lam, "18 PGF pairs agree, fork gap %.9e" % gap)


check("terminal", 1/8, 1/4, 0)
check("shifted", 1/12, 1/8, 1)
check("shifted", 2, 1/8, 1)
check("positive", 1/4, 1/20, 1)
check("positive", 2, 2/5, 1)
for sign, rates in [(False, (1, 2, 3, 5)), (True, (1, 2, 3, 4))]:
    points = sample("positive", 0.2, sign)
    x, y = [reset_process(points, rates, (0.8, 0.4), e) for e in (0, 1)]
    assert abs(x-y) > 1e-12
    print("rejected", "wrong sign" if sign else "wrong degree", "gap %.6e" % (y-x))
