"""Construct the systems and check their derived designs at zero."""
from itertools import combinations
from math import comb


def shape(p, points):
    return min((z-x)*pow(y-x, -1, p) % p
               for x in points for y in points for z in points
               if len({x, y, z}) == 3)


def packing(p):
    shapes = {shape(p, (0, 1, a)) for a in range(2, p)}
    shapes.remove(shape(p, (0, 1, 2)))
    if p % 12 == 7:
        root = next(x for x in range(p) if (x*x-x+1) % p == 0)
        shapes.remove(shape(p, (0, 1, root)))
    else:
        shapes.remove(shape(p, (0, 1, 3)))
    edges = {}
    for a in range(2, p-1):
        b = (0, 1, a, a+1)
        ends = frozenset(shape(p, t) for t in combinations(b, 3))
        if len(ends) == 2 and ends <= shapes:
            edges[ends] = b

    def match(left):
        if not left:
            return []
        rows = [e for e in edges if e <= left]
        v = min(sorted(left), key=lambda x: sum(x in e for e in rows))
        for e in rows:
            if v in e:
                rest = match(left-e)
                if rest is not None:
                    return [edges[e]] + rest
        return None

    solution = match(shapes)
    assert solution is not None
    return solution


def design(p, omit_center=False, allow_antipodes=False):
    v = 4*p
    squares = {i*i % p for i in range(1, p)}
    units = [i for i in range(v) if i % p and
             i % 4 == (1 if i % p in squares else 3)]
    through_zero = set()

    def point(x, c):
        return x + p*((x-c) % 4)  # p = -1 modulo four

    def add(block, develop=True):
        for a in units if develop else (1,):
            for origin in block:
                row = tuple(sorted(a*(x-origin) % v for x in block))
                assert len(set(row)) == 4
                through_zero.add(row)

    for a in range(1, v):
        if a != 2*p:
            add((0, 2*p, a, -a), False)

    # The equal-color pair containing zero lies in color zero.
    for y in range(4, v, 4):
        for z in range(2, v, 4):
            if (y-2*z) % v and (allow_antipodes or 2*p not in (z, (y-z) % v)):
                add((0, y, z, y-z), False)

    matching = packing(p)
    for block in matching:
        add(tuple(point(x, 0) for x in block))

    if p % 12 == 7:
        mono = sorted(x for x in range(1, p) if x**3 % p == 1)
        w = 0
    else:
        mono = [0, 1, 3]
        w = -2

    # Compute used indices by normalizing the actual faces.
    def indices(sign):
        result = set()
        for x, y in combinations(mono, 2):
            if (y-x) % p not in squares:
                x, y = y, x
            i = (x-w)*pow(y-x, -1, p) % p
            result.add(i if sign == 3 else p-1-i)
        return sorted(result)

    color = 3
    if p % 12 == 7 and indices(1) < indices(3):
        color = 1
    holes = indices(color)
    add(tuple(point(x, 0) for x in mono) + (point(w, color),))

    def shift(i, c, d):
        r, s = point(i, c), point(i+1, d)
        add((0, r, s, r-s))

    transfers = len(holes) == 1 and holes[0] % 2 == 1
    if transfers:
        for i in (0, p-1):
            r, s = point(i, 1), point(i+1, 1)
            add((0, r, s, r+s))
        holes = [0] + holes + [p-1]
    elif not omit_center:
        shift(-1, 1, 3)

    for a, b in zip(holes, holes[1:] + [holes[0]+p]):
        assert (b-a) % 2 == 1
        for i in range(a+1, b, 2):
            shift(i, 1, 1)
    for i in range(1, (p-1)//2, 2):
        for c in (1, 3):
            shift(i, c, -c)
    return through_zero, len(matching), holes, transfers


def verify(v, rows):
    pairs = set()
    for b in rows:
        assert b[0] == 0 and len(b) == len(set(b)) == 4 and b[-1] < v
        assert tuple(sorted(-x % v for x in b)) in rows
        for t in b:
            assert tuple(sorted((x-t) % v for x in b)) in rows
        for pair in combinations(b[1:], 2):
            assert pair not in pairs, pair
            pairs.add(pair)
    assert len(pairs) == comb(v-1, 2), len(pairs)
    assert v*len(rows) % 4 == 0
    return v*len(rows)//4


def reject(v, rows, label):
    try:
        verify(v, rows)
    except AssertionError:
        print("rejected", v, label)
    else:
        raise RuntimeError("invalid system accepted")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    for p in (7, 11, 19, 23, 31, 43, 47, 59, 67, 71, 103):
        rows, pairs, holes, transfers = design(p)
        print("v", 4*p, "matching", pairs, "A removed", holes,
              "transfers", transfers, "through zero", len(rows),
              "blocks", verify(4*p, rows))
        if p in (11, 19):
            reject(4*p, rows - {max(rows)}, "one block removed at zero")
            reject(4*p, rows | {(0, 1, 2, 3)}, "extra block at zero")
        if p == 11:
            reject(4*p, design(p, omit_center=True)[0], "central B shift omitted")
        if p == 7:
            reject(4*p, design(p, allow_antipodes=True)[0], "antipodal cross-pairs allowed")
