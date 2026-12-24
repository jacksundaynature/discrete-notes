"""Test of Section 6 on graphs: the potential and the classes are computed from the graph.

usage: check_graphs.py SHIFT MAXN FILE        all graphs in FILE (graph6) with 3 <= n <= MAXN and degrees at most 4:
                                              every start, every reachable set, every next vertex
       check_graphs.py SHIFT random NUMBER    random connected graphs, 10 <= n <= 60, degrees at most 4, 3 random orders each;
                                              also: is every step in the list of configurations.py?
SHIFT is subtracted from f(o,0,4) (control).  Exact integer arithmetic.
Exit status 3 if there is a violation, a false class or a step that is not listed.
"""
import ast
import json
import math
import random
import sys
from fractions import Fraction
from configurations import configurations, classes, next_class, allowed

D = 4
cert = {ast.literal_eval(k): Fraction(v) for k, v in json.load(open('certificate.json')).items()}
cert['f', 'o', 0, D] -= Fraction(sys.argv[1])
L = math.lcm(*[x.denominator for x in cert.values()])
W = {k: int(x * L) for k, x in cert.items()}
R = math.lcm(*range(1, D + 1))


def chi(cl):
    if cl is None:
        return 0
    return W['chi', 'g', min(cl[1], D)] if cl[0] == 'g' else W[('chi',) + cl]


def evaluate(adj, S):
    """Potential without chi, total rate, number of boundary edges, inner ends of the boundary edges, states."""
    n = len(adj)
    st = []
    for x in range(n):
        k = sum(y in S for y in adj[x])
        st.append(('s', len(adj[x]) - k, len(adj[x])) if x in S else ('o', k, len(adj[x])))
    phi = sum(W[('f',) + s] for s in st if s[0] == 'o' or s[1] > 0)
    A = b = 0
    ends = set()
    for x in range(n):
        for y in adj[x]:
            if x < y and not (x in S and y in S):
                phi += W[('g',) + tuple(sorted((st[x], st[y])))]
            if x in S and y not in S:
                A += R // len(adj[x]) + R // len(adj[y])
                b += 1
                ends.add(x)
    return phi, A, b, ends, st


def class_is_true(cl, adj, b, ends):
    return cl[1] == b and (cl[0] == 'g' or (len(ends) == 1 and len(adj[min(ends)]) == cl[2]))


def step(adj, S, cl, v, now, after):
    """Returns the next class and drop * A(S) - 1, scaled by L*R."""
    i = sum(y in S for y in adj[v])
    new = None if len(S) + 1 == len(adj) else next_class(cl, i, len(adj[v]))
    return new, (now[0] + chi(cl) - after[0] - chi(new)) * now[1] - L * R


count = dict(graphs=0, steps=0, violations=0, equalities=0, start_violations=0, wrong_classes=0)


def start(adj, v, phi):
    count['start_violations'] += phi + chi(('t', len(adj[v]), len(adj[v]))) > (len(adj) - Fraction(5, 3)) * L


if sys.argv[2] != 'random':
    for line in open(sys.argv[3]):
        s = line.strip()
        n = ord(s[0]) - 63
        bits = [(ord(c) - 63) >> (5 - k) & 1 for c in s[1:] for k in range(6)]
        adj = [set() for _ in range(n)]
        for (x, y), z in zip(((x, y) for y in range(1, n) for x in range(y)), bits):
            if z:
                adj[x].add(y)
                adj[y].add(x)
        if not 3 <= n <= int(sys.argv[2]) or max(map(len, adj)) > D:
            continue
        count['graphs'] += 1
        memo = {}

        def ev(S):
            if S not in memo:
                memo[S] = evaluate(adj, S)
            return memo[S]
        todo = [(frozenset([v]), ('t', len(adj[v]), len(adj[v]))) for v in range(n)]
        seen = set(todo)
        for S, cl in todo:
            if len(S) == n:
                continue
            now = ev(S)
            count['wrong_classes'] += not class_is_true(cl, adj, now[2], now[3])
            if len(S) == 1:
                start(adj, min(S), now[0])
            for v in range(n):
                if v not in S and adj[v] & S:
                    T = S | {v}
                    new, x = step(adj, S, cl, v, now, ev(T))
                    count['steps'] += 1
                    count['violations'] += x < 0
                    count['equalities'] += x == 0
                    if (T, new) not in seen:
                        seen.add((T, new))
                        todo.append((T, new))
else:
    rnd = random.Random(11)
    met = set()
    for _ in range(int(sys.argv[3])):
        n = rnd.randint(10, 60)
        near = rnd.choice((3, 8, 60))
        adj = [set() for _ in range(n)]
        for v in range(1, n):
            free = [u for u in range(max(0, v - near), v) if len(adj[u]) < D] or [u for u in range(v) if len(adj[u]) < D]
            u = rnd.choice(free)
            adj[u].add(v)
            adj[v].add(u)
        for _ in range(int(n * rnd.choice((0, .1, .5, 1, 3)))):
            u = rnd.randrange(n)
            v = min(n - 1, max(0, u + rnd.randint(-near, near)))
            if u != v and len(adj[u]) < D and len(adj[v]) < D:
                adj[u].add(v)
                adj[v].add(u)
        count['graphs'] += 1
        for _ in range(3):
            v = rnd.randrange(n)
            S, cl = {v}, ('t', len(adj[v]), len(adj[v]))
            now = evaluate(adj, S)
            start(adj, v, now[0])
            first = rnd.random()
            while len(S) < n:
                count['wrong_classes'] += not class_is_true(cl, adj, now[2], now[3])
                B = [x for x in range(n) if x not in S and adj[x] & S]
                v = min(B) if rnd.random() < first else rnd.choice(B)
                inner = tuple(sorted(now[4][u][1:] for u in adj[v] if u in S))
                outer = tuple(sorted(now[4][w][1:] for w in adj[v] if w not in S))
                edges = sum(1 for a in adj[v] for b in adj[v] if a < b and b in adj[a] and not (a in S and b in S))
                met.add((('g', min(cl[1], 2 * D)) if cl[0] == 'g' else cl, len(inner), len(adj[v]), inner, outer, edges))
                after = evaluate(adj, S | {v})
                cl, x = step(adj, S, cl, v, now, after)
                S.add(v)
                now = after
                count['steps'] += 1
                count['violations'] += x < 0
                count['equalities'] += x == 0
print('shift', sys.argv[1], *sys.argv[2:], count)
failed = count['violations'] + count['start_violations'] + count['wrong_classes'] + (count['graphs'] == 0)
if sys.argv[2] == 'random':
    listed = {(cl, c.i, c.d, tuple(sorted(c.inner)), tuple(sorted(c.outer)), len(c.edges))
              for c in configurations(D) for cl in classes(D) if allowed(cl, c, D) is not None}
    print('types of steps (class, i, d, states of the neighbours, number of edges between them): met', len(met),
          '| listed', len(listed), '| met but not listed', len(met - listed))
    failed += len(met - listed)
    part = {t for t in listed if not (t[2] == 3 and t[1] == 1 and t[5] == 1 and t[0][0] == 'g')}
    print('control, list without the types in a class g with i=1, d=3 and one edge: met but not listed', len(met - part))
sys.exit(3 if failed else 0)
