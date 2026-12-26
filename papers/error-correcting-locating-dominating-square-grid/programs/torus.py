"""Minimum ERR:LD sets of the small tori C_m x C_n by complete search, from the definition:
tau_x and tau_y must differ in at least three detectors for all x != y (x, y vertices or 'no intruder').
Standard library, integers. Usage: python3 torus.py"""
import sys
from itertools import combinations


def setup(m, n):
    V = [(x, y) for y in range(n) for x in range(m)]
    N = {v: {((v[0] + 1) % m, v[1]), ((v[0] - 1) % m, v[1]),
             (v[0], (v[1] + 1) % n), (v[0], (v[1] - 1) % n)} for v in V}

    def tau(x, w):
        return 0 if x is None else 2 if w == x else 1 if w in N[x] else 0

    masks = set()
    for x, y in combinations(V + [None], 2):
        masks.add(sum(1 << i for i, w in enumerate(V) if tau(x, w) != tau(y, w)))
    return V, masks


def maxima(m, n):
    """(largest size of a set D of non-detectors, all sets of that size that contain vertex 0)"""
    V, masks = setup(m, n)
    k = len(V)
    if any(bin(a).count("1") < 3 for a in masks):
        return None, []                       # no ERR:LD set at all
    at = [[(a, bin(a).count("1") - 3) for a in masks if a >> i & 1] for i in range(k)]
    best, found = 0, []

    def ok(D, i):
        return all(bin(a & D).count("1") <= lim for a, lim in at[i])

    def go(D, size, start, cand):
        nonlocal best, found
        if size > best:
            best, found = size, []
        if size == best:
            found.append(D)
        for j, i in enumerate(cand):
            if size + len(cand) - j < best:
                return
            E = D | 1 << i
            go(E, size + 1, i, [h for h in cand[j + 1:] if ok(E | 1 << h, h)])

    if not ok(1, 0):
        return 0, [0]
    go(1, 1, 0, [h for h in range(1, k) if ok(1 | 1 << h, h)])
    return best, found


def diagonal(D, m, n):
    V = [(x, y) for y in range(n) for x in range(m)]
    X = {v for i, v in enumerate(V) if D >> i & 1}
    return m % 3 == 0 and n % 3 == 0 and any(
        X == {(x, y) for x, y in V if (x + s * y) % 3 == 0} for s in (1, -1))


def main(sizes):
    bad = 0
    for m, n in sizes:
        best, found = maxima(m, n)
        if best is None:
            print("C%d x C%d: no ERR:LD set" % (m, n))
            continue
        least = m * n - best
        bound = -(-2 * m * n // 3)
        bad += least < bound or (m % 3 == 0 and n % 3 == 0 and 3 * least != 2 * m * n)
        print("C%d x C%d: minimum %d, ceil(2mn/3) %d; maximal D containing (0,0): %d, of them diagonal %d"
              % (m, n, least, bound, len(found), sum(diagonal(D, m, n) for D in found)), flush=True)
    print("FAILURES:", bad)
    sys.exit(1 if bad else 0)


SMALL = [(m, n) for m in range(3, 13) for n in range(m, 13) if m * n <= 36]
main([tuple(map(int, a.split("x"))) for a in sys.argv[1:]] or SMALL)
