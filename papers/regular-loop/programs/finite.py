"""Exact finite checks of the expansion and of the cylinder inversion."""
from fractions import Fraction as F
from itertools import combinations, product


def graphs(d):
    edges = list(combinations(range(6), 2))
    for chosen in combinations(edges, 3*d):
        adj = [set() for _ in range(6)]
        for x, y in chosen:
            adj[x].add(y)
            adj[y].add(x)
        if any(len(row) != d for row in adj):
            continue
        seen = {0}
        for _ in range(5):
            seen.update(set().union(*(adj[x] for x in list(seen))))
        if len(seen) == 6:
            yield adj


def green(adj, energy):
    n = len(adj)
    rows = [[energy * (i == j) - (j in adj[i]) for j in range(n)]
            + [F(i == 0)] for i in range(n)]
    for i in range(n):
        pivot = rows[i][i]
        rows[i] = [z / pivot for z in rows[i]]
        for k in range(n):
            if i != k:
                c = rows[k][i]
                rows[k] = [x - c*y for x, y in zip(rows[k], rows[i])]
    return [row[-1] for row in rows]


def verify(adj, compare=False):
    d = len(adj[0])
    q = d - 1
    s = F(1, 2*q)
    energy = 1/s + q*s
    g = green(adj, energy)
    sigma = 1/g[0]
    h = [z/g[0] for z in g]
    assert min(h) > 0 and sigma > q - F(1, q)
    for x, row in enumerate(adj):
        total = sum(h[y]/(energy*h[x]) for y in row)
        assert total + (sigma/energy if x == 0 else 0) == 1
    # Count walks from the mark using their last directed edge.
    frontier = {(-1, 0): 1}
    sums = [0]*len(adj)
    for k in range(111):
        nxt = {}
        for (u, x), count in frontier.items():
            sums[x] += count * (2*q)**(110-k)
            for y in adj[x] - {u}:
                nxt[x, y] = nxt.get((x, y), 0) + count
        frontier = nxt
    tail = F(d, q * 2**110)
    for x, z in enumerate(g):
        assert 0 <= (1/s-s)*z - F(sums[x], (2*q)**110) <= tail
    assert abs(1 - (1/s-s)*g[0]) > tail  # No positive returns would fail.
    if compare:
        def entries(weight, vector):
            edges = [vector[y]/(energy*vector[x])
                     for x, row in enumerate(adj) for y in sorted(row)]
            return [weight] + vector + edges

        exact = entries(sigma, h)
        approx = entries((1/s-s)*(2*q)**110/sums[0],
                         [F(z, sums[0]) for z in sums])
        error = max(abs(x-y) for x, y in zip(exact, approx))
        units = -((-error * 10**36) // 1)
        assert units == {8:424, 6:457}[len(adj)]
        assert h[min(adj[0])] != s
        assert energy != sigma + F(1,100) + sum(h[i] for i in adj[0])
        return sigma, h, len(exact), units
    return sigma, h


def boundary():
    a = F(1, 4)
    ends = [(0,0,0), (0,0,1), (1,1,0), (2,0,1)]
    weights = [16, 4, 4, 1]
    def kernel(path, end):
        common = 0
        for x, y in zip(path, end):
            if x != y:
                break
            common += 1
        return a**(len(path)-2*common)
    def value(path):
        return sum(w*kernel(path, end) for end, w in zip(ends, weights))/sum(weights)
    tested = 0
    for k in range(1, 4):
        for path in product(range(3), *([range(2)]*(k-1))):
            mass = F(sum(w for end, w in zip(ends, weights) if end[:k] == path),
                     sum(weights))
            difference = value(path) - a*value(path[:-1])
            assert a**(k-1)*difference/(1/a-a) == mass
            if mass and k > 1:
                assert difference/(1/a-a) != mass
            tested += 1
    print("cylinders:", tested, "missing depth factor rejected")


for degree in range(2, 6):
    count = 0
    for graph in graphs(degree):
        verify(graph)
        count += 1
    print("degree", degree, "connected labelled graphs on six vertices:", count)
    assert count == {2:60, 3:70, 4:15, 5:1}[degree]

cube = [{x ^ bit for bit in (1, 2, 4)} for x in range(8)]
bipartite = [{y for y in range(6) if (x < 3) != (y < 3)} for x in range(6)]
cube_result = verify(cube, compare=True)
assert cube_result[:2] == (F(385,106), [F(x,159) for x in [159,46,46,24,46,24,24,16]])
part_result = verify(bipartite, compare=True)
assert part_result[:2] == (F(135,38), [F(x,19) for x in [19,4,4,6,6,6]])
for result in (cube_result, part_result):
    print("comparisons:", result[2], "maximum error in units of 1e-36 rounded up:", result[3])
print("cube and K3,3 exact vectors verified; zero-return control rejected")
boundary()
