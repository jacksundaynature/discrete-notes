"""Check of the certificate and of the periodic code, from the definition of an ERR:LD set.
Standard library only, integers only. Does not import or repeat the search program.
Usage: python3 check.py ../data/certificate.txt"""
import sys
from itertools import combinations


def nbrs(v):
    x, y = v
    return {(x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)}


def dominated(S, v):
    """condition (i): |N[v] & S| >= 3"""
    return len((nbrs(v) | {v}) & S) >= 3


def distinguished(S, u, v):
    """conditions (ii)-(iv) of Theorem 2.4 of Jean and Seo, word for word"""
    A, B = nbrs(u) & S, nbrs(v) & S
    if u in S and v in S:
        return len((A ^ B) - {v, u}) >= 1
    if u not in S and v not in S:
        return len(A ^ B) >= 3
    if u in S:            # theorem (iii): first vertex outside S, second in S
        u, v, A, B = v, u, B, A
    return len((A ^ B) - {v}) >= 2


C = [(x, y) for x in (1, 2, 3) for y in (1, 2)]                  # centres
W = sorted(set().union(*[nbrs(c) | {c} for c in C]))             # window
E1, E2 = (1, 0), (0, 1)


def shift(T, e):
    return frozenset((x - e[0], y - e[1]) for x, y in T)


L1 = frozenset(c for c in W if (c[0] + 1, c[1]) in W)
L2 = frozenset(c for c in W if (c[0], c[1] + 1) in W)


def admissible_patterns(pairs=True):
    """all sets X = (non-detectors in W) such that the code conditions hold at the
    vertices and pairs of vertices of C; these depend only on the cells of W"""
    out = []
    for mask in range(1 << len(W)):
        X = frozenset(c for i, c in enumerate(W) if mask >> i & 1)
        S = set(W) - X
        if not all(dominated(S, v) for v in C):
            continue
        if pairs and not all(distinguished(S, u, v) for u, v in combinations(C, 2)):
            continue
        out.append(X)
    return out


def read(path):
    f, g = {}, {}
    for line in open(path):
        if line.startswith("#") or not line.strip():
            continue
        name, val, *cs = line.split()
        key = frozenset() if cs == ["-"] else frozenset((int(s[0]), int(s[1])) for s in cs)
        table, dom = (f, L1) if name == "f" else (g, L2)
        assert name in "fg" and key <= dom and key not in table and len(key) == len(cs if cs != ["-"] else [])
        table[key] = int(val)
    return f, g


def value(X, f, g):
    """|X & C| + f(X & L1) - f(shift of X by e1, & L1) + the same with g and e2"""
    return (sum(c in X for c in C)
            + f.get(X & L1, 0) - f.get(shift(X, E1) & L1, 0)
            + g.get(X & L2, 0) - g.get(shift(X, E2) & L2, 0))


def terms(X):
    return (X & L1, shift(X, E1) & L1, X & L2, shift(X, E2) & L2)


def periodic_code_ok(period, detectors):
    """S = {(x,y): (x - y) mod period in detectors}. Every vertex pair at distance <= 4
    is checked; pairs further apart have disjoint neighbourhoods."""
    S = {(x, y) for x in range(-40, 41) for y in range(-40, 41) if (x - y) % period in detectors}
    for x in range(period):                     # every vertex is a translate of one (x, 0)
        u = (x, 0)
        if not dominated(S, u):
            return False
        for dx in range(-6, 7):
            for dy in range(-6, 7):
                v = (x + dx, dy)
                if v != u and not distinguished(S, u, v):
                    return False
    return True


def periodic_set_ok(a, b, empty):
    """S = all (x,y) with (x mod a, y mod b) not in empty, in the plane"""
    S = {(x, y) for x in range(-20, 21) for y in range(-20, 21) if (x % a, y % b) not in empty}
    return all(dominated(S, (x, y)) and
               all(distinguished(S, (x, y), (x + dx, y + dy))
                   for dx in range(-6, 7) for dy in range(-6, 7) if (dx, dy) != (0, 0))
               for x in range(a) for y in range(b))


