"""Checks the examples printed in paper.md: sizes, |A+A|, |A-A|, affine dimension, condition (i), the printed triples, gluing."""
from fractions import Fraction


def rank(rows):
    m, r = [[Fraction(x) for x in v] for v in rows], 0
    for c in range(len(m[0])):
        p = next((i for i in range(r, len(m)) if m[i][c]), None)
        if p is None:
            continue
        m[r], m[p] = m[p], m[r]
        for i in range(r + 1, len(m)):
            f = m[i][c] / m[r][c]
            m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r


add = lambda a, b: tuple(x + y for x, y in zip(a, b))
sub = lambda a, b: tuple(x - y for x, y in zip(a, b))
neg = lambda a: tuple(-x for x in a)


def data(A):
    A = list(A)
    return (len(set(A)), len({add(a, b) for a in A for b in A}), len({sub(a, b) for a in A for b in A}),
            rank([sub(a, A[0]) for a in A[1:]]))


def block(name, e, X, triples, want):
    P = set(X) | {neg(x) for x in X}
    pt = lambda i: X[i - 1] if i > 0 else neg(X[-i - 1])
    assert add(e, e) not in {add(p, q) for p in P for q in P}, "condition (i)"
    seen = set()
    for t in triples:
        assert add(add(pt(t[0]), pt(t[1])), pt(t[2])) == e, t
        seen |= {pt(i) for i in t}
    assert seen == P, "condition (ii)"
    got = data(P | {e})
    assert got == want, got
    print(name, "size, sums, differences, dimension:", got)


X2 = [(5, 0), (7, 0), (3, 1), (-1, 1), (-5, 1)]
X4 = [(-4, -1, 0, 0), (2, 0, 0, -1), (-2, -1, 1, -1), (2, -1, 1, -1), (-5, -1, 0, -1), (1, 1, 0, 1), (-6, -1, 0, 0),
      (6, -1, 1, -1), (5, 0, 0, 0), (7, 0, 0, 0)]
X3 = [(1, -2, 2), (1, 0, -2), (1, 2, 0), (3, 0, 2), (5, 0, -2), (5, 0, 0), (5, 2, -2)]
block("dimension 2:", (3, 0), X2, [(1, 1, -2), (-1, 3, -5), (2, -4, 5), (2, -3, 4)], (11, 48, 47, 2))
block("dimension 3:", (1, 0, 0), X3, [(3, 5, -7), (1, 7, -6), (2, 6, -5), (6, -2, -4), (4, -1, -3)], (15, 96, 95, 3))
block("dimension 4:", (3, 0, 0, 0), X4, [(9, 9, -10), (7, -1, 9), (4, -8, 10), (5, 6, 10), (8, -3, -9), (1, 2, -5),
                                         (3, -4, 10), (-2, -6, -7)], (21, 182, 181, 4))


def glue(blocks):
    """blocks: lists of points whose first coordinate is the common line"""
    dim = 1 + sum(len(X[0]) - 1 for X in blocks)
    A, start = {(3,) + (0,) * (dim - 1)}, 1
    for X in blocks:
        w = len(X[0]) - 1
        for x in X:
            v = [0] * dim
            v[0], v[start:start + w] = x[0], x[1:]
            A |= {tuple(v), neg(v)}
        start += w
    return A


for t, j in ((1, 0), (2, 0), (3, 0), (0, 2), (0, 3), (1, 1), (1, 2), (2, 1)):
    n, s, d, dim = data(glue([X4] * t + [X2] * j))
    assert (n, dim, s - d) == (5 + 16 * t + 6 * j, 1 + 3 * t + j, 1)
    print("glued, t=%d j=%d:" % (t, j), (n, s, d, dim))
bad = [X4[0], (3,) + X4[1][1:]] + X4[2:]            # control: one pair moved
n, s, d, dim = data(glue([bad]))
assert s < d
print("control, one pair moved:", (n, s, d, dim), "- not an MSTD set, as expected")
