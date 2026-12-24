"""Section 6: exact check of the step condition (6.2) for all configurations and classes, and of the conditions (a)-(d).

usage: check_certificate.py [shift]     control: f(o,0,4) is lowered by shift
Exit status 3 if a condition is violated.
Integer arithmetic: all numbers of the certificate are multiplied by L, all rates by R.
"""
import ast
import json
import math
import sys
from fractions import Fraction
from itertools import combinations, combinations_with_replacement as multisets, product
from configurations import configurations, classes, next_class, allowed

D = 4
cert = {ast.literal_eval(k): Fraction(v) for k, v in json.load(open('certificate.json')).items()}
cert['f', 'o', 0, D] -= Fraction(sys.argv[1]) if len(sys.argv) > 1 else 0
L = math.lcm(*[x.denominator for x in cert.values()])
W = {k: int(x * L) for k, x in cert.items()}
R = math.lcm(*range(1, D + 1))


def f(x):
    return 0 if x[0] == 's' and x[1] == 0 else W[('f',) + x]


def g(x, y):
    return 0 if x[0] == 's' == y[0] else W[('g',) + tuple(sorted((x, y)))]


def chi(cl):
    if cl is None:
        return 0
    return W['chi', 'g', min(cl[1], D)] if cl[0] == 'g' else W[('chi',) + cl]


def rate(d, e):
    return R // d + R // e


def minimal(pairs):
    """The pairs (drop, rate) that are not dominated by another pair."""
    out = []
    for p in sorted(set(pairs)):
        if not out or p[1] < out[-1][1]:
            out.append(p)
    return out


def add(P, Q):
    return minimal([(a + c, b + d) for a, b in P for c, d in Q])


cache = {}


def further(kind, state, number, most):
    """Minimal (drop, rate) of `number` further neighbours next to a neighbour of v in this state."""
    key = kind, state, number, most
    if key not in cache:
        k, e = state
        if kind == 'uo':        # u informed, y outside with 1..d informed neighbours; the edge uy is a boundary edge
            old, new = ('s', k, e), ('s', k - 1, e)
            ys = [('o', a, d) for d in range(1, D + 1) for a in range(1, d + 1) if most == D or a == 1]
        elif kind == 'wi':      # w outside, y informed with 1..d-1 neighbours outside; wy is a boundary edge
            old, new = ('o', k, e), ('o', k + 1, e)
            ys = [('s', a, d) for d in range(1, D + 1) for a in range(1, d)]
        else:                   # w and y outside, y has 0..d-1 informed neighbours
            old, new = ('o', k, e), ('o', k + 1, e)
            ys = [('o', a, d) for d in range(1, D + 1) for a in range(d) if a <= most]
        one = [(g(old, y) - g(new, y), 0 if kind == 'wo' else rate(e, y[2])) for y in ys]
        P = [(0, 0)]
        for _ in range(number):
            P = add(P, one)
        cache[key] = P
    return cache[key]


conf = list(configurations(D))
pairs = points = bad = equal = 0
tight = []
for c in conf:
    i, d = c.i, c.d
    v, v2 = ('o', i, d), ('s', d - i, d)
    old = [('s', o, e) for o, e in c.inner] + [('o', j, e) for j, e in c.outer]
    new = [('s', o - 1, e) for o, e in c.inner] + [('o', j + 1, e) for j, e in c.outer]
    drop = f(v) - f(v2) + sum(f(x) - f(y) + g(v, x) - g(v2, y) for x, y in zip(old, new))
    drop += sum(g(old[p], old[q]) - g(new[p], new[q]) for p, q in c.edges)
    A = sum(rate(d, x[2]) for x in old[:i]) + sum(rate(old[p][2], old[q][2]) for p, q in c.edges if p < i)
    for cl in classes(D):
        most = allowed(cl, c, D)
        if most is None:
            continue
        pairs += 1
        unseen = max(0, cl[1] - c.b_loc) if cl[0] == 'g' else 0
        P = [(drop + chi(cl) - chi(next_class(cl, i, d)), A + unseen * (2 * R // D))]
        for kind, state, number in c.rest():
            if number:
                P = add(P, further(kind, state, number, most))
        for x, y in P:
            assert y > 0
            points += 1
            bad += x * y < L * R        # drop < 1/A'
            if x * y == L * R:
                equal += 1
                tight.append((cl, i, d, c.inner, c.outer, len(c.edges)))
print('configurations', len(conf), '| with a class', pairs, '| minimal (drop, rate)', points, '| violations of (6.2)', bad, '| equalities', equal)

# (a)-(d)
deg = range(1, D + 1)
h, m = lambda d, e: W['h', d, e], lambda e: W['m', e]
count = {}


def condition(name, left, right):
    r = count.setdefault(name, [0, 0, 0])
    r[0] += 1
    r[1] += left > right
    r[2] += left == right
    return left == right


for d in deg:
    for es in multisets(deg, d):
        condition('a', f(('o', 0, d)) + sum(h(d, e) for e in es), L)
for d, e in multisets(deg, 2):
    condition('b', g(('o', 0, d), ('o', 0, e)), h(d, e) + h(e, d))
for d in deg:
    for e in deg:
        if e > 1:
            condition('c', g(('o', 1, e), ('o', 0, d)), h(d, e) + m(e))
starts = []
for d in deg:
    v = ('s', d, d)
    P = list(combinations(range(d), 2))
    seen = set()
    for mask in range(1 << len(P)):
        E = [e for k, e in enumerate(P) if mask >> k & 1]
        for es in product(deg, repeat=d):
            r = [es[w] - 1 - sum(w in e for e in E) for w in range(d)]
            if min(r) < 0 or (d == 1 and es[0] == 1):       # degrees 1, 1 is the graph with two vertices
                continue
            key = tuple(sorted(es)), tuple(sorted(tuple(sorted((es[p], es[q]))) for p, q in E))
            if key in seen:                                 # same terms
                continue
            seen.add(key)
            left = f(v) + chi(('t', d, d)) + sum(f(('o', 1, e)) + g(v, ('o', 1, e)) for e in es)
            left += sum(g(('o', 1, es[p]), ('o', 1, es[q])) for p, q in E) + sum(r[w] * m(es[w]) for w in range(d) if r[w])
            if condition('d', 3 * left, (3 * (d + 1) - 5) * L):
                starts.append((d, es, E))
print('conditions (a)-(d): number, violations, equalities', count)
if len(sys.argv) == 1:
    print('equality in (d): degree of v_1, degrees of its neighbours, edges between them', starts)
    print('equality in (6.2): class, i, d, informed neighbours (o,e), other neighbours (j,e), number of edges between neighbours')
    for t in sorted(set(tight), key=str):
        print('  ', *t, '| times', tight.count(t))
sys.exit(3 if bad or any(r[1] for r in count.values()) else 0)
