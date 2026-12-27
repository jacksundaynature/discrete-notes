"""Finite checks using braid cycles, cyclic words and exhaustive edge sequences."""
from collections import Counter
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

X = range(21)


def act(u, v):
    i, x = divmod(u, 7)
    j, y = divmod(v, 7)
    if i < 2 and j < 2:
        return 7*i + (2*y - x) % 7
    if i == j == 2:
        return 14 + (3*x - 2*y) % 7
    return u


def retract(u):
    return u % 7 if u < 14 else 14


def validate(colors, op, maps):
    for y in colors:
        assert op(y, y) == y
        assert {op(x, y) for x in colors} == set(colors)
    for x, y in product(colors, repeat=2):
        for h in maps:
            assert h(x) in colors and h(op(x, y)) == op(h(x), h(y))
        for z in colors:
            assert op(op(x, y), z) == op(op(x, z), op(y, z))


def cycles(colors, op):
    unseen = set(product(colors, repeat=2))
    periods = {}
    while unseen:
        start = min(unseen)
        pair = start
        orbit = []
        while pair in unseen:
            unseen.remove(pair)
            orbit.append(pair)
            x, y = pair
            pair = y, op(x, y)
        assert pair == start
        periods.update(dict.fromkeys(orbit, len(orbit)))
    return periods


def arc_pairs(n):
    # Brute force all words per tag without propagating the crossing map.
    result = set()
    for tag in range(3):
        for word in product(range(7), repeat=n):
            if all((word[i] + word[i-2] - 2*word[i-1]) % 7 == 0
                   if tag < 2 else
                   (word[i] - 3*word[i-2] + 2*word[i-1]) % 7 == 0
                   for i in range(n)):
                result.add((7*tag + word[0], 7*tag + word[1]))
    return result


def arrows(vertices, maps):
    edges = [(v, tuple(map(h, v))) for v in sorted(vertices) for h in maps]
    assert all(w in vertices for v, w in edges)
    return edges


def paths(edges):
    # Keep every order, including prefixes. Compare unordered supports separately.
    walks = []
    for i in range(len(edges)):
        stack = [(i,)]
        while stack:
            path = stack.pop()
            walks.append(path)
            for j, (u, v) in enumerate(edges):
                if u == edges[path[-1]][1] and j not in path:
                    stack.append(path + (j,))
    supports = {frozenset(p) for p in walks}
    largest = {s for s in supports if not any(s < t for t in supports)}
    strict = [p for p in walks if frozenset(p) in largest]
    right = [p for p in walks if all(j in p or edges[p[-1]][1] != u
                                    for j, (u, v) in enumerate(edges))]
    both = [p for p in right if all(j in p or edges[p[0]][0] != v
                                    for j, (u, v) in enumerate(edges))]
    return strict, both, right


def lengths(paths):
    return dict(sorted(Counter(map(len, paths)).items()))


def verify(vertices, h):
    edges = arrows(vertices, [h])
    strict, both, right = paths(edges)
    assert set(strict) == set(both)
    reverse = [(v, u) for u, v in edges]
    back, back_both, _ = paths(reverse)
    assert set(back) == set(back_both) == {p[::-1] for p in strict}
    return lengths(strict), lengths(right)


def split(u, v):
    return act(u, v) if u // 7 == v // 7 else u


def constant(u):
    return 14


validate(X, act, [retract, constant])
assert all(retract(retract(u)) == retract(u) for u in X)
bad = [(u, v) for u, v in product(X, repeat=2)
       if retract(split(u, v)) != split(retract(u), retract(v))]
assert len(bad) == 84 and (0, 8) in bad
print("Quandle and maps passed. Split-tag control: 84 failed pairs.")

# Hopf link, Examples 5 and 8, with the paper's one-based labels.
table = ((1, 1, 2), (2, 2, 1), (3, 3, 3))
colors = (1, 2, 3)
maps = [(0, 1, 1, 2).__getitem__, (0, 2, 2, 1).__getitem__]


def hopf_op(x, y):
    return table[x-1][y-1]


validate(colors, hopf_op, maps)
hopf = {v for v, period in cycles(colors, hopf_op).items() if 2 % period == 0}
assert len(hopf) == 5
strict, both, _ = paths(arrows(hopf, maps))
assert lengths(strict) == {5: 12} and lengths(both) == {4: 12, 5: 12}
print("Hopf: inclusion", lengths(strict), "both ends", lengths(both))

periods = cycles(X, act)
print("Period -> ordered pairs:", dict(sorted(Counter(periods.values()).items())))
classes = {}
for n in range(1, 42, 2):
    vertices = {v for v, period in periods.items() if n % period == 0}
    if n in (3, 7):
        assert vertices == arc_pairs(n)
        print("Cyclic words agree at n =", n)
    a = 49 if n % 7 == 0 else 7
    b = 49 if n % 3 == 0 else 7
    expected = {(7*i+x, 7*i+y) for i in range(3) for x, y in product(range(7), repeat=2)
                if x == y or (a if i < 2 else b) == 49}
    assert vertices == expected
    fibers = Counter(w for v, w in arrows(vertices, [retract]))
    assert fibers == Counter({v: 2 for v in vertices if v[0] < 7}) + Counter({(14, 14): b})
    poly, terminal = verify(vertices, retract)
    control, _ = verify(vertices, constant)
    assert poly == {2: a+b-1} and len(vertices) == 2*a+b
    assert terminal == {1: a+1, 2: a+b-1} and control == {2: len(vertices)-1}
    row = (len(vertices), poly, terminal, control)
    key = (n % 3 == 0, n % 7 == 0)
    assert classes.setdefault(key, row) == row
    if n in (1, 3, 7, 21):
        print(n, "vertices, maximal, forward-only, constant:", *row)
    if n == 3:
        first = row
    if n == 7:
        assert first[0] != row[0] and first[1] == row[1]
        assert first[2] != row[2] and first[3] != row[3]
print("All 21 odd exponents from 1 through 41 passed in both directions.")
