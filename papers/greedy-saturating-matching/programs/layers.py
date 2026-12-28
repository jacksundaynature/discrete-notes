"""Exact layer tests on at most four coordinates. No symmetry assumption on targets."""
from itertools import combinations, permutations, product
from collections import Counter


def check(condition):
    if not condition:
        raise ValueError("check failed")


def masks(n, size):
    return [sum(1 << i for i in indices) for indices in combinations(range(n), size)]


def match(edges):
    owner = {}

    def augment(i, seen):
        for x in edges[i]:
            if x in seen:
                continue
            seen.add(x)
            if x not in owner or augment(owner[x], seen):
                owner[x] = i
                return True
        return False

    return all(augment(i, set()) for i in sorted(range(len(edges)), key=lambda i: len(edges[i])))


def test(rows, n, depth, relaxed=False):
    # depth = 1 or 2. Enumerate the occupied singleton labels beyond the target.
    units = masks(n, 1)
    pairs = masks(n, 2) if depth == 2 else []
    for target in rows:
        others = [x ^ target for x in rows if x != target]
        for extra in range(1 << n) if pairs and not relaxed else [0]:
            if 1 + n + len(pairs) + bin(extra).count("1") > len(others):
                continue
            edges = [others] + [[x for x in others if not x & i] for i in units]
            edges.extend([x for x in others if x & i] for i in units if extra & i)
            edges.extend([x for x in others if not x & p and (relaxed or not x & ~extra)]
                         for p in pairs)
            if match(edges):
                return True
    return False


def cost(rows, n):
    check(1 <= n <= 4)
    if len(rows) == 1:
        return 0
    if not test(rows, n, 1):
        return 1
    return 2 + int(test(rows, n, 2))


def orbits(n):
    left = set(range(1, 1 << (1 << n)))
    while left:
        key = min(left)
        rows = tuple(x for x in range(1 << n) if key >> x & 1)
        yield rows
        for perm in permutations(range(n)):
            moved = [sum(((x >> i) & 1) << j for i, j in enumerate(perm)) for x in rows]
            for flip in range(1 << n):
                left.discard(sum(1 << (x ^ flip) for x in moved))


classes = {}
for n in range(1, 5):
    classes[n] = [(rows, cost(rows, n)) for rows in orbits(n)]
    counts = Counter(g for _, g in classes[n])
    print("n", n, "orbits", len(classes[n]), "costs 0..3", [counts[i] for i in range(4)])
    if n <= 3:
        check([counts[i] for i in range(4)] == [[1, 1, 0, 0], [1, 3, 1, 0], [1, 12, 8, 0]][n-1])
    check(max(len(c) for c, g in classes[n] if g == 1) == n+1)

for n, m, expected in [(1, 1, 4), (1, 2, 6), (1, 3, 29), (2, 2, 12)]:
    counts = Counter()
    for (a, d), (b, e) in product(classes[n], classes[m]):
        rows = [x + (y << n) for x in a for y in b]
        g = cost(rows, n + m)
        counts[g-d-e] += 1
    print(n, m, "equal", counts[0], "strict", sum(counts.values())-counts[0])
    check(max(counts) == 0 and counts[0] == expected)

cube = list(range(8))
check(test(cube, 3, 2, relaxed=True))
check(not test(cube, 3, 2))
check(cost(range(4), 2) == 2 and cost([0, 1, 2], 2) == 1)
print("Rejected cost 3 on the three-cube despite target-only feasibility.")
