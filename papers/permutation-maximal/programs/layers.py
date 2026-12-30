"""Direct lattice enumeration, a finite convolution and exact binomial checks."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import comb, isqrt


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def layers(d, low, high):
    counts = Counter({0: 1})
    for r in range(low, high + 1):
        counts[r] = counts[-r] = comb(d, r)
    return counts


def points(d, k, kind):
    for y in product((-1, 0, 1), repeat=d):
        s = sum(y)
        if kind == 'prism':
            inside = max(abs(d * a - s) for a in y) <= 3 * k and abs(s) <= k
        elif kind == 'range':
            inside = d * (max(y) - min(y)) <= 6 * k and abs(s) <= k
        elif kind == 'isotropic':
            inside = (d + 2) * (max(y) - min(y))**2 <= 4 * k**2 and abs(s) <= k
        elif kind == 'slab':
            inside = abs(s) <= k
        else:
            raise ValueError(kind)
        if inside:
            yield y


def direct():
    checks = Counter()
    for d in range(4, 13):
        for k in range(1, d // 3 + 1):
            if 3 * k < d:
                counts = Counter(map(sum, points(d, k, 'prism')))
                require(counts == layers(d, d - 3 * k, k), 'prism')
                checks['prism'] += 1
            if d <= 6 * k < 2 * d:
                counts = Counter(map(sum, points(d, k, 'range')))
                require(counts == layers(d, 1, k), 'range')
                checks['range'] += 1
            if d + 2 <= 4 * k**2 < 4 * (d + 2):
                counts = Counter(map(sum, points(d, k, 'isotropic')))
                require(counts == layers(d, 1, k), 'isotropic')
                checks['isotropic'] += 1
    print("Ternary grid comparisons d=4..12:", sorted(checks.items()))
    print("Prism counts at (8,2), (12,3):",
          *[len(list(points(d, k, 'prism'))) for d, k in [(8, 2), (12, 3)]])

    # Translate the entire support. No boundary points are discarded.
    kernel = list(points(4, 1, 'prism'))
    for n in (2, 15, 30):
        hits = Counter()
        for tail in product(range(-n, n + 1), repeat=3):
            x = (-sum(tail),) + tail
            for y in kernel:
                hits[tuple(a + b for a, b in zip(x, y))] += 1
        ratio2 = Fraction(sum(v*v for v in hits.values()), len(kernel)**2 * (2*n+1)**3)
        require(ratio2 >= 2 * Fraction(4, 9)**2 * Fraction(2*n-1, 2*n+1)**3, 'box')
        print("Prism d=4, N=%d, squared norm ratio %s" % (n, ratio2))


def weights():
    for d in range(12, 1201):
        b = [1]
        for j in range(1, d // 3 + 1):
            b.append(b[-1] * (d - j + 1) // j)
        prefix = [0]
        for v in b:
            prefix.append(prefix[-1] + v)
        for k in range(1, d // 3 + 1):
            require(1 + 2*(prefix[k+1] - 1) < 4*b[k], 'range weight')
        first = (d + 3) // 4
        last = (d - 1) // 3
        require(first <= last, 'nonempty')
        if d % 12 == 0:
            require(last - first + 1 == d // 12, 'length')
        ratios = [Fraction(b[k], 1 + 2*(prefix[k+1] - prefix[d-3*k]))
                  for k in range(first, last + 1)]
        require(min(ratios) > Fraction(1, 4), 'prism weight')
        if d in (12, 24, 48, 120, 600, 1200):
            print("Prism d=%d, scales=%d, minimum weight %.6f" %
                  (d, len(ratios), min(ratios)))
        if d >= 36:
            indices = [k for k in range(1, isqrt(d+2)+1)
                       if d+2 <= 4*k*k < 4*(d+2)]
            require(3*max(indices) <= d, 'isotropic cutoff')
            require(4*(len(indices)+1)**2 >= d+2, 'isotropic length')
    print("All binomial and scale checks passed for d=12..1200.")


def controls():
    slab = Counter(map(sum, points(8, 2, 'slab')))
    require(slab[0] > slab[2] and slab != layers(8, 1, 2), 'slab control')
    mixed = (1, -1, 0, 0, 0, 0, 0, 0)
    require(mixed in points(8, 2, 'slab') and mixed not in points(8, 2, 'range'),
            'independent sign change')
    require(4 * comb(8, 4) <= sum(layers(8, 1, 4).values()), 'central weight control')
    require(len(list(points(8, 2, 'prism'))) != 2*comb(8, 2), 'origin control')
    print("Rejected slab layer formula, sign invariance, quarter mass at d=8 k=4, omitted origin.")


def moments():
    for d in range(3, 31):
        # Store d times the columns of the orthogonal projection.
        columns = [[d * int(i == j) - 1 for i in range(d)] for j in range(d)]
        for a, b in ((0, 0), (0, 1)):
            # Twelve times the conditional second moment, scaled by d^2.
            total = 0
            for j in range(d):
                u = sum(c[a]*c[b] for i, c in enumerate(columns) if i != j)
                total += u + 3*columns[j][a]*columns[j][b]
            axial = Fraction(d+2, 12*d*d)
            result = Fraction(total, 12*d**3) + axial
            require(result == (d*axial if a == b else 0), 'isotropy')
            require(result + axial != (d*axial if a == b else 0), 'wrong height')
    print("Facet second moments passed for d=3..30 and rejected squared height doubled.")


direct()
weights()
controls()
moments()