def torus_ok(m, n, has_detector):
    """all pairs of positions of the intruder (or none) on the torus, at least 3 different reports"""
    V = [(x, y) for x in range(m) for y in range(n)]
    N = {(x, y): {((x + 1) % m, y), ((x - 1) % m, y), (x, (y + 1) % n), (x, (y - 1) % n)} for x, y in V}
    words = [[2 if w == x else 1 if x is not None and w in N[x] else 0 for w in V if has_detector(*w)]
             for x in V + [None]]
    return all(sum(p != q for p, q in zip(a, b)) >= 3 for a, b in combinations(words, 2))


def main():
    fails = 0

    def report(name, ok):
        nonlocal fails
        print(("PASS " if ok else "FAIL ") + name)
        fails += not ok

    f, g = read(sys.argv[1])
    pats = admissible_patterns()
    print("window cells", len(W), "| admissible patterns", len(pats), "| certificate entries", len(f) + len(g),
          "| max |value|", max(map(abs, list(f.values()) + list(g.values()))))
    vals = [value(X, f, g) for X in pats]
    print("max of the left side", max(vals), "| patterns with equality", vals.count(2))
    report("inequality  left side <= 2  on every admissible pattern", max(vals) <= 2)

    # control 1: change one value by +-1, for every entry and both signs
    T = [terms(X) for X in pats]
    broken = total = 0
    for table, i, j in ((f, 0, 1), (g, 2, 3)):
        for key in table:
            for d in (1, -1):
                total += 1
                broken += any(v + d * ((t[i] == key) - (t[j] == key)) > 2 for v, t in zip(vals, T))
    print("single changes by +-1 that violate the inequality:", broken, "of", total)
    report("control: changing the first entry by +1 or -1 is detected",
           any_violation(vals, T, f, +1) or any_violation(vals, T, f, -1))
    # control 2: a claim stronger than density 2/3 must fail
    report("control: the stronger claim  left side <= 1  fails", max(vals) > 1)
    # control 3: without the pair conditions the inequality must fail
    report("control: the certificate fails if the pair conditions are dropped",
           max(value(X, f, g) for X in admissible_patterns(pairs=False)) > 2)
    # control 4: without the certificate the plain count is too weak
    report("control: with f = g = 0 the inequality fails", max(value(X, {}, {}) for X in pats) > 2)
    # control 5: the signs of the difference terms matter
    reversed_max = max(value(X, {k: -v for k, v in f.items()}, {k: -v for k, v in g.items()}) for X in pats)
    print("max of the left side with the signs of f and g reversed", reversed_max)
    report("control: the certificate with reversed signs fails", reversed_max > 2)
    # a second set of density 2/3, not diagonal
    report("the periodic set without detectors at x mod 3 != 2, y even, is ERR:LD",
           periodic_set_ok(3, 2, {(0, 0), (1, 0)}))
    # tori
    report("(x-y) mod 3 in {0,1} is ERR:LD on C_m x C_n for m, n in {3,6,9,12}",
           all(torus_ok(m, n, lambda x, y: (x - y) % 3 != 2) for m in (3, 6, 9, 12) for n in (3, 6, 9, 12)))
    report("the second set is ERR:LD on C_m x C_n for m in {6,9,12}, n in {6,8,10,12}",
           all(torus_ok(m, n, lambda x, y: not (x % 3 != 2 and y % 2 == 0)) for m in (6, 9, 12) for n in (6, 8, 10, 12)))
    # upper bound
    report("the periodic set (x-y) mod 3 in {0,1}, of density 2/3, is ERR:LD", periodic_code_ok(3, {0, 1}))
    found = [set(c) for p in range(1, 7) for k in range(p + 1) for c in combinations(range(p), k)
             if 3 * k == 2 * p and periodic_code_ok(p, set(c))]
    print("diagonal codes of density 2/3 with period <= 6 (period 3 or 6):", found)
    report("control: the set (x-y) mod 2 = 0 (density 1/2) is rejected", not periodic_code_ok(2, {0}))
    print("FAILURES:", fails)
    sys.exit(1 if fails else 0)


def any_violation(vals, T, f, d):
    key = next(iter(f))
    return any(v + d * ((t[0] == key) - (t[1] == key)) > 2 for v, t in zip(vals, T))


main()
