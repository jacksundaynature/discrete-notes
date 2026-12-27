"""Direct square scans for every labeled simple graph of orders 1 to 6."""
from itertools import combinations


def squares(vertices):
    for i, j in combinations(vertices, 2):
        for a in range(1 << len(vertices)):
            if a & (i | j) == 0:
                yield ((i, a), (j, a), (i, a | j), (j, a | i))


def rounds(seeds, faces):
    known = set(seeds)
    counts = [len(known)]
    while True:
        added = set()
        for p, q, r, s in faces:
            if p in known and q in known:
                added.update((r, s))
            if r in known and s in known:
                added.update((p, q))
        added.difference_update(known)
        if not added:
            return counts
        counts.append(len(added))
        known.update(added)


def cotree_time(graph, vertices):
    if len(vertices) == 1:
        return 0
    for joined in (False, True):
        parts = []
        unseen = set(vertices)
        while unseen:
            part = {unseen.pop()}
            stack = list(part)
            while stack:
                v = stack.pop()
                neighbors = {w for w in unseen if bool(graph[v] & w) != joined}
                part.update(neighbors)
                stack.extend(neighbors)
                unseen -= neighbors
            parts.append(part)
        if len(parts) > 1:
            times = [cotree_time(graph, part) for part in parts]
            if None in times:
                return None
            return len(vertices) - 1 + max(times)
    return None


def alternating(graph, vertices):
    # Remove an isolated or universal vertex, forcing the opposite type next.
    remaining = set(vertices)
    need = None
    while len(remaining) > 1:
        for v in sorted(remaining):
            neighbors = graph[v] & sum(remaining)
            if neighbors == 0 and need in (None, False):
                need = True
                break
            if neighbors == sum(remaining) - v and need in (None, True):
                need = False
                break
        else:
            return False
        remaining.remove(v)
    return True


def exhaustive(n):
    vertices = [1 << k for k in range(n)]
    pairs = list(combinations(vertices, 2))
    faces = list(squares(vertices))
    total = n * 2 ** (n - 1)
    full = slow = fast = 0
    for bits in range(1 << len(pairs)):
        graph = dict.fromkeys(vertices, 0)
        for k, (v, w) in enumerate(pairs):
            if bits & (1 << k):
                graph[v] |= w
                graph[w] |= v
        counts = rounds(graph.items(), faces)
        predicted = cotree_time(graph, vertices)
        if sum(counts) < total:
            assert predicted is None
            continue
        full += 1
        t = len(counts) - 1
        assert t == predicted
        assert (t == n - 1) == (bits in (0, (1 << len(pairs)) - 1))
        assert (t == len(pairs)) == alternating(graph, vertices)
        fast += t == n - 1
        slow += t == len(pairs)
    print(n, 1 << len(pairs), full, fast, slow)


def reject(label, actual, false_prediction):
    if actual == false_prediction:
        raise AssertionError(label)
    print(label, "rejected", false_prediction, "observed", actual)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print("n labeled generating fastest slowest")
    for order in range(1, 7):
        exhaustive(order)
    p4 = rounds(
        zip([1, 2, 4, 8], [2, 5, 10, 4]), list(squares([1, 2, 4, 8])))
    reject("P4 generates, edge count", sum(p4), 32)
    mixed = rounds([(1, 0), (2, 1)], list(squares([1, 2])))
    reject("mixed pair generates, edge count", sum(mixed), 4)
    faces3 = list(squares([1, 2, 4]))
    empty = rounds([(1, 0), (2, 0), (4, 0)], faces3)
    reject("reuse additions immediately, time", len(empty) - 1, 1)
    reject("unreduced union, time", len(empty) - 1, 3)
    example = rounds([(1, 2), (2, 1), (4, 0)], faces3)
    reject("distance alone, time", len(example) - 1, 2)
    assert p4 == [4] and mixed == [2] and empty == [3, 6, 3]
    assert example == [3, 2, 4, 3]
    print("K2 plus singleton, new edges per round", example)
