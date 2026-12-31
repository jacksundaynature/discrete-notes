"""Read the abscissas, recover the ordinates, and test strict support."""
from itertools import combinations
from math import isqrt, prod
from pathlib import Path


def parameters():
    primes = [n for n in range(3, 29, 2)
              if all(n % d for d in range(2, isqrt(n) + 1))]
    return sorted(29 * prod(s) for size in range(len(primes) + 1)
                  for s in combinations(primes, size) if prod(s) % 4 == 3)


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def recover(m, length, xs):
    require(length > 0 and len(xs) == 14, 'format')
    upper = []
    for x in xs:
        square, remainder = divmod(length**2 - x**2, m)
        require(not remainder and square > 0, 'norm')
        y = isqrt(square)
        require(y * y == square, 'norm')
        upper.append((x, y))
    return [(length, 0)] + upper + [(x, -y) for x, y in reversed(upper)]


def check(m, length, edges):
    require(len(edges) == 29, 'count')
    vertices = []
    u = v = 0
    for x, y in edges:
        require(x*x + m*y*y == length*length, 'norm')
        vertices.append((u, v))
        u += x
        v += y
    require(u == v == 0, 'closure')
    require(len(set(vertices)) == 29, 'vertices')
    for i, (x, y) in enumerate(edges):
        a, b = vertices[i]
        for j, (c, d) in enumerate(vertices):
            if j != i and j != (i + 1) % 29:
                require(x*(d-b) > y*(c-a), 'support')
    require(length % 29 and all((x-length) % 29 == 0 for x, y in edges), 'residue')


def reject(reason, function, *args):
    try:
        function(*args)
    except ValueError as error:
        if str(error) == reason:
            return
        raise
    raise RuntimeError('missed corruption: ' + reason)


def coverage(rows):
    require([row[0] for row in rows] == parameters(), 'coverage')


def main():
    rows = [list(map(int, line.split())) for line in
            Path(__file__).with_name('edges.txt').read_text().splitlines()]
    coverage(rows)
    reject('coverage', coverage, rows[:-1])
    reject('coverage', coverage, rows[:-1] + [rows[0]])
    overlaps = {11: 0, 12: 0}
    for m, length, *xs in rows:
        edges = recover(m, length, xs)
        check(m, length, edges)
        if m % (19*23) == 0:
            negative = []
            for q, count in [(19, 12), (23, 13)]:
                indices = {i for i, x in enumerate(xs) if (x + length) % q == 0}
                require(length % q and len(indices) == count, 'sign count')
                negative.append(indices)
            overlaps[len(negative[0] & negative[1])] += 1
        reject('norm', recover, m, length, [length] + xs[1:])
        reject('count', check, m, length, edges[1:])
        reject('closure', check, m, length, [(-length, 0)] + edges[1:])
        # Scrambling the edges preserves both the norms and the sum.
        reject('support', check, m, length, edges[::2] + edges[1::2])
    print('parameters:', len(rows), 'range:', rows[0][0], 'to', rows[-1][0])
    print('largest side:', max(row[1] for row in rows))
    print('strict supporting inequalities:', len(rows) * 29 * 27)
    print('negative at both 19 and 23: 11 in', overlaps[11], 'cases, 12 in', overlaps[12])
    print('rejected: 2 coverage errors and 128 each of norm, count, closure, support')


if __name__ == '__main__':
    main()
