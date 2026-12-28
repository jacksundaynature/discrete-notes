"""Compute class graphs by conjugation and direct centralizer tests."""
from itertools import combinations, permutations, product
from collections import Counter


def stats(rows):
    d = [len(row) for row in rows]
    m = sum(d)//2
    m1 = sum(x*x for x in d)
    m2 = sum(d[i]*d[j] for i, row in enumerate(rows) for j in row if i < j)
    return len(d), m, m1, m2, len(d)*m2-m*m1


def classes(elements, mul, inv):
    todo = set(elements)
    parts = []
    while todo:
        x = next(iter(todo))
        orbit = {mul(mul(g, x), inv(g)) for g in elements}
        if not orbit <= todo:
            raise ValueError("overlapping classes")
        parts.append((x, orbit))
        todo.difference_update(orbit)
    return parts


def graph(parts, mul, keep_center=False, fixed=False):
    selected = [(x, orbit) for x, orbit in parts if keep_center or len(orbit)>1]
    # Conjugate both witnesses together so the first one is x.
    return [{j for j, (y, orbit) in enumerate(selected)
             if i != j and any(mul(x,z) == mul(z,x) for z in ([y] if fixed else orbit))}
            for i, (x, _) in enumerate(selected)]


def verify(label, rows, expected):
    actual = stats(rows)
    if actual != expected:
        raise AssertionError((label, actual, expected))
    print(label, *actual)


def compose(x, y):
    return tuple(x[t] for t in y)


def inverse(x):
    return tuple(x.index(i) for i in range(len(x)))


def powers(group, label, expected):
    # Classes of tuples are products of the individual conjugation orbits.
    parts = classes(group, compose, inverse)
    def mul(x,y):
        return tuple(compose(i,j) for i,j in zip(x,y))
    for r, target in enumerate(expected, 1):
        blocks = [(tuple(c[0] for c in block), list(product(*(c[1] for c in block))))
                  for block in product(parts, repeat=r)]
        verify(label+"^"+str(r), graph(blocks, mul), target)


def check_abelian_factor(base):
    # Construct the group itself, independently of clique replacement.
    s = 2
    def mul(x, y):
        return compose(x[0], y[0]), (x[1] + y[1]) % s

    def inv(x):
        return inverse(x[0]), -x[1] % s

    parts = classes(list(product(permutations(range(4)), range(s))), mul, inv)
    rows = graph(parts, mul)
    verify("S4 x C2", rows, (8, 12, 88, 164, 256))
    n, m, S, _, D = stats(base)
    L = 2*m
    predicted = s**5*(2*D) + 2*s**4*(s-1)*(n*S-L**2)
    if predicted != 2*stats(rows)[-1]:
        raise AssertionError(("abelian factor", predicted, 2*stats(rows)[-1]))
    print("S4 x C2 twice the gap", predicted)


print("group n m M1 M2 D")
for n, target in enumerate([(2,0,0,0,0), (4,2,6,4,4), (6,5,22,24,34),
                            (10,17,146,309,608)], 3):
    parts = classes(list(permutations(range(n))), compose, inverse)
    verify("S"+str(n), graph(parts, compose), target)
    if n == 4:
        check_abelian_factor(graph(parts, compose))
        if stats(graph(parts, compose, keep_center=True)) == target:
            raise AssertionError("central vertex escaped detection")
        # Force a bad choice for two adjacent classes of S4.
        reps = {(1,0,2,3), (2,3,0,1)}
        bad = [(next(iter(orbit & reps), x), orbit) for x, orbit in parts]
        if stats(graph(bad, compose, fixed=True)) == target:
            raise AssertionError("fixed representatives escaped detection")
        print("S4 controls rejected: central vertex and fixed representatives")

powers(list(permutations(range(3))), "S3",
       [(2,0,0,0,0), (8,12,80,128,64), (26,132,3024,16896,40128),
        (80,1080,68000,1042880,9990400)])
dihedral = [tuple((a+b*i)%4 for i in range(4)) for a in range(4) for b in (1,-1)]
powers(dihedral, "D8", [(3,0,0,0,0), (21,78,1344,5640,13608),
                         (117,2403,235548,5627880,92440116)])


def binary(name, pairs, target):
    def cocycle(x, y):
        return sum(((x >> i) & (y >> j) & 1) << r for r, (i, j) in enumerate(pairs))
    def mul(g, h):
        x, s = g
        y, t = h
        return x^y, s^t^cocycle(x,y)
    def inv(g):
        x, s = g
        return x, s^cocycle(x,x)
    parts = classes(list(product(range(16),range(2**len(pairs)))), mul, inv)
    rows = graph(parts, mul)
    if sum(len(o)==1 for _,o in parts) != 2**len(pairs):
        raise AssertionError("wrong radical")
    print(name, "degree histogram", sorted(Counter(map(len,rows)).items()))
    verify(name, rows, target)


binary("three-degrees", [(0,3),(1,2),(1,3),(2,3)], (48,312,13104,135096,2396160))
binary("mixed-lines", [(0,2),(1,3),(2,3)], (30,133,3258,19413,149076))
star_triangle = [set(range(1,6))] + [{0} for _ in range(5)]
star_triangle += [{6,7,8}-{i} for i in range(6,9)]
verify("negative-control", star_triangle, (9,8,42,37,-3))
if stats(star_triangle)[-1] >= 0:
    raise AssertionError("failed to detect the reversed inequality")
