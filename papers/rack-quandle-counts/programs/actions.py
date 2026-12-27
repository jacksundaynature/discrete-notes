"""Build graphs, certify actions and count by equivariant maps, without rank formulas."""
from collections import Counter
from itertools import permutations, product
from pathlib import Path

reference = Path(__file__).resolve().parents[1] / 'output' / 'formulas.txt'
expected = [tuple(map(int, line.split()[-2:])) for line in
            reference.read_text().splitlines() if line.startswith('(')]
assert len(expected) == 3


def compose(f, g):
    return tuple(f[x] for x in g)


def generated(gens, seed):
    seen = {seed}
    pending = [seed]
    while pending:
        x = pending.pop()
        for g in gens:
            y = compose(g, x)
            if y not in seen:
                seen.add(y)
                pending.append(y)
    return [seed] + sorted(seen - {seed})


def table(scale):
    # Permutations of the 9 by 9 square.
    a = tuple(9*((x+1) % 9)+y for x, y in product(range(9), repeat=2))
    b = tuple(9*((scale*x) % 9)+(y+1) % 9 for x, y in product(range(9), repeat=2))
    group = generated([a, b], tuple(range(81)))
    assert len(group) == len({g[0] for g in group}) == 81
    index = {g: i for i, g in enumerate(group)}
    mul = [[index[compose(g, h)] for h in group] for g in group]
    return mul, index[a], index[b]


def extend(mul, h, x):
    # Close a known subgroup after adjoining x by left multiplication.
    if x in h:
        return h
    seen = set(h)
    todo = [x]
    while todo:
        y = todo.pop()
        if y in seen:
            continue
        seen.add(y)
        todo.append(mul[x][y])
        todo.extend(mul[z][y] for z in h)
    return frozenset(seen)


def lattice(mul):
    subs = [frozenset([0])]
    known = set(subs)
    for h in subs:
        for x in range(len(mul)):
            k = extend(mul, h, x)
            if k not in known:
                known.add(k)
                subs.append(k)
    return sorted(subs, key=len)


def graph(mul, a, b, t, extra):
    n = len(mul)
    edges = [set() for _ in range(n)]
    action = [row.copy() for row in mul]

    def link(i, j):
        assert i != j and j not in edges[i]
        edges[i].add(j)
        edges[j].add(i)

    def layer(parts):
        start = len(edges)
        owner = {x: start+i for i, part in enumerate(parts) for x in part}
        assert len(owner) == n
        edges.extend(set() for _ in parts)
        for g, row in enumerate(mul):
            for part in parts:
                images = {owner[row[x]] for x in part}
                assert len(images) == 1
                action[g].append(images.pop())
        return list(range(start, len(edges)))

    singles = [(g,) for g in range(n)]
    x, y, leaf, z, w = [layer(singles) for _ in range(5)]
    for g in range(n):
        for h in range(g):
            link(g, h)
        link(g, x[g])
        link(x[g], y[g])
        link(y[g], mul[g][a])
        link(x[g], leaf[g])
        link(g, z[g])
        link(z[g], w[g])
        link(w[g], mul[g][b])
        link(x[g], z[g])
    prev = list(range(n))
    for _ in range(t-6):
        new = layer(singles)
        for i, j in zip(prev, new):
            link(i, j)
        prev = new
    for k, weight in extra:
        parts = sorted({tuple(sorted(row[j] for j in k)) for row in mul})
        prev = parts
        for _ in range(weight):
            new = layer(parts)
            for part, end in zip(prev, new):
                for start in part:
                    link(start, end)
            prev = [(v,) for v in new]

    # The root has maximum degree. Any automorphism fixing it preserves colours.
    assert sum(len(row) == len(edges[0]) for row in edges) == n
    assert len(edges[0]) == max(map(len, edges))
    colour = [int(i == 0) for i in range(len(edges))]
    while True:
        palette = {}
        refined = []
        for i, row in enumerate(edges):
            key = colour[i], tuple(sorted(colour[j] for j in row))
            refined.append(palette.setdefault(key, len(palette)))
        if len(palette) == len(set(colour)):
            break
        colour = refined
    assert len(palette) == len(edges)
    for f in action:
        assert len(set(f)) == len(edges)
        for i, adj in enumerate(edges):
            assert {f[j] for j in adj} == edges[f[i]]
    return action


