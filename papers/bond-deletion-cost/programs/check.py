"""Cross-check connected shores against spanning forests."""
from itertools import combinations, product
from forests import forests
from shores import shores


def verify(n, edges):
    a = shores(n, edges)
    b = forests(n, edges)
    if a != b:
        raise AssertionError((n, edges, a ^ b))
    return a


def rooted_graphs():
    graphs = {}
    for n in range(2, 6):
        graphs[n] = []
        optional = list(combinations(range(n), 2))[1:]
        for flags in product((0, 1), repeat=len(optional)):
            edges = [e for e, flag in zip(optional, flags) if flag]
            bonds = verify(n, edges + [(0, 1)])
            if bonds:
                graphs[n].append((edges, bool(verify(n, edges))))

    return graphs


def pairs():
    graphs = rooted_graphs()
    tally = [[0, 0], [0, 0]]
    for n, m in product(graphs, repeat=2):
        if n + m > 9:
            continue
        for (a, ca), (b, cb) in product(graphs[n], graphs[m]):
            if not (ca or cb):
                continue
            label = [0, 1] + list(range(n, n + m - 2))
            edges = a + [(label[i], label[j]) for i, j in b]
            cut = verify(n + m - 2, edges)
            kept = verify(n + m - 2, edges + [(0, 1)])
            projected = {x % (1 << len(edges)) for x in kept}
            assert cut <= projected
            row = tally[int(ca != cb)]
            row[0] += 1
            row[1] += int(cut != projected)
    assert tally == [[9645, 0], [11554, 10444]]
    print("pairs, strict projections (zero bridges, one bridge):", tally)


def controls():
    path = [(0, 2), (2, 1)]
    actual = verify(3, path)
    projection = {x % 4 for x in verify(3, path + [(0, 1)])}
    assert actual == {1, 2} and projection - actual == {3}
    square = verify(4, path + [(0, 3), (3, 1)])
    assert square == {x for x in range(16) if bin(x).count('1') == 2}
    assert 3 not in actual and 3 in square
    print("controls: extra projected mask 3, deleted-local rule misses mask 3")


if __name__ == "__main__":
    controls()
    pairs()
