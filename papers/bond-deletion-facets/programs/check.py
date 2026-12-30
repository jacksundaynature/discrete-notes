"""Exact small checks. Rows evaluate to nonnegative slack, constant last."""
from itertools import combinations, product
from math import gcd, lcm
from functools import lru_cache


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def primitive(a):
    g = gcd(*a) or 1
    return tuple(x//g for x in a)


def combine(a, b, p, q):
    return primitive([p*x + q*y for x, y in zip(a, b)])


def cuts(n, edges, zero=False):
    points = set()
    for part in range(2, 1 << n, 2):
        reached = {0, (part & -part).bit_length()-1}
        cut = []
        inside = []
        for i, j in edges:
            flag = ((part >> i) ^ (part >> j)) & 1
            cut.append(flag)
            if not flag:
                inside.append({i, j})
        while True:
            old = len(reached)
            for edge in inside:
                if edge & reached:
                    reached.update(edge)
            if len(reached) == old:
                break
        if len(reached) == n:
            points.add(tuple(cut)+(1,))
    if zero:
        points.add((0,)*len(edges)+(1,))
    return sorted(points)


def fan(k):
    edges = []
    for i in range(k):
        a, b = 2*i+2, 2*i+3
        edges.extend([(0,a), (1,a), (0,b), (1,b), (a,b)])
    return 2*k+2, edges


def reduce_rows(points, limit=None):
    # Row elimination on the evaluation matrix, tracking basis point indices.
    rows = list(points)
    order = list(range(len(rows)))
    pivots = []
    d = len(rows[0])
    for j in (range(limit) if limit else [d-1, *range(d-1)]):
        i = len(pivots)
        k = next((k for k in range(i, len(rows)) if rows[k][j]), None)
        if k is None:
            continue
        rows[i], rows[k] = rows[k], rows[i]
        order[i], order[k] = order[k], order[i]
        if rows[i][j] < 0:
            rows[i] = tuple(-x for x in rows[i])
        for h, row in enumerate(rows):
            if h != i and row[j]:
                rows[h] = combine(row, rows[i], rows[i][j], -row[j])
        pivots.append(j)
    return pivots, rows[:len(pivots)], order


def hull(points):
    # Start from a relative simplex and add one point at a time.
    pivots, rows, order = reduce_rows(points)
    r = len(pivots)
    d = len(points[0])
    equations = []
    for j in set(range(d)) - set(pivots):
        eq = [0]*d
        eq[j] = 1
        for p, row in zip(pivots, rows):
            eq = [x*row[p] for x in eq]
            eq[p] = -row[j]*eq[j]//row[p]
        equations.append(primitive(eq))
    if r == 1:
        return {}, equations
    # Invert the simplex on pivot coordinates by integer elimination.
    unit = [tuple(int(i == j) for j in range(r)) for i in range(r)]
    matrix = [tuple(points[h][p] for p in pivots)+unit[i]
              for i, h in enumerate(order[:r])]
    _, reduced, _ = reduce_rows(matrix, r)
    scale = lcm(*(row[j] for j, row in enumerate(reduced)))
    faces = {}
    mask = sum(1 << h for h in order[:r])
    for i, h in enumerate(order[:r]):
        normal = [0]*d
        for j, p in enumerate(pivots):
            normal[p] = reduced[j][r+i] * scale // reduced[j][j]
        faces[mask ^ (1 << h)] = primitive(normal)
        assert all((dot(normal, points[t]) > 0) == (h == t) for t in order[:r])
    for h in order[r:]:
        slack = {m: dot(a, points[h]) for m, a in faces.items()}
        keep = {m | ((1 << h) if s == 0 else 0): faces[m]
                for m, s in slack.items() if s >= 0}
        for m in [m for m in faces if slack[m] < 0]:
            for n in [n for n in faces if slack[n] > 0]:
                common = m & n
                if bin(common).count("1") < r-2:
                    continue
                if any(t != m and t != n and common & t == common for t in faces):
                    continue
                keep[common | (1 << h)] = combine(faces[m], faces[n], slack[n], -slack[m])
        faces = keep
    return faces, equations


def joined(g, h):
    n, edges = g
    m, other = h
    def shift(i):
        return i if i < 2 else i+n-2
    return n+m-2, edges + tuple((shift(i), shift(j)) for i,j in other)


def paths(graph):
    n, edges = graph
    def walk(u, seen, used):
        if u == 1:
            yield used
            return
        for j, edge in enumerate(edges):
            if u in edge:
                v = sum(edge)-u
                if v not in seen:
                    yield from walk(v, seen | {v}, used+[j])
    return list(walk(0, {0}, []))


@lru_cache(None)
def local(graph, zero, correct):
    n, edges = graph
    points = cuts(n, edges+((0,1),), zero)
    if correct:
        routes = paths(graph)
        points = [p for p in points if p[-2] or
                  any(all(p[j] == 0 for j in route) for route in routes)]
    faces, eqs = hull(points)
    rows = list(faces.values()) + eqs + [tuple(-x for x in a) for a in eqs]
    rows.append((0,)*(len(edges)+1)+(1,))
    assert all(dot(a,p) >= 0 for a in rows for p in points)
    return points, rows


def det(x, y):
    return x[0]*y[1]-x[1]*y[0]


def circuits(columns, limit):
    for i, a in enumerate(columns):
        if a == (0,0):
            yield [(i,1)]
    for i,j in combinations(range(len(columns)), 2):
        a,b = columns[i],columns[j]
        if det(a,b) == 0 and dot(a,b) < 0:
            h = int(a[0] == 0)
            yield [(i,abs(b[h])), (j,abs(a[h]))]
    if limit == 3:
        for i,j,k in combinations(range(len(columns)), 3):
            a,b,c = columns[i],columns[j],columns[k]
            weights = (det(b,c), det(c,a), det(a,b))
            if min(weights) > 0 or max(weights) < 0:
                yield list(zip((i,j,k), map(abs, weights)))


def matching_columns(left_rows, right_rows):
    # Slack coordinates end in (-c, b). The equations use -t and +c.
    return ([(row[-1], -row[-2]-row[-1]) for row in left_rows]
            + [(-row[-1], -row[-2]) for row in right_rows])


def match(g, h, zero, limit=3, repair=True):
    left, a = local(g, zero, repair and not paths(h))
    right, b = local(h, zero, repair and not paths(g))
    m, n = len(g[1]), len(h[1])
    vertices = {p[:-2]+(0,)*n+(1,) for p in left if not p[-2]}
    vertices.update((0,)*m+p[:-2]+(1,) for p in right if not p[-2])
    vertices.update(p[:-2]+q[:-2]+(1,) for p in left if p[-2]
                    for q in right if q[-2])
    points = sorted(vertices)
    columns = matching_columns(a, b)
    rows = [row[:-2]+(0,)*n+(row[-1],) for row in a]
    rows += [(0,)*m+row[:-2]+(0,) for row in b]
    rank = len(reduce_rows(points)[0])
    masks = set()
    equations = set()
    for ray in circuits(columns, limit):
        row = primitive([sum(w*rows[j][i] for j,w in ray) for i in range(m+n+1)])
        values = [dot(row,p) for p in points]
        assert min(values) >= 0
        tight = [i for i,x in enumerate(values) if x == 0]
        if len(tight) == len(points):
            equations.add(row)
        elif len(tight) >= rank-1 and rank > 1:
            if len(reduce_rows([points[i] for i in tight])[0]) == rank-1:
                masks.add(sum(1 << i for i in tight))
    assert len(reduce_rows(list(equations)+[(0,)*(m+n+1)])[0]) == m+n+1-rank
    return points, masks


def graphs():
    for n in range(2,5):
        possible = list(combinations(range(n),2))[1:]
        for bits in product((0,1), repeat=len(possible)):
            edges = tuple(e for e, bit in zip(possible, bits) if bit)
            reached = {0,1}
            for _ in range(n):
                for i,j in edges:
                    if i in reached or j in reached:
                        reached.update((i,j))
            if len(reached) == n:
                yield n, edges


def pairs():
    roots = list(graphs())
    for zero in (0,1):
        counts = [0,0,0]
        for i,g in enumerate(roots):
            for h in roots[i:]:
                bridges = int(not paths(g))+int(not paths(h))
                if bridges == 2:
                    continue
                vertices = cuts(*joined(g,h), zero)
                faces, eqs = hull(vertices)
                points, masks = match(g,h,zero)
                assert points == vertices and masks == set(faces), (g,h,zero)
                same = match(g,h,zero,repair=False)[0] == vertices
                if bridges:
                    n, edges = g if paths(g) else h
                    # With at most two internal vertices, components are explicit.
                    groups = [{2,3}] if (2,3) in edges else [{j} for j in range(2,n)]
                    links = sum(all(any((u,j) in edges for j in group) for u in (0,1))
                                for group in groups)
                    assert same == (links >= 2)
                counts[bridges] += 1
                counts[2] += int(not same)
        print("zero", zero, "roots", len(roots), "no bridge", counts[0],
              "one bridge", counts[1], "corrections needed", counts[2])


def controls():
    triangle = (3, ((0,2),(1,2)))
    single = (2, ())
    clique = (4, tuple(fan(1)[1]))
    for zero in (0,1):
        cycle = cuts(*joined(triangle,triangle),zero)
        assert (1,1,0,0,1) in cycle
        # Test both rejection and acceptance against the matching equations.
        triangle_points = cuts(3, triangle[1]+((0,1),), zero)
        difference = (-1,1,1,0)
        perimeter = (-1,-1,-1,2)
        for row in (difference, perimeter):
            assert all(dot(row, point) >= 0 for point in triangle_points)
        assert matching_columns([difference], [difference]) == [(0,-1), (0,-1)]
        assert matching_columns([perimeter], [perimeter]) == [(2,-1), (-2,1)]
        assert all(sum(point[:-1]) <= 2 for point in cycle)
        wrong_values = sorted(x-y+s-t for x,y,s,t,_ in cycle if x != y)
        assert wrong_values == [-2,0,0,2]
        assert (1,0,1,0,1) in cycle
        print("triangles zero", zero, "wrong-sign separating values", wrong_values)
        assert all(
            p[:-2] != (1,1) for p in local(triangle,zero,True)[0])
        assert (1,1,1) in match(triangle,single,zero,repair=False)[0]
        assert (1,1,1) not in cuts(*joined(triangle,single),zero)
        vertices, short = match(clique,clique,zero,limit=2)
        faces, _ = hull(vertices)
        witness = (0,-1,0,-1,-1,1,1,-1,-1,0,2)
        assert witness in faces.values()
        assert len(short) == (20,32)[zero]
        assert all(faces[m] != witness for m in short)
        print("controls zero", zero, "lost cycle bond, spurious path cut,",
              "two-row facets", len(short), "witness missing")


def verify():
    for k, expected in [(2, (36, 40)), (3, (270, 162))]:
        graph = fan(k)
        for zero, count in enumerate(expected):
            vertices = cuts(*graph, zero)
            faces, equations = hull(vertices)
            assert len(faces) == count, len(faces)
            assert not equations
            signs = tuple(sum((a[-1] > 0)-(a[-1] < 0) == s for a in faces.values())
                          for s in (-1,0,1))
            expected_signs = (12,12,12) if k == 2 else (108,66,96)
            if zero:
                expected_signs = (0,28,12) if k == 2 else (0,66,96)
            assert signs == expected_signs
            for mask, a in faces.items():
                values = [dot(a,p) for p in vertices]
                assert min(values) == 0
                assert mask == sum(1 << i for i,v in enumerate(values) if v == 0)
                assert len(reduce_rows([p for p,v in zip(vertices,values) if not v])[0]) == 5*k
            print("copies", k, "zero", zero, "vertices", len(vertices),
                  "facets", len(faces), "by sign", signs)
    pairs()
    controls()


if __name__ == "__main__":
    verify()
