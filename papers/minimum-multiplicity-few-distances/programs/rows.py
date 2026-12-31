"""Count by row intersections and test the deletion theorem on full small instances."""
from itertools import combinations
from collections import Counter


def hist(points):
    rows = {}
    # Plane coordinates in units of 1/2 and sqrt(3)/2.
    for x, y in points:
        rows[y] = rows.get(y, 0) | (1 << (2*x+y+200))
    c = Counter()
    for y, first in rows.items():
        for z, second in rows.items():
            if z < y:
                continue
            for u in range(1 if z == y else -160, 161):
                translated = first << u if u >= 0 else first >> -u
                number = bin(translated & second).count("1")
                if number:
                    q = u*u+3*(z-y)**2
                    assert q % 4 == 0
                    c[q//4] += number
    assert 2*sum(c.values()) == len(points)*(len(points)-1)
    return c


def ball(r):
    return {(x,y) for x in range(-r,r+1)
            for y in range(max(-r,-r-x), min(r,r-x)+1)}


def slice_set(a,b,c,s):
    return {(x,y) for x in range(a+1) for y in range(b+1) if 0 <= s-x-y <= c}


def small():
    j = {(x,y) for x,y in ball(2) if (2*x+y)**2+3*y*y <= 12}
    p = slice_set(3,3,3,4)
    w = slice_set(5,5,5,7)
    examples = [ball(1), p-{(1,3),(3,0),(3,1)}, p-{(0,3),(1,0),(3,1)}, p, j,
                j | {(0,-2),(-2,2),(-2,0)}, j | {(2,-2),(0,2),(-2,0)}, ball(2),
                {q for q in w if max(*q, 7-sum(q)) < 5 or min(*q, 7-sum(q)) > 0}]
    for name, points in zip('H1 P1 P2 P J E1 E2 H2 W'.split(), examples):
        print(name, len(points), sorted(hist(points).items()))
    for holes in [{(0,2)}, {(0,2),(2,0)}]:
        c = hist(ball(2)-holes)
        assert len(c) == 8 and min(c.values()) == 3-len(holes)
    total = 0
    for a in range(1,17):
        for b in range(1,a+1):
            for c in range(max(1,a//2),b+1):
                for s in range(a+1,(a+b+c)//2+1):
                    base = slice_set(a,b,c,s)
                    bigger = base | {(a-b,b+1)} if a>b else slice_set(a,a,a,3*a//2)
                    assert hist(base).keys() == hist(bigger).keys()
                    assert len(bigger) > len(base) or base == bigger
                    total += 1
    print('slices', total)


def cuts():
    for r in (4,7,13,18,25,31):
        base = ball(r)
        whole = hist(base)
        for t in range(1,10):
            k = (t+1)**2//4
            if 3*k >= r:
                break
            keep = {(x,y) for x,y in base
                    if min(x-y,x+2*y,-2*x-y) >= -2*r+t//2
                    and max(x-y,x+2*y,-2*x-y) <= 2*r-(t+1)//2}
            c = hist(keep)
            assert len(base)-len(keep) == 3*k and len(whole)-len(c) == k
            assert min(c.values()) >= 3
            print('cut', r, t, len(whole), k, min(c.values()))
        if r >= 13:
            keep = set()
            for x,y in base:
                z = -x-y
                if x-y == 2*r-1 and x == r:
                    keep.add((x,y))
                elif y-x == 2*r-1 and y == r:
                    keep.add((x,y))
                elif max(x-y,y-z,z-x) <= 2*r-1 and min(x-y,y-z,z-x) >= -2*r+2:
                    if x-y != 2*r-1:
                        keep.add((x,y))
            assert len(base)-len(keep) == 12
            c = hist(keep)
            assert len(whole)-len(c) == 3 and c[(2*r-1)**2] == 1
            print('restricted optimum', r, sorted(whole.keys()-c.keys()), min(c.values()))


def exhaustive():
    for r in range(1,5):
        points = sorted(ball(r))
        classes = {}
        for i,(a,b) in enumerate(points):
            for j,(x,y) in enumerate(points[:i]):
                q = ((2*a+b-2*x-y)**2+3*(b-y)**2)//4
                classes.setdefault(q, []).append((1<<i)|(1<<j))
        total = 0
        for h in range(r):
            for indices in combinations(range(len(points)), h):
                holes = sum(1<<i for i in indices)
                k = 0
                least = 3
                for edges in classes.values():
                    count = 0
                    for edge in edges:
                        if not edge & holes:
                            count += 1
                            if count == 3:
                                break
                    if count:
                        least = min(least,count)
                    else:
                        k += 1
                assert 3*k <= h and (3*k != h or least == 3)
                total += 1
        print('exhaustive', r, total)


if __name__ == '__main__':
    small()
    cuts()
    exhaustive()
