"""Exact finite tests for the corona threshold. Python 3.9+, standard library."""
from itertools import combinations, product


def distances(n, edges):
    # Successive Boolean powers of adjacency with loops give closed balls.
    balls = [1 << i for i in range(n)]
    for u, v in edges:
        balls[u] |= 1 << v
        balls[v] |= 1 << u
    rows = []
    for i in range(n):
        row = [None] * n
        reached = 0
        frontier = 1 << i
        radius = 0
        while frontier:
            following = 0
            while frontier:
                bit = frontier & -frontier
                frontier -= bit
                v = bit.bit_length() - 1
                row[v] = radius
                reached |= bit
                following |= balls[v]
            frontier = following & ~reached
            radius += 1
        if None in row:
            return None
        rows.append(row)
    return rows


def direct(n, edges, t, internal):
    # Each outside pair requires an endpoint or a bisector in the chosen set.
    corona = list(edges)
    for i in range(n):
        start = n + i * t
        corona.extend((i, start + j) for j in range(t))
        corona.extend((start + x, start + y) for x, y in internal)
    size = n * (t + 1)
    dist = distances(size, corona)
    needs = set()
    for i, j in combinations(range(size), 2):
        mask = (1 << i) | (1 << j)
        for w, row in enumerate(dist):
            if row[i] == row[j]:
                mask |= 1 << w
        needs.add(mask)
    minimal = []
    for mask in sorted(needs, key=lambda value: bin(value).count("1")):
        if all(mask & small != small for small in minimal):
            minimal.append(mask)

    def minimum(rest, limit):
        # Return the minimum capped at limit. Disjoint demands give a lower bound.
        if not rest:
            return 0
        packed = count = 0
        for mask in rest:
            if not packed & mask:
                packed |= mask
                count += 1
                if count >= limit:
                    return limit
        choices = rest[0]
        while choices:
            bit = choices & -choices
            choices -= bit
            tail = [m for m in rest if not m & bit]
            limit = min(limit, 1 + minimum(tail, limit - 1))
            if limit == count:
                break
        return limit

    return minimum(minimal, size)


def relations(dist):
    n = len(dist)
    empty, bad = [], []
    for i in range(n):
        diffs = [{row[i] - row[j] for row in dist} for j in range(n)]
        empty.append({j for j in range(n) if 0 not in diffs[j]})
        bad.append({j for j in range(n) if j != i and 1 not in diffs[j]})
    return empty, bad


def profile(empty, bad, weights):
    # Enumerate independent supports. Positive scores allow taking whole classes.
    vertices = range(len(weights))
    independent = []
    for size in range(len(weights) + 1):
        for group in combinations(vertices, size):
            if all(empty[i].isdisjoint(group) for i in group):
                independent.append((set(group), sum(weights[i] for i in group)))
    p = max(weight for _, weight in independent)
    best = [-1] * (p + 1)
    for b, score in independent:
        forbidden = b.union(*(bad[i] for i in b))
        for a, weight in independent:
            if forbidden.isdisjoint(a):
                best[weight] = max(best[weight], score)
    maxima = [a for a, weight in independent if weight == p]
    return best, maxima


def parameters(best):
    p = len(best) - 1
    r = max(j + b for j, b in enumerate(best) if b >= 0) - p
    start = max([1] + [(b - best[p] + p - j - 1) // (p - j)
                       for j, b in enumerate(best[:p]) if b >= 0])
    return p, r, start


def dimension(n, best, t):
    return n * (t + 1) - max(j * t + b for j, b in enumerate(best) if b >= 0)


def small():
    graphs = tests = 0
    for n in range(2, 6):
        possible = list(combinations(range(n), 2))
        for flags in product((False, True), repeat=len(possible)):
            edges = [e for e, flag in zip(possible, flags) if flag]
            dist = distances(n, edges)
            if dist is None:
                continue
            graphs += 1
            best, _ = profile(*relations(dist), [1] * n)
            p, r, start = parameters(best)
            bound = min(p, r + 1)
            assert start <= bound
            if bound >= 3:
                assert (start == bound) == (best[p] == 0 and best[p-1] == bound)
            for t, internal in [(1, []), (2, []), (2, [(0, 1)])]:
                actual = direct(n, edges, t, internal)
                assert actual == dimension(n, best, t)
                assert (actual == (n-p)*t + n-best[p]) == (t >= start)
                tests += 1
    print("Connected labeled bases of orders 2..5:", graphs, "direct tests:", tests)


