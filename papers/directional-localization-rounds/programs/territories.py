"""Check evasion by intersecting the targets of the actual replies."""
from itertools import combinations
from math import comb


def check(k, sizes):
    left = range(k + 1)
    core = range(k + 1, 2 * k + 1)
    right = list(core)
    omitted = {}
    for i, count in enumerate(sizes):
        for _ in range(count):
            b = k + 1 + len(right)
            right.append(b)
            omitted[b] = i
    vertices = range(k + 1 + len(right))
    adj = [set() for _ in vertices]
    for b in right:
        for a in left:
            if omitted.get(b) != a:
                adj[a].add(b)
                adj[b].add(a)

    # For each possible target, relax edges until distances stop changing.
    cone = [{} for _ in vertices]
    for target in vertices:
        d = [len(vertices)] * len(vertices)
        d[target] = 0
        while True:
            new = [min(d[v], 1 + min(d[w] for w in adj[v])) for v in vertices]
            if new == d:
                break
            d = new
        assert max(d) < len(vertices)
        for p in vertices:
            for w in adj[p]:
                if d[p] == d[w] + 1:
                    cone[p][w] = cone[p].get(w, 0) | (1 << target)

    def mask(items):
        return sum(1 << v for v in items)

    full = mask(vertices)
    states = [mask(left) | mask(adj[h]) for h in left]
    closed = [mask(adj[v]) | (1 << v) for v in vertices]

    def restores(room):
        if room & (room - 1) == 0:
            return False
        reach = 0
        while room:
            bit = room & -room
            reach |= closed[bit.bit_length() - 1]
            room ^= bit
        return any(reach & state == state for state in states)

    # Try every possible ambiguous transcript for the exceptional probe set.
    def ambiguous(room, probes):
        pools = {room}
        for p in probes:
            pools = {m & c for m in pools for c in cone[p].values()
                     if bin(m & c).count("1") >= 2}
        return pools

    assert not ambiguous(full, left), "control: probing the whole left side"
    bad = []
    for h in left:
        if not any(restores(m) for m in ambiguous(states[h], core)):
            bad.append(h)
    expected = {0: list(left), 1: list(left), 2: [0, 1]}.get(len(sizes), [])
    assert bad == expected
    for h in left:
        answer = states[h]
        for p in core:
            answer &= cone[p][h]
        if len(sizes) >= 3:
            assert restores(answer)
    # The ordinary response does not depend on the old state.
    for cops in (k - 1, k):
        count = 0
        for probes in combinations(vertices, cops):
            if probes != tuple(core):
                u = next(v for v in core if v not in probes)
                forbidden = {omitted.get(v, v) for v in probes}
                a = next(i for i in left if i not in forbidden)
                answer = full
                for p in probes:
                    answer &= cone[p][u if p in left else a]
                assert answer & mask([a, u]) == mask([a, u])
                for state in states:
                    assert restores(answer & state)
            count += len(states)
        assert count == (k + 1) * comb(len(vertices), cops)
        print(k, sizes, len(vertices), cops, count, len(bad) if cops == k else 0, 'A resolves')



print('k sizes n cops cases failed-invariant control')
for k in range(2, 7):
    check(k, ())
    check(k, (1,))
    check(k, (1, 1))
    check(k, (1, 1, 1))
    if k > 2:
        check(k, (1,) * (k + 1))
    if k <= 4:
        check(k, (2,) * (k + 1))
check(3, (1, 2, 3))
