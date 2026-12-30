"""Check the full correspondence with the parent arrays from parents.py."""
from itertools import product
from parents import trees, profile


def encode(t):
    p, kids = profile(t)
    root = t.index(0, 1)
    # Traverse from the root, skipping 1 and its descendants.
    core = {root}
    todo = [root]
    while todo:
        v = todo.pop()
        for u in range(2, len(t)):
            if t[u] == v:
                core.add(u)
                todo.append(u)
    f = {x: x if x in kids else t[x] for x in range(2, len(t)) if x not in core}
    if len(core) > 1:
        b = min(core)
        inc = {b}
        for x in sorted(core):
            if t[x] in inc and t[x] < x:
                inc.add(x)
        new = sorted((inc - {b}) | {root})
        rename = dict(zip(sorted(inc), new))
        graph = {x: set() for x in core}
        for x in core - {root}:
            u, v = x, t[x]
            if u in inc and u != b:
                u, v = rename[u], rename[v]
            graph[u].add(v)
            graph[v].add(u)
        word = [new[0]]
        while len(graph) > 2:
            leaf = min(x for x in graph if len(graph[x]) == 1)
            y, = graph.pop(leaf)
            word.append(y)
            graph[y].remove(leaf)
        for x, y in zip(sorted(core - {p}), word):
            f[x] = b if x == y else y
    return p, tuple(f[x] for x in sorted(f))


def decode(n, p, letters, sink_only=False, last_descent=False):
    v = set(range(2, n+1))
    f = dict(zip(sorted(v - {p}), letters))
    # Propagate basin membership backwards, without tracing individual orbits.
    branches = {x for x in f if x == f[x]}
    reached = {p} if sink_only else branches.copy()
    while True:
        more = {x for x in f if f[x] in reached} - reached
        if not more:
            break
        reached.update(more)
    core = reached if sink_only else v - reached
    parent = [0] * (n+1)
    parent[1] = p
    for x in v - core:
        parent[x] = 1 if x in branches else f[x]
    if len(core) == 1:
        return tuple(parent)
    b = min(core)
    q, *word = [x if f[x] == b else f[x] for x in sorted(core - {p})]
    edges = []
    remaining = core.copy()
    while word:
        leaf = min(remaining.difference(word))
        edges.append((leaf, word.pop(0)))
        remaining.remove(leaf)
    edges.append(tuple(remaining))
    # Orient from q, following increasing paths only until a descent.
    inc = {q}
    todo = [(q, None, None)]
    upper = []
    while todo:
        x, prev, first = todo.pop()
        if x == b:
            root = first
        for u, w in edges:
            if x not in (u, w):
                continue
            y = w if x == u else u
            if y == prev:
                continue
            descent = first
            if x > y and (first is None or last_descent):
                descent = x
            if descent is None:
                inc.add(y)
                upper.append((x, y))
            else:
                parent[y] = x
            todo.append((y, x, descent))
    inverse = dict(zip(sorted(inc), sorted((inc - {root}) | {b})))
    for x, y in upper:
        parent[inverse[y]] = inverse[x]
    parent[root] = 0
    return tuple(parent)


def valid(t):
    if t.count(0) != 2:
        return False
    r = t.index(0, 1)
    for x in range(1, len(t)):
        if t[x] == r and x > r:
            return False
        for _ in range(len(t)-1):
            x = t[x]
            if x == 0:
                break
        else:
            return False
    return True


def main():
    for n in range(3, 8):
        by_code = {}
        for t in trees(n):
            key = encode(t)
            assert key not in by_code
            by_code[key] = t
        count = len(by_code)
        v = range(2, n+1)
        for p in v:
            for letters in product(v, repeat=n-2):
                t = decode(n, p, letters)
                assert valid(t) and t == by_code.pop((p, letters))
                fixed = frozenset(x for x, y in zip(sorted(set(v)-{p}), letters) if x == y)
                assert profile(t) == (p, fixed)
        assert not by_code
        print(n, count, "matched in both directions")
    example = (0, 3, 6, 6, 1, 2, 0, 2, 4, 8)
    assert encode(example) == (3, (5, 4, 6, 2, 5, 4, 8))
    assert decode(9, *encode(example)) == example
    print("example", encode(example))
    assert decode(3, 2, (2,)) == (0, 2, 3, 0)
    assert decode(3, 2, (3,)) == (0, 2, 0, 1)
    assert decode(4, 2, (4, 3)) == (0, 2, 3, 4, 0)
    assert encode((0, 2, 4, 2, 0)) == (2, (2, 2))
    assert not valid(decode(4, 2, (4, 3), sink_only=True))
    print("rejected sink-only decoder on a two-cycle")
    # The transformed path 5 -> 4 -> 3 -> 2 has three descents.
    test = (0, 5, 3, 4, 5, 0)
    key = encode(test)
    assert decode(5, *key) == test
    assert not valid(decode(5, *key, last_descent=True))
    print("rejected last-descent decoder on", key)


if __name__ == "__main__":
    main()
