"""Verify certificates and construct a separate census of marked trees."""
from collections import Counter
from pathlib import Path


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def signature(parents, values, h):
    n = len(values)
    require(sorted(values) == list(range(n)), 'labels')
    require(len(parents) == n and parents[0] == -1, 'root')
    children = [[] for _ in values]
    depths = [0] * n
    diff = []
    for v in range(1, n):
        p = parents[v]
        require(0 <= p < v, 'parent')
        depths[v] = depths[p] + 1
        children[p].append(v)
        diff.append(abs(values[v] - values[p]))
    require(sorted(diff) == list(range(1, n)), 'differences')
    require(max(depths) == h, 'height')
    for i in range(h + 1):
        require(parents[i] == i - 1, 'path')
        require(values[i] == (i // 2 if i % 2 == 0 else n - 1 - i // 2), 'pin')
    # Encode the side trees by taking their canonical preorder words.
    words = [''] * n
    for v in range(n - 1, -1, -1):
        kids = children[v]
        require(len(kids) in (0, 2), 'arity')
        words[v] = '1' + ''.join(sorted(words[w] for w in kids)) if kids else '0'
    return tuple(words[next(w for w in children[i] if w != i + 1)] for i in range(h))


def decode(row):
    # Names of vertices are their labels. Recover the pin from the names.
    n = len(row) + 1
    child = [[] for _ in range(n)]
    for x, token in enumerate(row, 1):
        p = int(token, 36)
        require(p < n, 'out of range')
        child[p].append(x)
    queue = [0]
    seen = {0}
    depth = [0] * n
    for p in queue:
        for x in child[p]:
            require(x not in seen, 'cycle')
            seen.add(x)
            depth[x] = depth[p] + 1
            queue.append(x)
    require(len(seen) == n, 'disconnected')
    h = max(depth)
    # Independently obtain the spine by alternately taking the two ends.
    pool = list(range(n))
    labels = [pool.pop(0 if i % 2 == 0 else -1) for i in range(h + 1)]
    labels.extend(x for x in queue if x in pool)
    index = {x: i for i, x in enumerate(labels)}
    parent = [-1] + [index[int(row[x - 1], 36)] for x in labels[1:]]
    return signature(parent, labels, h)


def census():
    # Each entry is a tuple of side trees from root to tip.
    # Cost is the number of internal vertices, including spine parents.
    bounded = [[] for _ in range(16)]
    bounded[0] = ['0']
    layer = {(): 0}
    for h in range(1, 16):
        new = {}
        for tail, cost in layer.items():
            for j in range(15 - cost):
                for word in bounded[j]:
                    new[(word,) + tail] = cost + 1 + j
        yield from new.items()
        layer = new
        previous = bounded
        bounded = [['0']]
        for k in range(1, 16):
            bounded.append(['1' + a + b for j in range(k)
                            for a in previous[j] for b in previous[k-1-j] if a <= b])


def mutations():
    parent = [-1, 0, 1, 1, 0, 4, 4]
    good = [0, 6, 1, 2, 3, 4, 5]
    signature(parent, good, 2)
    for seq, reason in [([0, 6, 1, 4, 3, 2, 5], 'differences'),
                        ([0, 6, 2, 1, 3, 4, 5], 'pin'),
                        ([0, 6, 1, 2, 3, 4, 4], 'labels')]:
        try:
            signature(parent, seq, 2)
        except ValueError as error:
            require(str(error) == reason, 'unexpected rejection')
        else:
            raise ValueError('accepted mutation')
    print('Seven-vertex controls: valid accepted, bad differences, pin and labels rejected.')


def unmarked(seq):
    code = '0'
    for side in reversed(seq):
        code = '1' + min(code, side) + max(code, side)
    return code


if __name__ == '__main__':
    mutations()
    expected = dict(census())
    counts = Counter()
    shapes = Counter()
    for line in Path('output/parents.txt').read_text().splitlines():
        seq = decode(line)
        k = expected.pop(seq)
        require(len(line) == 2*k, 'size')
        counts[k] += 1
        shapes[k, unmarked(seq)] += 1
    require(not expected, 'missing witness')
    print('order shapes marked single-orbit')
    for k in range(1, 16):
        mult = [m for (size, word), m in shapes.items() if size == k]
        print(2*k + 1, len(mult), counts[k], mult.count(1))
    print('Totals excluding the singleton:', len(shapes), sum(counts.values()))
