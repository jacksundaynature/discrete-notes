"""Compare the full graph of the two maps, including the empty case."""
from collections import Counter
from itertools import combinations
from math import prod


def words(m):
    if m == 0:
        yield ()
        return
    for v in words(m - 1):
        for i in range(len(v) + 1):
            yield v[:i] + (m, m) + v[i:]


def forward(w, marks, skip=True):
    if not w:
        return ()
    m = len(w) // 2
    i = w.index(m)
    assert w[i:i+2] == (m, m)
    v = w[:i] + w[i+2:]
    n = len(w) - len(marks)
    if i < len(v) and v[i] in marks and v.index(v[i]) == i:
        x = v[i]
        old = marks - {x}
        blocks = sorted(forward(v, old, skip), key=max)
        h = sum(y not in old for y in range(1, x))
        blocks[h] += (n,)
    else:
        blocks = forward(v, marks, skip)
        partner = i + 1
        if skip:
            partner -= sum(v.index(y) < i for y in marks)
        if partner >= n:
            raise ValueError((partner, n))
        blocks = [tuple(t + (t >= partner) for t in b) for b in blocks]
        blocks.append((partner, n))
    return tuple(sorted(blocks))


def partitions(n, k):
    # Restricted growth strings. Prune if every pending block cannot be filled.
    blocks = []
    def visit(t, single):
        missing = k - len(blocks)
        if single + 2 * missing > n - t + 1:
            return
        if t > n:
            yield tuple(map(tuple, blocks))
            return
        for block in blocks:
            block.append(t)
            yield from visit(t + 1, single - (len(block) == 2))
            block.pop()
        if missing:
            blocks.append([t])
            yield from visit(t + 1, single + 1)
            blocks.pop()
    yield from visit(1, 0)


def inverse(blocks):
    # Work with original labels throughout. Read off the chains in advance.
    a = sorted(t for block in blocks for t in block[1:])
    index = {t: i for i, t in enumerate(a, 1)}
    owner = {t: b for b in blocks for t in b}
    w, marks = (), set()
    for m, t in enumerate(a, 1):
        b = owner[t]
        j = b.index(t)
        if j == 1:
            k = sum(z < b[0] and owner[z][1] <= t for z in owner)
            gaps = [i for i in range(len(w)+1)
                    if i == len(w) or w[i] not in marks or w.index(w[i]) != i]
            pos = gaps[k]
        else:
            x = index[b[j-1]]
            pos = w.index(x)
            marks.add(x)
        w = w[:pos] + (m, m) + w[pos:]
    return w, frozenset(marks)


def edges(w, marks):
    return tuple(sorted((x, w[w.index(x)-1]) for x in marks))


def by_blocks(p):
    order = sorted(z for b in p for z in b[1:])
    return tuple(sorted((order.index(x)+1, order.index(y)+1)
                        for b in p for x, y in zip(b[1:], b[2:])))


def check(m):
    images = {}
    counts = Counter()
    full = 0
    for u in words(m):
        w = u[::-1]
        j = sum(x > y for x, y in zip(u, u[1:]))
        allowed = [x for i, x in enumerate(w) if i and w[i-1] > x and x not in w[:i]]
        assert len(allowed) == m - j - int(m > 0)
        for s in range(len(allowed)+1):
            for subset in combinations(allowed, s):
                marks = frozenset(subset)
                p = forward(w, marks)
                assert p not in images
                images[p] = (w, marks)
                assert edges(w, marks) == by_blocks(p)
                counts[edges(w, marks)] += 1
                for start in range(1 + int(m > 0)):
                    r = s + start
                    n, b = 2*m + 1 - r, m + 1 - r
                    assert sum(map(len, p)) == n - 1 + start
                    assert len(p) == b - 1 + start
                    recovered, internal = inverse(p)
                    restored = internal | ({recovered[0]} if sum(map(len, p)) == n else set())
                    assert recovered[::-1] == u
                    assert restored == marks | ({w[0]} if start else set())
                    full += 1
    for graph, frequency in counts.items():
        targets = {y for x, y in graph}
        assert frequency == prod(2*t-1-sum(y < t for y in targets)
                                 for t in range(1, m+1) if t not in targets)
    size = len(images)
    for k in range(m + 1):
        for p in partitions(m+k, k):
            assert images.pop(p) == inverse(p)
    assert not images
    print(m, size, full, len(counts))
    return full


if __name__ == '__main__':
    print('order internal all edge_patterns')
    total = sum(check(m) for m in range(7))
    assert total == 84455
    print('including empty', total)
    for marks in (frozenset({1, 2}), frozenset({1}), frozenset({2})):
        print('33114422 internal', sorted(marks), forward((3,3,1,1,4,4,2,2), marks))
    try:
        forward((2,2,1,1,3,3), {1}, skip=False)
    except ValueError as err:
        assert err.args == ((5, 5),)
        print('rejected unfiltered partner 5 at size 5')
    else:
        raise AssertionError('unfiltered gap control escaped')
