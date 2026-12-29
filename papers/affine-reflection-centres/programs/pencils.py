"""Enumerate cells by clipping each pair of sides against the pencil."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter


def sub(x, y):
    return x[0] - y[0], x[1] - y[1]


def shift(x, t, e):
    return x[0] + t*e[0], x[1] + t*e[1]


def det(x, y):
    return x[0]*y[1] - x[1]*y[0]


def line(x, y):
    a, b = sub(y, x)
    return -b, a, det(x, y)


def triple(l, m, h):
    return sum(l[i]*(m[i-2]*h[i-1] - h[i-2]*m[i-1]) for i in range(3))


def intersect(x, e, y, f):
    return F(det(sub(y, x), f), det(e, f))


def cells(poly, p):
    size = len(poly)
    n = size // 2
    E = [sub(poly[(i+1) % size], x) for i, x in enumerate(poly)]
    assert all(det(E[i], sub(p, x)) > 0 for i, x in enumerate(poly))
    assert all(det(sub(x, p), sub(y, p)) for x, y in combinations(poly, 2))
    ratios = [-F(e[0] or e[1], f[0] or f[1]) for e, f in zip(E[n:]+E[:n], E)]
    assert all(det(E[i], E[i+n]) == 0 and ratios[i] > 0 for i in range(n))
    events = Counter()
    kinds = Counter()
    groups = Counter()
    triples = set()

    def key(x, y):
        coeff = line(x, y)
        pivot = next(c for c in coeff if c)
        return tuple(F(c, pivot) for c in coeff)
    for i, j in combinations(range(size), 2):
        # Boundaries on i occur at its vertices or at rays through j's vertices.
        x, y, e, f = poly[i], poly[j], E[i], E[j]
        I, J = (i+n) % size, (j+n) % size
        cuts = [F(0), F(1)]
        for q in [y, shift(y, 1, f)]:
            ray = sub(q, p)
            if det(e, ray):
                h = intersect(x, e, p, ray)
                if 0 < h < 1:
                    cuts.append(h)
        cuts.sort()
        for lo, hi in zip(cuts, cuts[1:]):
            lines = []
            for k in (1, 2, 3):
                h = lo + (hi-lo)*F(k, 4)
                ray = sub(shift(x, h, e), p)
                if not det(f, ray):
                    break
                t = intersect(y, f, p, ray)
                if not 0 < t < 1:
                    break
                lines.append(line(shift(poly[I], h, E[I]), shift(poly[J], t, E[J])))
            if len(lines) != 3:
                continue
            for h in (lo, hi):
                if h in (0, 1):
                    events[i, (i+int(h)) % size] += 1
                else:
                    t = intersect(y, f, p, sub(shift(x, h, e), p))
                    assert t in (0, 1)
                    events[j, (j+int(t)) % size] += 1
            concurrent = triple(*lines) == 0
            if j == I:
                assert concurrent
                kinds['parallel'] += 1
                continue
            # Preimages of the output intersection in input edge fractions.
            a = intersect(poly[I], E[I], poly[J], E[J])
            b = intersect(poly[J], E[J], poly[I], E[I])
            U, V = shift(x, a, e), shift(y, b, f)
            assert concurrent == (det(sub(U, p), sub(V, p)) == 0)
            S = shift(x, intersect(x, e, y, f), e)
            if U == V:
                kinds['compatible'] += 1
            elif U == S or V == S:
                base = i if U == S else j
                groups[base] += 1
                moving = sum(h in (0, 1) for h in (lo, hi))
                if base == j:
                    moving = 2-moving
                kinds['single'+str(moving)] += 1
            else:
                branch = frozenset([key(x, shift(x,1,e)), key(y, shift(y,1,f)), key(U,V)])
                assert len(branch) == 3 and branch not in triples
                triples.add(branch)
                kinds['triple'] += 1
    assert events == Counter((i, v) for i in range(size) for v in (i, (i+1) % size))
    assert sum(kinds.values()) == size
    assert bool(kinds['triple'] + sum(groups.values())) == (max(ratios) > 1)
    return kinds, max(groups.values(), default=0)


def octagon(a, b, c, d, B, D):
    A, C = a+b-B-d+D, c+b-B+d-D
    if min(A, C) <= 0:
        raise ValueError("missing genuine edge")
    edges = [(a,0),(b,b),(0,c),(-d,d),(-A,0),(-B,-B),(0,-C),(D,-D)]
    vertices = []
    x = (0,0)
    for e in edges:
        vertices.append(x)
        x = shift(x, 1, e)
    assert x == (0,0)
    return vertices


try:
    octagon(2,1,3,1,2,3)
except ValueError:
    print("Rejected zero-length edge")
else:
    raise AssertionError("accepted invalid polygon")

for data in [(3,2,3,2,2,2), (3,2,3,2,1,2), (2,2,1,3,1,1),
             (4,2,3,2,1,1), (2,1,4,1,2,3), (3,1,3,2,2,2)]:
    polygon = octagon(*data)
    total = Counter()
    largest = count = 0
    for x, y in product(range(-2, 7), range(7)):
        p = F(13*x+2, 13), F(13*y+5, 13)
        if any(det(sub(b,a), sub(p,a)) <= 0 for a,b in zip(polygon,polygon[1:]+polygon[:1])):
            continue
        if any(det(sub(a,p),sub(b,p)) == 0 for a,b in combinations(polygon,2)):
            continue
        kinds, group = cells(polygon, p)
        total.update(kinds)
        largest = max(largest, group)
        count += 1
    print(data, count, 'pencils, largest singleton group', largest, sorted(total.items()))
    assert count > 0
    if data[1] == data[4] and data[3] == data[5]:
        assert sum(total[k] for k in ("parallel", "compatible")) == 8*count
        print("Universal curved-cell assertion fails on the symmetric control")