def first():
    count = direct_count = failures = 0
    for s, d in product(range(2, 7), repeat=2):
        n = 2*s + d
        c = set(range(1, s+1))
        core = set(range(s+1, s+d+1))
        f = set(range(s+d+1, n))
        edges = list(combinations(sorted(c | {0}), 2))
        edges += list(combinations(sorted(core | {0}), 2)) + list(product(core, f))
        empty, bad = relations(distances(n, edges))
        assert all(empty[i] == (f if i in c else c if i in f else set()) for i in range(n))
        assert all(0 in bad[i] for i in f)
        assert all(bad[i] <= c for i in c)
        count += 1
        if s > 4 or d > 3:
            continue
        best, maxima = profile(empty, bad, [1]*n)
        p = s+d+1
        assert maxima == [c | core | {0}]
        assert parameters(best) == (p, s-1, s)
        assert best[p-1:] == [s, 0]
        for t in sorted({s-1, s} | ({3, 4} if s == d == 2 else set())):
            for internal in [[], list(combinations(range(t), 2))]:
                actual = direct(n, edges, t, internal)
                line = (s-1)*t + n
                assert actual == dimension(n, best, t) == min(line, s*t+s+d)
                direct_count += 1
                if t == s-1:
                    assert actual == line - 1
                    failures += 1
    print("Clique family: distance tests", count, "direct tests", direct_count)
    print("Control: early equality rejected in", failures, "direct tests")


def second():
    edges = [(i, i+1) for i in range(8)] + [(9, 2), (9, 3), (10, 6), (10, 7),
                                            (11, 6), (11, 8)]
    empty, bad = relations(distances(12, edges))
    print("Index / empty / forbidden direction")
    for i in range(12):
        print(i, sorted(empty[i]), sorted(bad[i]))
    a, b, m = {0, 2, 4, 6, 8}, {1, 3, 5, 7, 10, 11}, {0, 5, 8}
    assert all(bad[i].isdisjoint(a) for i in b)
    assert all(bad[i] & m for i in set(range(12)) - m)
    reversed_bad = [{j for j in range(12) if i in bad[j]} for i in range(12)]
    reversed_best, _ = profile(empty, reversed_bad, [5, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1])
    assert reversed_best[10] == 3
    print("Control: reversing the test gives q=3 instead of 0 at p=10, s=9")
    assert all(empty[i].isdisjoint(group) for group in (a, b, m) for i in group)
    assert all(j in empty[i] for i, j in [(1, 2), (3, 4), (5, 9), (6, 11), (7, 8)])
    assert all(j in empty[i] for i, j in combinations([0, 7, 9], 2))
    count = 0
    for s in range(9, 18):
        for p in range(s+1, 21):
            weights = [p-5, 1, 1, s-8, 1, 4, 1, 1, 1, 1, 1, 1]
            labels = [i for i, w in enumerate(weights) for _ in range(w)]
            expanded = [(x, y) for i, j in edges for x, u in enumerate(labels)
                        for y, v in enumerate(labels) if u == i and v == j]
            full_e, full_d = relations(distances(len(labels), expanded))
            for x, i in enumerate(labels):
                for y, j in enumerate(labels):
                    assert (y in full_e[x]) == (j in empty[i])
                    assert (y in full_d[x]) == (x != y and (i == j or j in bad[i]))
            best, maxima = profile(empty, bad, weights)
            assert maxima == [m] and parameters(best) == (p, s-1, s)
            assert best[p-1:] == [s, 0]
            for t in range(1, s+3):
                assert dimension(p+s, best, t) == s*t+p+s-max(0, s-t)
            count += 1
    print("Expanded graphs and weighted optimizations:", count)
    edges.remove((11, 8))
    assert 8 in relations(distances(12, edges))[1][10]
    print("Control: deleting edge 11-8 destroys the directed witness for 10 to 8")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions.")
    small()
    first()
    second()
