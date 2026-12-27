"""Three colors. Compare labeled search with search on sorted twin bags."""
from collections import Counter, deque
from itertools import combinations, permutations, product


def distances(states, edges, canonical):
    dist = {x: 0 for x in states if all(x[i] != x[j] for i, j in edges)}
    queue = deque(dist)
    while queue:
        x = queue.popleft()
        for i, j in edges:
            if x[i] == x[j]:
                continue
            y = list(x)
            y[i], y[j] = y[j], y[i]
            z = canonical(y)
            if z not in dist:
                dist[z] = dist[x] + 1
                queue.append(z)
    return dist


def quotient(n, edges):
    neighbors = [set() for _ in range(n)]
    for i, j in edges:
        neighbors[i].add(j)
        neighbors[j].add(i)
    for size in range(n + 1):
        for cover in combinations(range(n), size):
            if all(i in cover or j in cover for i, j in edges):
                groups = {}
                for v in range(n):
                    if v not in cover:
                        groups.setdefault(tuple(sorted(neighbors[v])), []).append(v)
                return list(groups.values())


def forest_test(n, edges, bags, states, raw):
    groups = bags + [(i,) for i in range(n) if all(i not in b for b in bags)]
    at = {v: i for i, group in enumerate(groups) for v in group}
    links = [set() for _ in groups]
    for u, v in edges:
        links[at[u]].add(at[v])
        links[at[v]].add(at[u])
    pieces = [list(b) for b in groups]
    cuts, roots = [], []
    remaining = set(range(len(groups)))
    while remaining:
        leaf = next((i for i in remaining if len(links[i]) <= 1), None)
        if leaf is None:
            return Counter()
        remaining.remove(leaf)
        if links[leaf]:
            j = next(iter(links[leaf]))
            links[j].remove(leaf)
            cuts.append(tuple(pieces[leaf]))
            pieces[j].extend(pieces[leaf])
        else:
            roots.append(pieces[leaf])

    def signature(x, parts):
        return tuple(sum(x[j] == a for j in p) for p in parts for a in range(3))

    targets = {}
    for x, d in raw.items():
        if d == 0:
            targets.setdefault(signature(x, roots), set()).add(signature(x, cuts))
    totals = Counter()
    for x in states:
        s = signature(x, cuts)
        candidates = targets.get(signature(x, roots), ())
        lb = min((sum(abs(i-j) for i, j in zip(s, t))//2 for t in candidates), default=-1)
        assert raw.get(x, -1) == lb
        totals[lb] += 1
    return totals


def compare(n, edges):
    bags = quotient(n, edges)

    def canonical(x):
        y = list(x)
        for bag in bags:
            for i, c in zip(bag, sorted(x[j] for j in bag)):
                y[i] = c
        return tuple(y)

    states = list(product(range(3), repeat=n))
    raw = distances(states, edges, tuple)
    small = distances({canonical(x) for x in states}, edges, canonical)
    result = Counter()
    for x in states:
        assert raw.get(x) == small.get(canonical(x))
        result[raw.get(x, -1)] += 1
    return result, forest_test(n, edges, bags, states, raw)


def relaxed(start, edges, k, cap):
    # One signed count vector per exterior vertex, with no availability test.
    initial = start[:k] + tuple(int(c == a) for a in start[k:] for c in range(3))
    level = {initial}
    for d in range(cap + 1):
        nxt = set()
        for x in level:
            if min(x) >= 0:
                y = x[:k] + tuple(x[i:i+3].index(1) for i in range(k, len(x), 3))
                if all(y[i] != y[j] for i, j in edges):
                    return d
            for i, j in edges:
                if j < k:
                    z = list(x)
                    z[i], z[j] = z[j], z[i]
                    nxt.add(tuple(z))
                else:
                    base = k + 3*(j-k)
                    for a in range(3):
                        z = list(x)
                        z[base + x[i]] += 1
                        z[base + a] -= 1
                        z[i] = a
                        nxt.add(tuple(z))
        level = nxt


def cut_table(start, edges):
    best = {}
    for y in set(permutations(start)):
        if any(y[u] == y[v] for u, v in edges):
            continue
        leaves = sum(a != b for a, b in zip(start[2:], y[2:]))
        left = (0, 2, 3, 4)
        cut = sum(max(0, sum((start[i] == c) - (y[i] == c) for i in left))
                  for c in range(3))
        key = y[:2]
        best[key] = min(best.get(key, (100,)), (leaves + cut, leaves, cut))
    return [best[key] for key in sorted(best)]


def witness(start, edges, moves):
    x = list(start)
    for i, j in moves:
        assert (i, j) in edges
        x[i], x[j] = x[j], x[i]
    assert all(x[i] != x[j] for i, j in edges)
    return tuple(x)


def main():
    totals = Counter()
    forest = Counter()
    for n in range(2, 6):
        pairs = list(combinations(range(n), 2))
        for mask in range(1 << len(pairs)):
            edges = [e for i, e in enumerate(pairs) if mask >> i & 1]
            all_counts, forest_counts = compare(n, edges)
            totals.update(all_counts)
            forest.update(forest_counts)
    print("All graphs n=2..5, q=3, labeled and quotient distances agree")
    print("instances", sum(totals.values()), "distance counts (-1 unreachable)", sorted(totals.items()))
    assert (sum(totals.values()), totals[-1], totals[2]) == (254250, 118296, 27108)
    print("Forest refinement", sum(forest.values()), "cut counts", sorted(forest.items()))
    assert [forest[i] for i in range(-1, 5)] == [21468, 25428, 36840, 7560, 3240, 360]

    first = [(0,1), (0,3), (0,4), (1,3), (1,4), (2,3)]
    a = (0,0,1,2,2)
    assert relaxed(a, first, 3, 2) == 2
    assert distances(set(permutations(a)), first, tuple)[a] == 3
    print("Signed relaxation 2, real 3, endpoint", witness(a, first, [(0,3),(2,3),(0,3)]))
    second = [(0,1), (0,2), (0,3), (0,4), (1,5), (1,6), (1,7)]
    b = (2,2,2,1,1,1,1,0)
    table = cut_table(b, second)
    assert table == [(6,4,2), (3,2,1), (4,3,1), (4,3,1), (4,3,1), (4,3,1)]
    assert distances(set(permutations(b)), second, tuple)[b] == 4
    print("Cut table (total, leaves, middle)", table)
    print("Cut minimum 3, real 4, endpoint", witness(b, second, [(0,3),(0,1),(0,4),(1,7)]))
    star = [(0,i) for i in range(1,6)]
    assert (0,0,1,1,2,2) not in distances(product(range(3), repeat=6), star, tuple)
    print("Negative controls passed: budgets 2 and 3 fail, doubled-color star infeasible")


if __name__ == "__main__":
    main()
