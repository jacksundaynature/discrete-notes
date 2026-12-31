"""Unordered pairs in triangular coordinates, plus exact tests on corner sums."""
from collections import Counter
from itertools import combinations, product
from math import comb


def counts(points):
    result = Counter()
    for (x, y), (u, v) in combinations(points, 2):
        a, b = x-u, y-v
        result[a*a+a*b+b*b] += 1
    if 0 in result or sum(result.values()) != comb(len(points), 2):
        raise ValueError("invalid point set or pair count")
    return result


def hexagon(r):
    return {(x, y) for x in range(-r, r+1) for y in range(-r, r+1)
            if abs(x+y) <= r}


def show(name, points):
    c = counts(points)
    print(name, len(points), sorted(c.items()))


def check_small():
    p = {(x, y) for x, y in product(range(4), repeat=2) if 1 <= x+y <= 4}
    j = hexagon(2) - {(2,0),(2,-2),(0,-2),(-2,0),(-2,2),(0,2)}
    show('H1', hexagon(1))
    show('P1', p - {(3,1),(1,3),(3,0)})
    show('P2', p - {(3,1),(1,0),(0,3)})
    show('P', p)
    show('J', j)
    show('E1', j | {(-2,0),(-2,2),(0,-2)})
    show('E2', j | {(-2,0),(0,2),(2,-2)})
    show('H2', hexagon(2))
    w = {(x, y) for x, y in product(range(6), repeat=2) if 2 <= x+y <= 7}
    show('W', w - {(0,2),(0,5),(2,0),(5,0),(5,2),(2,5)})
    for removed, bad in [([(2,0)], 2), ([(2,0),(0,2)], 1)]:
        c = counts(hexagon(2) - set(removed))
        assert len(c) == 8 and c[16] == bad and min(c.values()) < 3
        print('rejected minimum three', len(removed), c[16])


def triangle(n):
    return {(i, s-i) for s in range(n) for i in range(s+1)}


def corners(r, cuts):
    points = hexagon(r)
    for j, holes in enumerate(cuts):
        for i, k in holes:
            x, y = r-i, k-r
            for _ in range(j):
                x, y = -y, x+y
            points.remove((x,y))
    return points


def tests():
    for r in (4, 7, 13, 18, 25, 31):
        all_d = counts(hexagon(r))
        for t in range(1, 10):
            k = (t+1)**2//4
            if 3*k >= r:
                break
            c = counts(corners(r, [triangle(t//2), triangle((t+1)//2)]*3))
            assert len(all_d)-len(c) == k and min(c.values()) >= 3
            print('cut', r, t, len(all_d), k, min(c.values()))
        if r >= 13:
            cuts = [triangle(1), triangle(1), triangle(1), triangle(2), triangle(2), triangle(2)]
            cuts[0] = {(0,0),(1,0)}
            cuts[3] = {(0,0),(0,1)}
            c = counts(corners(r, cuts))
            assert len(all_d)-len(c) == 3 and c[(2*r-1)**2] == 1
            print('restricted optimum', r, sorted(all_d.keys()-c.keys()), min(c.values()))


def sumsets():
    # Outside this square each sum is present via two points outside the 3 by 3 box.
    region = list(product(range(3), repeat=2))
    full = set(product(range(6), repeat=2))
    sets = [full - {p for j,p in enumerate(region) if mask >> j & 1}
            for mask in range(512)]
    masks = []
    for points in sets:
        masks.append(sum(1 << (x+12*y) for x,y in points))
    total = tight = 0
    for i, u in enumerate(sets):
        for j, v in enumerate(masks):
            sums = 0
            for x,y in u:
                sums |= v << (x+12*y)
            missing = sum(1 for x,y in full if x <= y and
                          not (sums >> (x+12*y) & 1 or sums >> (y+12*x) & 1))
            holes = 72-len(u)-len(sets[j])
            assert missing <= holes
            tight += missing == holes
            total += 1
    print('ordered inputs', total, 'tight', tight)
    # Deleting only the origin from both leaves three ordered gaps.
    assert len(full - {(x+a,y+b) for x,y in sets[1] for a,b in sets[1]}) == 3
    print('rejected ordered gap bound', 3, '>', 2)


if __name__ == '__main__':
    check_small()
    tests()
    sumsets()
