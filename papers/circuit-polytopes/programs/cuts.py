"""Check small bond models directly by graph connectivity."""
from itertools import combinations, product
from math import comb


def connected(side, neighbors):
    if not side:
        return False
    seen = side & -side
    frontier = seen
    while frontier:
        bit = frontier & -frontier
        frontier ^= bit
        new = neighbors[bit.bit_length() - 1] & side & ~seen
        seen |= new
        frontier |= new
    return seen == side


def bonds(size, edges):
    neighbors = [0] * size
    for a, b in edges:
        neighbors[a] |= 1 << b
        neighbors[b] |= 1 << a
    full = (1 << size) - 1
    for side in range(2, full + 1, 2):  # root 0 stays outside
        if connected(side, neighbors) and connected(full ^ side, neighbors):
            yield side


# Core 0 = r, 1 = s, 2..4 = a, 5..7 = b. One vertex per path.
clique = list(combinations(range(8), 2))
ends = [(0,)] + list(combinations(range(5, 8), 2))
ends += [(i + 5, j + 2) for i in range(3) for j in range(3) if i != j]
edges = clique.copy()
for v, terminals in enumerate(ends, 8):
    edges.extend((v, w) for w in (1,) + terminals)
assert len(edges) == 57
full_change = set()
total = 0
for cut in bonds(18, edges):
    total += 1
    s = (cut >> 1) & 1
    if (cut >> 8) == 1023 * (1 - s):
        full_change.add((s, cut >> 2 & 63))

triples = {a for a in range(8)}
pairs = {k << i for i in range(3) for k in (0, 1, 8, 9)}
assert full_change == {(1, a) for a in triples | pairs}
print("Core with ten one-edge paths and no short groups:", total, "bonds")
print("Full changes, masks in a1,a2,a3,b1,b2,b3 bit order:",
      sorted(mask for _, mask in full_change))

# Test a single attached path on a clique with both colors present.
# Use vertices 0,1 as fixed color representatives and 2 as the start.
for m in range(1, 9):
    path = [(2, 5)] + [(j, j + 1) for j in range(5, 4 + m)]
    for t in [(3,), (3, 4)]:
        graph = list(combinations(range(5), 2)) + path + [(4 + m, j) for j in t]
        actual = set(bonds(5 + m, graph))
        for colors in product((0, 1), repeat=3):
            core = 2 + sum(c << j for j, c in enumerate(colors, 2))
            options = {cut >> 5 for cut in actual if (cut & 31) == core}
            start = colors[0]
            expected = set()
            for prefix in range(m + 1):
                if prefix < m and all(colors[j - 2] == start for j in t):
                    continue
                bits = sum((start ^ int(i >= prefix)) << i for i in range(m))
                expected.add(bits)
            assert options == expected
        if t == (3,):
            # All four core vertices besides the root have color zero.
            intervals = {cut >> 5 for cut in actual if cut & 31 == 0}
            assert len(intervals) == comb(m + 1, 2)
            assert all(bin(v & ~(v << 1)).count("1") == 1 for v in intervals)
    # A short attachment on the triangle with root 0 and neighbors 0,2.
    # Test the two free choices and the forced choice.
    for v in (0, 1):
        short = set(bonds(4, [(0, 1), (0, 2), (1, 2), (0, 3), (2, 3)]))
        assert {c >> 3 for c in short if c & 7 == 2 + 4*v} == set(range(v + 1))
    unit = [tuple(int(i == j) for i in range(m)) for j in range(m)]
    signed = unit + [tuple(-a for a in row) for row in unit]
    sums = {tuple(a+b for a,b in zip(u,v)) for u in signed for v in signed}
    sums.discard((0,) * m)
    assert len(sums) == 2*m*m
    for t in (1, 2, 3):
        profiles = {tuple(map(sum, zip(*rows))) for rows in product(unit, repeat=t)}
        assert len(profiles) == comb(m+t-1, t)
print("Path lengths 1..8: split colors, intervals, signed pairs and positive sums passed")
# An unsupported island must fail, even with a connected exterior.
assert 2 + (1 << 5) not in set(bonds(7, list(combinations(range(5), 2))
                                    + [(2, 5), (5, 6), (6, 3)]))
print("Control: disconnected island rejected")
