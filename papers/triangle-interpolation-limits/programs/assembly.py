"""Compute constraint ranks directly on cell coefficients over the rationals."""
from fractions import Fraction


def nullity(rows, size):
    pivots = {}
    for row in rows:
        r = {j: Fraction(x) for j, x in row.items() if x}
        while r:
            k = min(r)
            factor = r[k]
            if k not in pivots:
                pivots[k] = {j: x/factor for j, x in r.items()}
                break
            for j, x in pivots[k].items():
                y = r.get(j, 0)-factor*x
                if y:
                    r[j] = y
                else:
                    r.pop(j, None)
    return size-len(pivots)


def mesh(n):
    for i in range(n):
        for j in range(n-i):
            yield ((i, j), (i+1, j), (i, j+1))
            if i+j+2 <= n:
                yield ((i+1, j+1), (i, j+1), (i+1, j))


def combine(*rows):
    result = {}
    for row in rows:
        for j, x in row.items():
            result[j] = result.get(j, 0)+x
    return result


def assemble(n, case):
    morley = case == 3
    width = 6 if morley else 4
    size = n*n*width
    shared, cells, corners, kernel = [], [], [], []
    edges, vertices = {}, {}
    for k, cell in enumerate(mesh(n)):
        def row(*args):
            return {k*width+i: a for i, a in enumerate(args)}

        # A zero energy polynomial must be constant or affine, respectively.
        for i in range(3 if morley else 1, width):
            kernel.append({k*width+i: 1})
        if morley:
            for x, y in cell:
                v = row(1, x, y, x*x, x*y, y*y)
                if (x, y) in vertices:
                    shared.append(combine(v, {j: -z for j, z in vertices[x, y].items()}))
                else:
                    vertices[x, y] = v
                    if (x, y) in [(0, 0), (n, 0), (0, n)]:
                        corners.append(v)
        for a, b in zip(cell, cell[1:]+cell[:1]):
            (x, y), (s, t) = sorted((a, b))
            if morley:
                # Twice the flux along a fixed normal, using the midpoint.
                nx, ny = t-y, x-s
                data = row(0, 2*nx, 2*ny, 2*nx*(x+s), nx*(y+t)+ny*(x+s), 2*ny*(y+t))
            else:
                # Six times the edge mean from the one-dimensional moments.
                data = row(6, 3*(x+s), 3*(y+t), 2*(x*x+x*s+s*s+y*y+y*t+t*t))
            key = ((x, y), (s, t))
            if key in edges:
                shared.append(combine(data, {j: -z for j, z in edges.pop(key).items()}))
            else:
                edges[key] = data
        if not morley:
            # Twelve times the cell mean using barycentric second moments.
            sx, sy = map(sum, zip(*cell))
            cells.append(row(12, 4*sx, 4*sy, sx*sx+sy*sy+sum(x*x+y*y for x, y in cell)))
    if case == 1:
        constraints = [combine(*cells)]
    elif case == 2:
        constraints = [combine(*(v for (a, b), v in edges.items() if side(a) and side(b)))
                       for side in (lambda p: p[0] == 0, lambda p: p[1] == 0, lambda p: sum(p) == n)]
    else:
        constraints = corners
    return (nullity(shared+constraints, size),
            nullity(shared+constraints+kernel, size),
            nullity(shared+constraints[:-1]+kernel, size))


def main():
    for n in range(2, 6):
        dims = [(n+1)*(5*n-2)//2, (5*n*n+3*n-6)//2, (n+2)*(2*n-1)]
        results = [assemble(n, case) for case in (1, 2, 3)]
        print("n", n, *results)
        if results != [(dims[0], 0, 1), (dims[1], 0, 0), (dims[2], 0, 1)]:
            raise ValueError("dimension or energy kernel mismatch")
    print("rejected coercivity after dropping the cell-sum or one corner condition")


if __name__ == "__main__":
    main()
