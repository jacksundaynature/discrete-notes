"""Bounded-horizon minimax using explicit reply tuples for each location."""
from functools import lru_cache
from itertools import combinations, product


def solve(k, sizes):
    left = tuple('a%d' % j for j in range(k + 1))
    core = tuple('u%d' % j for j in range(k))
    right = list(core)
    neighbors = {a: set(core) for a in left}
    for u in core:
        neighbors[u] = set(left)
    for j, size in enumerate(sizes):
        for i in range(size):
            b = 'b%d.%d' % (j, i)
            right.append(b)
            neighbors[b] = set(left) - {left[j]}
            for a in neighbors[b]:
                neighbors[a].add(b)
    vertices = frozenset(neighbors)
    active = set(vertices)
    degeneracy = 0
    while active:
        v = min(active, key=lambda x: len(neighbors[x] & active))
        degeneracy = max(degeneracy, len(neighbors[v] & active))
        active.remove(v)
    assert degeneracy == k

    def directions(p, v):
        if p == v:
            return {p}
        paths = [(p,)]
        while paths:
            paths = [path + (w,) for path in paths
                     for w in neighbors[path[-1]] if w not in path]
            choices = {path[1] for path in paths if path[-1] == v}
            if choices:
                return choices
        raise ValueError("disconnected")

    replies = {(p, v): directions(p, v) for p in vertices for v in vertices}

    @lru_cache(None)
    def branches(probes):
        groups = {}
        for v in vertices:
            # A hit forces a singleton, so only misses require further play.
            if v in probes:
                continue
            for word in product(*(replies[p, v] for p in probes)):
                groups.setdefault(word, set()).add(v)
        return {frozenset(g) for g in groups.values() if len(g) >= 2}

    def moves(g):
        return g.union(*(neighbors[v] for v in g))

    def wins(start, probes):
        states = {start}
        for batch in probes:
            states = {moves(g & state) for state in states
                      for g in branches(batch) if len(g & state) >= 2}
        return not states

    @lru_cache(None)
    def force(state, cops, depth):
        if depth == 0:
            return False
        for batch in combinations(sorted(vertices), cops):
            if all(force(moves(g & state), cops, depth - 1)
                   for g in branches(batch) if len(g & state) >= 2):
                return True
        return False

    schedules = [(core,), (core, left[1:]), (left[1:], core, left[:1] + left[2:])]
    s = len(sizes)
    assert wins(vertices, [left])
    assert not force(vertices, k - 1, 3)
    if s < 3:
        assert wins(vertices, schedules[s])
        assert not force(vertices, k, s)
        assert force(vertices, k, s + 1)
        if s == 2:
            # F_1 can reappear in round three.
            assert any('b0.0' in moves(g & moves(f)) for f in branches(left[1:])
                       for g in branches(core) if len(g & moves(f)) >= 2)
        print(k, sizes, k, s + 1)
    else:
        assert not force(vertices, k, 3)
        print(k, sizes, k + 1, 1)


print('k sizes minimum-cops-within-three-rounds first-winning-round')
for k in range(2, 5):
    for s in range(4):
        solve(k, (1,) * s)
for sizes in [(2,), (2, 1), (1, 2, 1)]:
    solve(2, sizes)
