"""Exact checks of the two constructions. Integer arithmetic only, standard library.

usage: python3 check.py [same-sign | no-padding | flat]     (the arguments give broken versions)

planar: the explicit family of Section 5.1 of the paper (d = 2, k = 3).
generic: the family of Theorem 1 with random integer points (d = 2, 3, 4 and k = d+1, d+2).
Here every k colour classes are to have a common bisecting hyperplane.
Every hyperplane spanned by d points is examined; a hyperplane with fewer than d points of
the family meets fewer than d colour classes and so bisects fewer than d of them.
"""
import itertools, math, random, sys

MODE = sys.argv[1] if len(sys.argv) > 1 else ""


def labels(n, k):
    """all k-subsets of the colours, padded so that every colour occurs an odd number of times"""
    A = list(itertools.combinations(range(n), k))
    if math.comb(n - 1, k - 1) % 2 == 0 and MODE != "no-padding":
        A += [(i,) for i in range(n)]
    return A


def family(n, d, k, explicit, rng):
    A = labels(n, k)
    J = len(A)
    B = 10 * (J + 1) ** 2
    seen = [0] * n
    pts = []          # (colour, coordinates)
    pos = 0
    for j, cols in enumerate(A, 1):
        for i in cols:
            pos += 1
            sign = 1 if MODE == "same-sign" else (-1) ** seen[i]
            seen[i] += 1
            if explicit:
                x1 = sign * B ** pos
                mid = []
            else:
                x1 = sign * rng.randint(2 * J + 1, 10 ** 6)
                mid = [0 if MODE == "flat" else rng.randint(-10 ** 6, 10 ** 6) for _ in range(d - 2)]
            pts.append((i, tuple([x1] + mid + [j * x1 + j * j])))
    return A, pts


def det(M):
    """fraction-free Gaussian elimination"""
    M = [r[:] for r in M]
    n, sign, prev = len(M), 1, 1
    for k in range(n - 1):
        if M[k][k] == 0:
            for r in range(k + 1, n):
                if M[r][k]:
                    M[k], M[r] = M[r], M[k]
                    sign = -sign
                    break
            else:
                return 0
        for r in range(k + 1, n):
            for c in range(k + 1, n):
                M[r][c] = (M[r][c] * M[k][k] - M[r][k] * M[k][c]) // prev
        prev = M[k][k]
    return sign * M[-1][-1]


def normal(P):
    """affine form (a, c) vanishing on the d points P (cofactors); a = 0 if they are dependent"""
    d = len(P)
    rows = [list(p) + [1] for p in P]
    v = [(-1) ** k * det([r[:k] + r[k + 1:] for r in rows]) for k in range(d + 1)]
    return v[:d], v[d]


def sides(a, c, pts, n):
    s = [[0, 0, 0] for _ in range(n)]     # below, on, above
    for i, p in pts:
        v = sum(x * y for x, y in zip(a, p)) + c
        s[i][(v > 0) - (v < 0) + 1] += 1
    return s


def bisected(s):
    return [i for i, (lo, on, hi) in enumerate(s)
            if 2 * (lo + on) >= lo + on + hi and 2 * (hi + on) >= lo + on + hi]


def check(n, d, explicit, k=None, seed=0):
    k = k or d + 1
    A, pts = family(n, d, k, explicit, random.Random(seed))
    size = [sum(1 for i, _ in pts if i == c) for c in range(n)]
    bad_designated = 0
    for j, cols in enumerate(A, 1):
        if len(cols) == k:
            a = [-j] + [0] * (d - 2) + [1]
            b = bisected(sides(a, -j * j, pts, n))
            bad_designated += not set(cols) <= set(b)
    most_colours = most_points = planes = 0
    for sub in itertools.combinations(range(len(pts)), d):
        a, c = normal([pts[t][1] for t in sub])
        if not any(a):
            continue
        planes += 1
        s = sides(a, c, pts, n)
        most_colours = max(most_colours, len(bisected(s)))
        most_points = max(most_points, sum(r[1] for r in s))
    ok = (bad_designated == 0 and most_colours == k and most_points == k
          and all(m % 2 for m in size))
    print(f"{'planar ' if explicit else 'generic'} d={d} k={k} n={n} set_size={sorted(set(size))} "
          f"points={len(pts)} tuples_not_bisected={bad_designated} hyperplanes={planes} "
          f"max_colours_bisected={most_colours} max_points_on_one={most_points} "
          f"{'OK' if ok else 'FAIL'}", flush=True)


if __name__ == "__main__":
    print("mode:", MODE or "none")
    if MODE:                 # broken versions: small cases only
        for n in (4, 5, 6):
            check(n, 2, True)
            check(n, 2, False)
        check(5, 3, False)
        check(6, 3, False)
        sys.exit()
    for n in range(3, 10):
        check(n, 2, True)
    for n in range(3, 9):
        check(n, 2, False)
    for n in range(4, 8):
        check(n, 3, False)
    for n in range(5, 7):
        check(n, 4, False)
    for n in range(4, 8):
        check(n, 2, False, k=4)
    for n in range(5, 7):
        check(n, 3, False, k=5)