def count(mul, subs, action):
    total_r = total_q = 0
    for h in subs:
        unseen = set(range(len(action[0])))
        stabs = Counter()
        while unseen:
            i = next(iter(unseen))
            unseen.difference_update(action[g][i] for g in h)
            stabs[frozenset(g for g in h if action[g][i] == i)] += 1
        exact = {}
        for k in subs:
            if not k <= h or any({mul[g][x] for x in k} != {mul[x][g] for x in k}
                                 for g in h):
                continue
            r = q = 1
            for d, times in stabs.items():
                allowed = {x for x in k if all(mul[x][y] == mul[y][x] for y in d)}
                r *= len(allowed)**times
                q *= len(allowed & d)**times
            for j, (s, v) in exact.items():
                if j < k:
                    r -= s
                    q -= v
            assert r >= q >= 0
            exact[k] = r, q
        total_r += exact[h][0]
        total_q += exact[h][1]
    return total_r, total_q


def check_group(scale):
    mul, a, b = table(scale)
    subs = lattice(mul)
    print('scale', scale, 'subgroups', sorted(Counter(map(len, subs)).items()))
    assert len(subs) == 23
    cube_a = mul[a][mul[a][a]]
    cube_b = mul[b][mul[b][b]]
    lines = [extend(mul, frozenset([0]), i) for i in
             [cube_a, mul[cube_a][cube_b], mul[cube_a][mul[cube_b][cube_b]], cube_b]]
    assert set(lines) == {s for s in subs if len(s) == 3}

    def evaluate(t, extra):
        action = graph(mul, a, b, t, extra)
        return len(action[0]), count(mul, subs, action)

    for i, m in enumerate([(1, 0, 0, 0), (1, 2, 3, 4), (1, 2, 2, 5)]):
        for profile in sorted(set(permutations(m))):
            size, pair = evaluate(6, list(zip(lines, profile)))
            assert size == 486 + 27*sum(m) and pair == expected[i]
        print('order', size, 'profiles', len(set(permutations(m))), 'matched', m)
    for t in (6, 7):
        size, pair = evaluate(t, [])
        assert pair[1] == 1
        print('regular only', t, 'valuation', valuation(pair[0]))
        assert valuation(pair[0]) == 2*t+1
    k = extend(mul, lines[-1], a)
    assert len(k) == 27
    fixed = subs[-1]
    return [evaluate(6, extra)[1] for extra in (
        [(k, 1)], [(fixed, 2)], [(fixed, 1), (lines[0], 1)], [(fixed, 1), (k, 1)]
    )]


def valuation(x):
    n = 0
    while x and x % 3 == 0:
        n += 1
        x //= 3
    return n


def paths(n):
    edges = {frozenset([i, i+1]) for i in range(n-1)}
    group = [f for f in permutations(range(n))
             if {frozenset(f[j] for j in e) for e in edges} == edges]
    r = q = 0
    for rows in product(group, repeat=n):
        if all(f[g[w]] == rows[f[v]][f[w]]
               for f in rows for v, g in enumerate(rows) for w in range(n)):
            r += 1
            q += all(f[i] == i for i, f in enumerate(rows))
    return r, q


abelian = check_group(1)
twisted = check_group(4)
assert expected[1][0] != expected[2][0] and expected[1][1] != expected[2][1]
assert abelian[0][1] == twisted[0][1] == 19683
gap = abelian[0][0] - twisted[0][0]
assert gap == 15230274263568
print('index three: rack gap', gap, 'common quandle', twisted[0][1])
assert abelian[1][0] > twisted[1][0]
assert (abelian[1][1], twisted[1][1]) == (6561, 2673)
print('two fixed points: quandle counts', abelian[1][1], twisted[1][1])
assert abelian[2][1] == twisted[2][1] and abelian[2][0] > twisted[2][0]
assert abelian[3][1] > twisted[3][1] and abelian[3][0] > twisted[3][0]
print('one fixed point: quandle equality for a line, strict inequality for index three')
pairs = [paths(n) for n in range(4, 7)]
assert pairs == [(4, 1), (8, 2), (8, 1)]
print('paths 4 through 6', pairs)
