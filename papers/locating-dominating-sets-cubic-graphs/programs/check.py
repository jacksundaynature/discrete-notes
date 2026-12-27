"""Check witnesses, the five examples and the exchange on both sides."""
import sys
from collections import Counter, defaultdict
from itertools import combinations


def decode(word):
    n = ord(word[0]) - 63
    bits = ''.join(format(ord(c) - 63, '06b') for c in word[1:])
    graph = [set() for _ in range(n)]
    for j in range(n):
        for i in range(j):
            if bits[j * (j - 1) // 2 + i] == '1':
                graph[i].add(j)
                graph[j].add(i)
    return graph


def traces(graph, selected):
    return [frozenset(row & selected) for i, row in enumerate(graph) if i not in selected]


def valid(graph, selected):
    values = traces(graph, selected)
    return all(values) and len(set(values)) == len(values)


def parts(graph):
    colors = {0: 0}
    todo = [0]
    while todo:
        i = todo.pop()
        for j in graph[i]:
            if j in colors:
                if colors[i] == colors[j]:
                    return []
            else:
                colors[j] = 1 - colors[i]
                todo.append(j)
    assert len(colors) == len(graph)
    return [{v for v in colors if colors[v] == c} for c in (0, 1)]


def exchange(graph, side, center):
    rows = set(range(len(graph))) - side
    for p, q in combinations(graph[center], 2):
        for x in graph[p] - graph[q]:
            for y in graph[q] - graph[p]:
                removed = {center, x, y}
                selected = (side - removed) | {p, q}
                direct = valid(graph, selected)
                rest = [graph[i] for i in rows - {p, q}]
                conflict = any((r ^ s) <= removed for r, s in combinations(rest, 2))
                assert direct == (removed not in rest and not conflict)
                if direct:
                    return True
    return False


def check_example(graph, selected):
    n = len(graph)
    assert all(not valid(graph, selected - {v}) for v in selected)
    counts = [sum(valid(graph, set(s)) for s in combinations(range(n), k))
              for k in (n // 2 - 1, n // 2)]
    assert counts[0] == 0 and counts[1] > 0
    print('order', n, 'edges', ' '.join(f'{i}-{j}' for i in range(n)
                                       for j in sorted(graph[i]) if i < j))
    print('D', sorted(selected), 'traces', [sorted(t) for t in traces(graph, selected)],
          'counts', counts)


def regressions():
    # Incidence graph for the possible coincidence in Case 2.
    rows = 'abx aby acd bcx dcx dyv ypq vpr vqr pqr'.split()
    letters = sorted(set(''.join(rows)))
    graph = [set() for _ in range(20)]
    for i, row in enumerate(rows, 10):
        for ch in row:
            j = letters.index(ch)
            graph[i].add(j)
            graph[j].add(i)
    assert all(len(r) == 3 for r in graph) and len(set(map(frozenset, graph))) == 20
    assert len(parts(graph)) == 2
    assert 'y' in rows[1] and set(rows[1]) & set('abcx')
    selected = {letters.index(ch) for ch in letters if ch not in 'dcv'} | {12, 15}
    assert valid(graph, selected)
    print('Case 2: dyv, removing d,c,v passed')

    # The subdivision vertex is 8. A_i = i, B_j = 4+j.
    cube = [{4+j for j in range(4) if i != j} for i in range(4)]
    cube += [{i for i in range(4) if i != j} for j in range(4)]
    cube[0].remove(5)
    cube[5].remove(0)
    cube.append({0, 5})
    cube[0].add(8)
    cube[5].add(8)
    bad = {8, 2, 5, 6}
    assert cube[4] & bad == cube[7] & bad == {2}
    assert not valid(cube, bad) and valid(cube, {8, 2, 6, 7})
    print('Subdivided cube: collision reproduced and alternative passed')


def main():
    groups = defaultdict(list)
    bip = Counter()
    failed = Counter()
    total = 0
    for line in sys.stdin:
        flag, size, mask, word = line.split()
        graph = decode(word)
        n = len(graph)
        free = (len(set(map(frozenset, graph))) == n and
                len({frozenset(row | {i}) for i, row in enumerate(graph)}) == n)
        selected = {i for i in range(n) if int(mask) >> i & 1}
        assert free == bool(int(flag)) and len(selected) == int(size)
        assert valid(graph, selected)
        groups[n, free].append(int(size))
        total += 1
        if 2 * int(size) == n:
            check_example(graph, selected)
        if not free:
            continue
        for side in parts(graph):
            bip[n] += 1
            good = {a for a in side if exchange(graph, side, a)}
            if n == 8:
                assert not good
            else:
                assert good
                for a in side - good:
                    assert any(graph[r] & good for r in graph[a])
            failed[n] += len(side - good)
    print('n  twins/max/half  free/max/half  bipartite-free  failed-centers')
    for n, expected in zip(range(4, 19, 2), [1, 2, 5, 19, 85, 509, 4060, 41301]):
        assert len(groups[n, False]) + len(groups[n, True]) == expected
        assert bip[n] % 2 == 0
        print(n, end='  ')
        for free in (False, True):
            values = groups[n, free]
            print(len(values), max(values, default='-'), values.count(n // 2), end='  ')
        print(bip[n] // 2, failed[n])
    print('records', total)
    regressions()


if __name__ == '__main__':
    main()
