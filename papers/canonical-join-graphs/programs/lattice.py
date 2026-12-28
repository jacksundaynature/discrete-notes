"""Construct the relation, then compute cover labels from the actual lattices."""


def relation(n):
    arrows = set()
    for i in range(n):
        x, y, p, q = (c + str(i) for c in 'xypq')
        right = 'x' + str((i + 1) % n)
        arrows.update([(x, y), (x, right), (y, right), (y, q), (x, q),
                       (p, x), (p, right), (p, y)])
    for side in 'pq':
        v = [side + 'v' + str(i) for i in range(5)]
        colors = dict(zip(v, [0, 2, 1, 2, 1]))
        edges = [(v[i-1], v[i]) for i in range(5)]
        for j in range(1, 5):
            u = side + 'u' + str(j)
            colors[u] = colors[v[j]]
            edges.extend([(u, v[j-1]), (u, v[(j+1) % 5]), (u, side+'0')])
        for i in range(n):
            t = side + str(i)
            colors[t] = 0
            if i:
                edges.extend([(t, v[1]), (t, v[4])])
        for a, b in edges:
            assert colors[a] != colors[b]
            if (colors[a] > colors[b]) == (side == 'p'):
                a, b = b, a
            arrows.add((a, b))
    arrows.add(('p0', 'q2'))
    vertices = sorted({a for pair in arrows for a in pair})
    return vertices, arrows


def test(vertices, arrows):
    rows = {a: {a} for a in vertices}
    cols = {a: {a} for a in vertices}
    for a, b in arrows:
        rows[a].add(b)
        cols[b].add(a)
    for a, b in sorted(arrows):
        if (b, a) in arrows:
            return 'opposite'
    for a, b in sorted(arrows):
        if not any(rows[z] <= rows[a] and cols[z] <= cols[b] for z in vertices):
            return 'unfactored'
    return 'pass'


def covers(generators):
    # Above S the upper covers are precisely S plus a minimal nonempty
    # difference. Compute the least generator for each cover by intersection.
    unions = {0}
    for r in generators:
        unions |= {s | r for s in unions}
    labels = dict.fromkeys(unions, 0)
    indices = {r: 1 << i for i, r in enumerate(generators)}
    assert len(indices) == len(generators)
    count = 0
    for s in unions:
        candidates = {}
        for r in generators:
            diff = r & ~s
            if diff:
                candidates[diff] = candidates.get(diff, r) & r
        minimal = []
        for diff in sorted(candidates):
            if any(m & diff == m for m in minimal):
                continue
            minimal.append(diff)
            least = candidates[diff]
            if least not in indices or least & ~s != diff:
                raise ValueError("cover has no least generator")
            t = s | diff
            assert not (labels[t] & indices[least])
            labels[t] |= indices[least]
            count += 1
    assert len(set(labels.values())) == len(unions)
    return len(unions), count, set(labels.values())


def independent(vertices, edges):
    # Decide each subset once by removing its largest vertex.
    family = {0}
    for i, a in enumerate(vertices):
        blocked = sum(1 << j for j, b in enumerate(vertices[:i])
                      if (a, b) in edges or (b, a) in edges)
        family.update([s | (1 << i) for s in family if not s & blocked])
    return family


for size in range(3, 11):
    names, arcs = relation(size)
    assert len(names) == 4*size+18 and len(arcs) == 12*size+31
    assert test(names, arcs) == 'pass'
    print('n', size, 'vertices', len(names), 'arrows excluding loops', len(arcs), 'OK')

names, arcs = relation(3)
for mode, change, expected in [
        ('delete', (True, False), 'unfactored'),
        ('reverse', (True, True), 'unfactored'),
        ('duplicate direction pair', (False, True), 'opposite')]:
    altered = arcs.copy()
    if change[0]:
        altered.remove(('x0', 'x1'))
    if change[1]:
        altered.add(('x1', 'x0'))
    result = test(names, altered)
    print(mode, result)
    assert result == expected
assert test(range(4), {(0,1), (1,2), (2,3)}) == 'unfactored'
print('directed path rejected')
try:
    covers([3, 5, 6])  # Three two-subsets generate the diamond M3.
except ValueError as error:
    print('diamond rejected:', error)
else:
    raise AssertionError('accepted M3')
family = independent(names, arcs)
for direction in ['rows', 'columns']:
    if direction == 'columns':
        arcs = {(b, a) for a, b in arcs}
    masks = [sum(1 << j for j, b in enumerate(names) if a == b or (a, b) in arcs)
             for a in names]
    elements, count, faces = covers(masks)
    assert faces == family
    edges = sum(bin(s).count('1') == 2 for s in faces)
    print(direction, 'elements', elements, 'covers', count, 'pairs', edges)
    assert elements == 152461 and edges == 368
