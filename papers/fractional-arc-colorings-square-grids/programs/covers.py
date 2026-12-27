"""Expand all colors and verify point incidences and integer directions."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, lcm
from pathlib import Path


def check_arc(points):
    if len(set(points)) != len(points):
        raise ValueError("repeated site")
    for i, (x, y) in enumerate(points):
        directions = set()
        for u, v in points[i+1:]:
            a, b = u-x, v-y
            g = gcd(a, b)
            if a < 0 or (a == 0 and b < 0):
                g = -g
            key = (a//g, b//g)
            if key in directions:
                raise ValueError("collinear triple")
            directions.add(key)


def cover(n, copies, target):
    counts = Counter()
    for weight, points in copies:
        check_arc(points)
        for x, y in points:
            if not (0 <= x < n and 0 <= y < n):
                raise ValueError("off board")
            counts[x, y] += weight
    if len(counts) != n*n or min(counts.values()) < target:
        raise ValueError("undercoverage")
    return sorted(Counter(counts.values()).items())


def reject(operation, reason):
    try:
        operation()
    except ValueError as error:
        if str(error) == reason:
            return
        raise
    raise RuntimeError("negative control accepted")


def small():
    blocks = {}
    for line in Path("certs/arcs.txt").read_text().splitlines():
        a, b, *rest = map(int, line.split())
        if not rest:
            n, scale = a, b
            blocks[n] = scale, []
        else:
            points = [divmod(j, n) for j in [b]+rest]
            if a <= 0:
                raise ValueError("bad multiplicity")
            for flip, sx, sy in product(range(2), repeat=3):
                image = []
                for x, y in points:
                    if flip:
                        x, y = y, x
                    image.append((n-1-x if sx else x, n-1-y if sy else y))
                blocks[n][1].append((a, image))
    expected = ['7/4', '2', '21/8', '3', '167/46', '4', '106/23', '5']
    for n, value in enumerate(expected, 3):
        scale, copies = blocks[n]
        target = 8*scale
        hist = cover(n, copies, target)
        cost = Fraction(sum(w for w, _ in copies), target)
        if hist != [(target, n*n)] or cost != Fraction(value):
            raise ValueError("wrong cost or coverage")
        reject(lambda: cover(n, copies[1:], target), "undercoverage")
        step = 2 if n >= 5 else 1
        triple = [(0, 0), (1, step), (2, 2*step)]
        reject(lambda: cover(n, copies+[(1, triple)], target), "collinear triple")
        print(f"n={n} representatives={len(copies)//8} fold={target} cost={cost}")
    print("Small controls rejected: dropped image and collinear color at each order")


def example(n, p, q, r, expected_cost):
    a, h = n-r, (n-q)//2
    fold = 3*lcm(p-1, q-1, r-1)
    w_ring = fold//(3*(p-1))
    w_center = fold//(3*(q-1))
    w_side = fold//(3*(r-1))
    board = list(product(range(n), repeat=2))
    ring, center, sides = [], [], []
    for u, v in product(range(p), repeat=2):
        halves = [[], []]
        for x, y in board:
            if p <= x < n-p and p <= y < n-p:
                continue
            if (x-u)*(y-v) % p == 2:
                sign = pow(x-u, (p-1)//2, p)
                halves[(x+y+(sign != 1)) % 2].append((x, y))
        ring.extend((w_ring, group) for group in halves)
    for u, v in product(range(q), repeat=2):
        points = []
        for x, y in board:
            inner = h <= x < h+q and h <= y < h+q
            corner = (x < a or x >= r) and (y < a or y >= r)
            if (inner or corner) and (x+y-u)*(x-y-v) % q == 1:
                points.append((x, y))
        center.append((w_center, points))
    for u, v in product(range(r), repeat=2):
        halves = [[], []]
        for x, y in board:
            if (x-u)*(y-v) % r == 1:
                for b in range(2):
                    if x % r >= a or y % r >= a or y//r == b:
                        halves[b].append((x, y))
        sides.extend((w_side, group) for group in halves)
    copies = ring + center + sides
    hist = cover(n, copies, fold)
    cost = Fraction(sum(w for w, _ in copies), fold)
    extra = q*q - max(n-2*p, 0)**2
    if cost != expected_cost or hist != [(fold, n*n-extra), (4*fold//3, extra)]:
        raise ValueError("wrong finite example")
    print(f"n={n} arcs={len(copies)} fold={fold} before trimming={hist} cost={cost}")
    reject(lambda: cover(n, ring+center, fold), "undercoverage")
    reject(lambda: check_arc([(0, 0), (p, p), (2*p, 2*p)]), "collinear triple")
    if n == 27:
        # Reproduce the old exclusion square on the same translated arcs.
        old_ring = [(w, [(x, y) for x, y in group
                         if not (p <= x < 3*p and p <= y < 3*p)])
                    for w, group in ring]
        old = old_ring + center + sides
        reject(lambda: cover(n, old, fold), "undercoverage")
        for point in [(22, 22), (23, 23)]:
            before = sum(w for w, group in old if point in group)
            after = sum(w for w, group in copies if point in group)
            if 3*before != 2*fold or after != fold:
                raise ValueError("boundary regression")
            print(f"{point} old={Fraction(before, fold)} corrected={Fraction(after, fold)}")


small()
example(27, 13, 17, 23, Fraction(49801, 1584))
example(52, 13, 29, 41, Fraction(29873, 630))
print("Large controls rejected at both orders: omitted side family and repeated-residue triple")
