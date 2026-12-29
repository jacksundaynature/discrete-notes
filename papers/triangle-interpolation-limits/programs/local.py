"""Exact polynomial tests using rational point evaluations and cubature."""
from fractions import Fraction as Q


def require(condition):
    if not condition:
        raise ValueError("identity failed")


def reject(test):
    try:
        test()
    except ValueError:
        return
    raise RuntimeError("negative control escaped")


def value(coeff, point, dx=0, dy=0):
    x, y = point
    total = Q(0)
    for (i, j), a in coeff.items():
        if i < dx or j < dy:
            continue
        for k in range(dx):
            a *= i - k
        for k in range(dy):
            a *= j - k
        total += a * x**(i-dx) * y**(j-dy)
    return total


def edge(a, b, f):
    # Average along a segment, exact through degree three.
    mid = tuple((x+y)/2 for x, y in zip(a, b))
    return (f(a) + 4*f(mid) + f(b))/6


def mean(cell, f):
    # The three permutations of (2/3,1/6,1/6), exact through degree two.
    return sum(f(tuple((sum(col)+3*x)/6 for col, x in zip(zip(*cell), p)))
               for p in cell)/3


def data(cell, poly, morley):
    result = []
    for a, b in zip(cell, cell[1:]+cell[:1]):
        if morley:
            nx, ny = b[1]-a[1], a[0]-b[0]
            result.append(value(poly, a))
            result.append(edge(a, b, lambda p: nx*value(poly, p, 1, 0)
                               + ny*value(poly, p, 0, 1)))
        else:
            result.append(edge(a, b, lambda p: value(poly, p)))
    if not morley:
        result.append(mean(cell, lambda p: value(poly, p)))
    return result


def solve(rows):
    for i in range(len(rows)):
        r = next(k for k in range(i, len(rows)) if rows[k][i])
        rows[i], rows[r] = rows[r], rows[i]
        rows[i] = [x/rows[i][i] for x in rows[i]]
        for k, row in enumerate(rows):
            if k != i:
                rows[k] = [x-row[i]*y for x, y in zip(row, rows[i])]
    return [row[-1] for row in rows]


def product(cell, u, v, morley, mixed=2):
    terms = [(2, 0, 1), (1, 1, mixed), (0, 2, 1)] if morley else [(1, 0, 1), (0, 1, 1)]
    return mean(cell, lambda p: sum(w*value(u, p, i, j)*value(v, p, i, j)
                                    for i, j, w in terms))


def check(cell, u, morley, flip=False, expected=None):
    basis = [{(0, 0): 1}, {(1, 0): 1}, {(0, 1): 1}]
    if morley:
        basis.extend([{(2, 0): 1}, {(1, 1): 1}, {(0, 2): 1}])
    else:
        basis.append({(2, 0): 1, (0, 2): 1})
    original = data(cell, u, morley)
    rhs = original.copy()
    if flip:
        rhs[1 if morley else 0] *= -1
    coeff = solve([list(row) for row in zip(*(data(cell, b, morley) for b in basis), rhs)])
    p = {term: c for b, c in zip(basis, coeff) for term in b}
    require(data(cell, p, morley) == original)
    if expected is not None:
        scale = 12 if morley else 48
        powers = [(2, 0), (1, 1), (0, 2), (1, 0), (0, 1), (0, 0)]
        require(tuple(scale*p.get(key, 0) for key in powers) == expected)
    err = u.copy()
    for key, c in p.items():
        err[key] = err.get(key, 0)-c
    for b in basis:
        require(product(cell, b, err, morley) == 0)
    energies = [product(cell, f, f, morley) for f in (u, p, err)]
    require(energies[0] == energies[1]+energies[2])
    if morley:
        for a, b in zip(cell, cell[1:]+cell[:1]):
            delta = tuple(y-x for x, y in zip(a, b))
            integral = edge(a, b, lambda x: delta[0]*value(p, x, 1, 0)
                            + delta[1]*value(p, x, 0, 1))
            require(integral == value(u, b)-value(u, a))
    return energies


def main():
    o, a, b, c, d, e = [(Q(x, 2), Q(y, 2)) for x, y in
                         [(0, 0), (1, 0), (0, 1), (1, 1), (0, 2), (2, 0)]]
    cells = [(o, a, b), (c, b, a), (b, c, d), (a, e, c)]
    u = {(2, 0): 1, (1, 1): 1, (1, 0): -1, (0, 1): -Q(1, 3), (0, 0): Q(1, 6)}
    v = {(2, 1): 1, (1, 2): 1}
    alpha = [(12, 0, 12, -28, -12, 6), (12, 0, 12, -8, -8, 0),
             (12, 0, 12, -4, -24, 7), (12, 0, 12, 8, 12, -13)]
    beta = [(2, 8, 2, -1, -1, 0), (4, 16, 4, -4, -4, 1),
            (8, 20, 2, -8, -3, 1), (2, 20, 8, -3, -8, 1)]
    for morley, poly, targets in [(False, u, alpha), (True, v, beta)]:
        rows = [check(cell, poly, morley, expected=t) for cell, t in zip(cells, targets)]
        print("Morley" if morley else "Enriched CR", *(sum(col)/8 for col in zip(*rows)))
        reject(lambda: check((a, c, b), poly, morley, True))
        print("rejected reversed edge datum on the middle cell")
    reject(lambda: require(sum(product(k, v, v, True, 1) for k in cells)
                           == sum(product(k, v, v, True) for k in cells)))
    print("rejected single weight for mixed derivative")
    for verts in [[(-1, 2), (4, 3), (2, 6)], [(0, 0), (3, 0), (-2, 1)]]:
        cell = [tuple(map(Q, p)) for p in verts]
        for morley in [False, True]:
            deg = 3 if morley else 2
            for i in range(deg+1):
                for j in range(deg+1-i):
                    check(cell, {(i, j): 1}, morley)
    print("two skew cells: all P2 and P3 basis inputs passed")


if __name__ == "__main__":
    main()
