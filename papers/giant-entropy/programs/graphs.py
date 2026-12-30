"""Exhaustive small graph checks with exact arithmetic."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb

# Hub 0 has neighbors 1,2. The ten other edges are independent.
pairs = list(combinations(range(1, 6), 2))
p = F(1, 3)
observed = Counter()
predicted = Counter()
bad_parent = bad_degree = bad_green = bad_pgf = 0
pgf_actual = Counter()
pgf_predicted = Counter()
rows = 0

for mask in range(1 << len(pairs)):
    edges = [(0, 1), (0, 2)] + [e for i, e in enumerate(pairs) if mask >> i & 1]
    prob = p**(len(edges)-2) * (1-p)**(12-len(edges))
    adj = [set() for _ in range(6)]
    for x, y in edges:
        adj[x].add(y)
        adj[y].add(x)

    # Enumerate all simple paths from 0 and retain the shortest ones.
    paths = [[] for _ in adj]
    def visit(path):
        v = path[-1]
        paths[v].append(path)
        for u in adj[v].difference(path):
            visit(path + (u,))
    visit((0,))
    dist = [min(map(len, a), default=100)-1 for a in paths]
    shortest = [[b for b in a if len(b) == r+1] for a, r in zip(paths, dist)]

    for r in range(1, 5):
        layer = Counter(len(shortest[v]) for v in range(6) if dist[v] == r)
        unseen = sum(d > r for d in dist)
        for z in (F(0), F(1, 2), F(1)):
            # G at the next layer times the graph size.
            pgf_actual[r, z] += prob * sum(z**len(shortest[v]) if dist[v] == r+1 else 1
                                           for v in range(6) if dist[v] > r)
            value = prob * unseen
            for m, count in layer.items():
                value *= (1-p+p*z**m)**count
            pgf_predicted[r, z] += value
            if z == F(1, 2):
                bad_pgf += int(value != prob*unseen*(1-p+p*z)**sum(layer.values()))
        if unseen and sum(layer.values()) >= 2:
            predicted[r] += (prob * unseen * sum(comb(t, 2) for t in layer.values())
                             * p**2 * (1-p)**(unseen + sum(layer.values()) - 3))
        for v in range(1, 6):
            if dist[v] != r+1:
                continue
            steps = Counter(path[-2] for path in shortest[v])
            assert steps == Counter({u: len(shortest[u]) for u in adj[v] if dist[u] == r})
            split = len(steps) == 2 and len(set(steps.values())) == 1
            exact = split and len(adj[v]) == 2
            if exact:
                observed[r] += prob
            bad_parent += int(len(steps) == 2 and not split)
            bad_degree += int(split and not exact)

    # Solve the Dirichlet problem at z=6, above every adjacency norm here.
    # A principal minor ratio gives the diagonal inverse after each deletion.
    def det(vertices):
        if not vertices:
            return 1
        v = vertices[0]
        rest = vertices[1:]
        value = 6 * det(rest)
        for i, u in enumerate(rest):
            if u in adj[v]:
                value += (-1)**i * minor(rest, (v,) + rest[:i] + rest[i+1:])
        return value
    def minor(rr, cc):
        if not rr:
            return 1
        return sum((-1)**i * (6 if rr[0] == u else -int(u in adj[rr[0]]))
                   * minor(rr[1:], cc[:i]+cc[i+1:]) for i, u in enumerate(cc))
    vertices = tuple(range(1, 6))
    den = det(vertices)
    assert den > 0
    values = [F(1)]
    for v in vertices:
        # In the product the intermediate principal minors cancel.
        total = F(0)
        for path in paths[v]:
            left = tuple(u for u in vertices if u not in path)
            total += F(det(left), den)
        values.append(total)
    for v in vertices:
        rows += 1
        rhs = sum(values[u] for u in adj[v])
        assert 6*values[v] == rhs
        bad_green += int(6*sum(F(1, 6**(len(path)-1)) for path in paths[v]) != rhs)

assert observed == predicted
assert pgf_actual == pgf_predicted
assert min(bad_parent, bad_degree, bad_green, bad_pgf) > 0
print("graphs", 1 << len(pairs), "Dirichlet rows", rows)
print("layer generating functions matched at 0, 1/2, 1 for four updates")
print("expected degree-two equal splits by distance, exact")
for r in range(1, 5):
    print(r+1, observed[r], predicted[r])
print("rejected controls, number of disagreements")
print("replace each parent count by one in generating function", bad_pgf)
print("ignore multiplicities", bad_parent)
print("allow extra neighbors", bad_degree)
print("omit closed walks", bad_green)
