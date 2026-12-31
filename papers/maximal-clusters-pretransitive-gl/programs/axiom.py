"""Exhaust the cutoff valuations in batches of simultaneous truth sets."""
from itertools import product


def graph(k, height):
    root = ('r', 0)
    parents = [('w', i) for i in range(k)]
    limits = [('x', i) for i in range(k)]
    ranks = [(t, i) for t in range(height) for i in range(k)]
    worlds = [root] + parents + limits + ranks
    edges = {root: worlds[1:]}
    for i in range(k):
        edges[parents[i]] = limits + [v for v in ranks if v[1] != i]
        edges[limits[i]] = [v for v in limits + ranks if v[1] != i]
    for t, i in ranks:
        edges[t, i] = [(s, j) for s, j in ranks if s < t and i != j]
    return edges


def diamond(edges, values):
    result = {}
    for u, successors in edges.items():
        bits = 0
        for v in successors:
            bits |= values[v]
        result[u] = bits
    return result


def failures(edges, p, n):
    chain = p
    for _ in range(n - 1):
        step = diamond(edges, chain)
        chain = {u: p[u] & step[u] for u in edges}
    bad = diamond(edges, chain)
    good = {u: p[u] & ~bad[u] for u in edges}
    premise = diamond(edges, p)
    conclusion = diamond(edges, good)
    return {u: premise[u] & ~conclusion[u] for u in edges}


def exhaust(k, h):
    edges = graph(k, h + 5)
    free = [u for u in edges if type(u[0]) is str or u[0] < h]
    count = 2 ** len(free)
    full = (1 << count) - 1
    truth = {}
    for index, u in enumerate(free):
        # A column of the binary enumeration, alternating zero and one runs.
        width = 1 << index
        truth[u] = full // ((1 << width) + 1) << width
    for u in edges:
        if u not in truth:
            truth[u] = truth['x', u[1]]
    counts = []
    for n in range(1, 5):
        any_failure = 0
        for mask in failures(edges, truth, n).values():
            any_failure |= mask
        counts.append(bin(any_failure).count("1"))
    assert counts[1:] == [0, 0, 0]
    # Count by the first marked rank and the unique color there (Section 5).
    later_rows = sum(2 ** (k * d) - 2 ** d for d in range(1, h + 1))
    assert counts[0] == 2 ** (k + 1) * k * later_rows
    print(k, h, count, *counts)


def controls():
    edges = graph(2, 6)
    isolated = {u: int(u[0] == 'x') for u in edges}
    assert failures(edges, isolated, 2)['x', 0] == 1
    shifted = {u: int(u[0] == 'x' or (type(u[0]) is int and u != (0, 1)))
               for u in edges}
    assert failures(edges, shifted, 1)['w', 0] == 1
    # Remove one shortcut. At x_0, the only marked child now
    # starts a marked two-step path to points invisible from x_0.
    edges['x', 0].remove((0, 1))
    marked = {u: int(u in {(2, 1), (1, 0), (0, 1)}) for u in edges}
    assert failures(edges, marked, 2)['x', 0] == 1
    print("Detected failures: isolated limits, n=1, missing shortcut")


if __name__ == '__main__':
    print("k h assignments failures(n=1,2,3,4)")
    for colors, cutoff in product(range(2, 5), range(3)):
        exhaust(colors, cutoff)
    controls()
