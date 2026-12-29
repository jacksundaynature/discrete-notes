"""Exact enclosure of equal gap heights and one-sided curvatures."""
from pathlib import Path

S = 10**65
D = 10**32
R = S//10**31


class Reject(Exception):
    pass


def require(condition, message):
    if not condition:
        raise Reject(message)


class I:
    """Closed interval with both ends in units of 1/S."""
    __slots__ = ('lo', 'hi')

    def __init__(self, lo, hi=None):
        self.lo = lo
        self.hi = lo if hi is None else hi
        require(self.lo <= self.hi, 'reversed interval')

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __add__(self, b):
        return I(self.lo + b.lo, self.hi + b.hi)

    def __sub__(self, b):
        return I(self.lo - b.hi, self.hi - b.lo)

    def __mul__(self, b):
        a, c = self.lo, self.hi
        d, e = b.lo, b.hi
        p = (a*d, a*e, c*d, c*e)
        return I(min(p)//S, -(-max(p)//S))

    def inv(self):
        require(self.lo * self.hi > 0, 'singular division')
        return I(S*S//self.hi, -(-S*S//self.lo))

    def norm(self):
        return max(abs(self.lo), abs(self.hi))


zero, one, two = I(0), I(S), I(2*S)


def unpack(v):
    n = len(v)
    m = n//2
    left = [-one] + v[:n-1-m]
    nodes = left + ([zero] if n % 2 == 0 else []) + [-a for a in reversed(left)]
    peaks = v[n-1-m:-1] + ([zero] if n % 2 else [])
    for i, y in enumerate(peaks):
        require(nodes[i].hi < y.lo and y.hi < nodes[i+1].lo, 'gap order')
    return nodes, peaks, v[-1]


def signs(n, i):
    return [one if min(abs(j-i), abs(j-i-1)) % 2 == 0 else -one
            for j in range(n+1)]


def weights(x):
    w = []
    for j, a in enumerate(x):
        product = one
        for k, b in enumerate(x):
            if j != k:
                product = product * (a-b)
        w.append(product.inv())
    return w


def jet(x, w, s, t):
    # Interpolate in the truncated polynomial ring modulo h^3 at t+h.
    f = g = h = zero
    for j, a in enumerate(x):
        u, v, z = s[j]*w[j], zero, zero
        for k, b in enumerate(x):
            if k != j:
                d = t-b
                u, v, z = u*d, v*d+u, z*d+v
        f, g, h = f+u, g+v, h+z
    return f, g, two*h


def system(v, derivative):
    n = len(v)
    q = (n-1)//2
    x, peaks, level = unpack(v)
    w = weights(x)
    rows = []
    # All cardinal values and derivatives at each peak.
    for i, t in enumerate(peaks):
        s = signs(n, i)
        reciprocals = [(t-a).inv() for a in x]
        omega, sigma, pairs = one, zero, zero
        for a, r in zip(x, reciprocals):
            omega = omega * (t-a)
            pairs = pairs + r*sigma
            sigma = sigma + r
        basis = [omega*r*b for r, b in zip(reciprocals, w)]
        slopes = [l*(sigma-r) for l, r in zip(basis, reciprocals)]
        f = sum((a*b for a, b in zip(s, basis)), zero)
        g = sum((a*b for a, b in zip(s, slopes)), zero)
        top = []
        bottom = []
        if derivative:
            def node_slope(j):
                total = zero
                for k in range(n+1):
                    if s[k].lo != s[j].lo:
                        total = total + w[k]*(s[k]-s[j])*(x[j]-x[k]).inv()
                return total*w[j].inv()

            for j in range(1, q+1):
                a, b = node_slope(j), node_slope(n-j)
                top.append(b*basis[n-j]-a*basis[j])
                bottom.append(b*slopes[n-j]-a*slopes[j])
            h = two*sum((a*l*(pairs-r*(sigma-r))
                         for a, l, r in zip(s, basis, reciprocals)), zero)
            top.extend(g if i == k else zero for k in range(n//2))
            bottom.extend(h if i == k else zero for k in range(n//2))
            top.append(-one)
            bottom.append(zero)
        rows.append(top if derivative else level-f)
        if i < n//2:
            rows.append(bottom if derivative else -g)
    return rows


def solve(matrix, rhs):
    # Every point matrix in the interval array admits these operations.
    n = len(rhs)
    a = [row+[b] for row, b in zip(matrix, rhs)]
    for k in range(n):
        p = max(range(k, n), key=lambda i: abs(a[i][k].lo+a[i][k].hi))
        a[p], a[k] = a[k], a[p]
        inv = a[k][k].inv()
        for j in range(k+1, n+1):
            a[k][j] = a[k][j]*inv
        for i in range(n):
            if i != k:
                factor = a[i][k]
                for j in range(k+1, n+1):
                    a[i][j] = a[i][j]-factor*a[k][j]
    return [row[-1] for row in a]


def certify(n, data, radius=R):
    require(2 <= n <= 38 and len(data) == n, 'dimension')
    c = [I(a*(S//D)) for a in data]
    box = [a+I(-radius, radius) for a in c]
    step = solve(system(box, True), system(c, False))
    bound = max(a.norm() for a in step)
    require(bound < radius, 'inclusion')
    return box, bound


def curvature(box, transition=38, width=S//10**7):
    n = len(box)
    x, _, level = unpack(box)
    w = weights(x)
    upper = []
    for i in range((n+1)//2):
        s = signs(n, i)
        for j in (i, i+1):
            if n == transition and i == 0 and j == 1:
                require(x[1].lo-width > x[0].hi, 'strip outside gap')
                edge = jet(x, w, s, x[1])[2]
                require(477060*S < edge.lo*10000 and edge.hi*10000 < 477061*S,
                        'positive endpoint')
                value = jet(x, w, s, x[1]+I(-width, 0))[2]
                require(value.lo > 38*S, 'strip curvature')
            else:
                value = jet(x, w, s, x[j])[2]
                require(value.hi <= -2*S, 'endpoint curvature')
                upper.append(value.hi)
    if n == 37:
        edge = jet(x, w, signs(n, 0), x[1])[2]
        require(-294265*S < edge.lo*1000 and edge.hi*1000 < -294263*S,
                'transition bound')
    if n == 38:
        require(-993538760*S < x[1].lo*10**9 <= x[1].hi*10**9 < -993538759*S,
                'node bound')
        require(2854009262*S < level.lo*10**9 <= level.hi*10**9 < 2854009263*S,
                'height bound')
        a = I(-99353960279592364874*(S//10**20))
        b = I(-99353960279592364873*(S//10**20))
        require(x[0].hi < a.lo < b.hi < x[1].lo, 'bracket order')
        require(jet(x, w, signs(n, 0), a)[2].hi < 0, 'left sign')
        require(jet(x, w, signs(n, 0), b)[2].lo > 0, 'right sign')
    return max(upper)


def inputs():
    lines = Path(__file__).with_name('centres.txt').read_text().splitlines()
    require(len(lines) == 37, 'degree count')
    for degree, line in enumerate(lines, 2):
        n, *data = map(int, line.split())
        require(degree == n, 'degree order')
        yield n, data


if __name__ == '__main__':
    print('degree  step_bound_in_1e-32_units  negative_upper_in_1e-3_units')
    for n, data in inputs():
        box, bound = certify(n, data)
        require(bound < S//D, 'step bound')
        upper = curvature(box)
        print(n, -(-bound*D//S), -(-upper*1000//S))
    print('38: strip > 38, inflection bracket, node and height verified')
