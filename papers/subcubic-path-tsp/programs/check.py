"""Exact finite tests. Terminals are 0, 1. Python 3.9+."""
from itertools import combinations, product
from collections import Counter


def graph(n, edges):
    g = [set() for _ in range(n)]
    for a, b in edges:
        assert a != b and b not in g[a]
        g[a].add(b)
        g[b].add(a)
    return g


def components(g, removed):
    left = set(range(len(g))).difference(removed)
    result = []
    while left:
        todo = [left.pop()]
        part = set(todo)
        while todo:
            v = todo.pop()
            for w in g[v] & left:
                left.remove(w)
                todo.append(w)
                part.add(w)
        result.append(part)
    return result


def admissible(g):
    return (1 not in g[0] and len(g[0]) == len(g[1]) == 3
            and all(2 <= len(row) <= 3 for row in g)
            and all(len(components(g, [i])) == 1 for i in range(len(g))))


def instances(n, k):
    # Choose the induced graph on the interior by its edge count.
    interior = range(2, n)
    internal_count = n + k // 2 - 6
    if internal_count < 0:
        return
    for edges in combinations(list(combinations(interior, 2)), internal_count):
        g = graph(n, edges)
        need = {i: 2 + (i < k) - len(g[i]) for i in interior}
        if any(d < 0 or d > 2 for d in need.values()):
            continue
        both = {i for i in interior if need[i] == 2}
        one = {i for i in interior if need[i] == 1}
        for chosen in combinations(sorted(one), 3 - len(both)):
            h = graph(n, edges + tuple((0, i) for i in both.union(chosen))
                      + tuple((1, i) for i in both.union(one.difference(chosen))))
            if admissible(h):
                yield h


def optimum(g):
    # At each length, store possible last vertices for each exact visited set.
    full = (1 << len(g)) - 1
    states = {1: {0}}
    for length in range(2 * len(g)):
        if 1 in states.get(full, ()):
            return length
        following = {}
        for mask, ends in states.items():
            for i in ends:
                for j in g[i]:
                    following.setdefault(mask | (1 << j), set()).add(j)
        states = following
    raise AssertionError("No spanning walk within the tree bound")


def split(g, a, b):
    # 0,1 play x,y. Append u,p,v,q in that order.
    n = len(g)
    edges = [(i, j) for i in range(2, n) for j in g[i] if i < j]
    edges += [(0, j) for j in g[0] - {a}] + [(1, j) for j in g[1] - {b}]
    edges += [(a, n), (0, n+1), (n+1, n), (b, n+2), (1, n+3),
              (n+3, n+2), (n, n+2)]
    return graph(n+4, edges)


def rooted(h):
    # Eliminate vertices in label order, choosing edges to larger labels.
    # Force the root. At elimination, the final degree must be 0 or 2.
    u, v = len(h)-4, len(h)-2
    selected = [set() for _ in h]
    selected[u].add(v)
    selected[v].add(u)
    later = [sorted(j for j in row if i < j and j not in selected[i])
             for i, row in enumerate(h)]

    def visit(i):
        if i == len(h):
            isolates = sum(not row for row in selected)
            return 2 * (len(components(selected, [])) - isolates - 1) + isolates
        best = 2 * len(h)
        for degree in (0, 2):
            count = degree - len(selected[i])
            if count < 0 or count > len(later[i]):
                continue
            for js in combinations(later[i], count):
                for j in js:
                    selected[i].add(j)
                    selected[j].add(i)
                best = min(best, visit(i+1))
                for j in js:
                    selected[i].remove(j)
                    selected[j].remove(i)
        return best

    return visit(0)


def on_cycle(h):
    # In the root-deleted interior x,y have degree two. A simple cycle
    # through both is a simple path between x's neighbors through y, avoiding x.
    n = len(h)-4
    a, b = sorted(h[0] - {n+1})

    def path(i, seen):
        if i == b:
            return 1 in seen
        return any(path(j, seen | {j}) for j in h[i] - seen if j < n)

    return path(a, {0, a})


def check(g):
    n = len(g)
    weight4 = n + sum(len(row) == 2 for row in g)
    parts = components(g, [0, 1])
    k = len(parts)
    opt = optimum(g)
    slack = n - 1 + weight4 // 4 - opt
    assert slack >= 0
    values = []
    good = 0
    for a, b in product(sorted(g[0]), sorted(g[1])):
        h = split(g, a, b)
        r = rooted(h)
        values.append(r)
        connected = len(components(h, [n, n+2])) == 1
        if (connected and on_cycle(h)) or (k == 3 and
                any(a in c and b not in c for c in parts)):
            good += 1
            assert 4*r <= weight4
    assert good >= (6 if k == 3 else 4)
    return opt, slack, k, good, values


def controls():
    # Three interiors: a singleton, a triangle and a subdivided K4 minus one edge.
    mixed = graph(11, [(0,2),(1,2),(0,3),(1,4),(3,4),(4,5),(5,3),
                       (0,6),(1,7),(6,8),(6,9),(7,8),(7,9),(8,10),(10,9)])
    assert admissible(mixed)
    opt, slack, k, good, values = check(mixed)
    assert k == 3 and good == 6 and opt == 12 and values == [3,2,2,2,3,2,2,2,4]
    print("Mixed branches: OPT=%d, r=%s" % (opt, values))
    for m in [2, 3]:
        g = graph(m+3, product(range(m), range(m, m+3)))
        assert admissible(g)
        opt, slack, k, good, values = check(g)
        assert opt == 6 and slack == 0
        print("K%d,3: OPT=%d, one-edge improvement fails, r=%s" % (m, opt, values))
        if m == 2:
            assert k == 3 and good == 6 and values == [2]*9

    # Appendix A: s,t,a,b,c,a',b',c',x,y,z1,z2.
    g = graph(12, [(0,2),(0,3),(0,4),(1,5),(1,6),(1,7),(8,2),(8,3),
                   (9,5),(9,6),(10,8),(10,9),(10,11),(11,4),(11,7)])
    assert admissible(g)
    opt, slack, k, good, values = check(g)
    assert opt == 14 and values == [3]*8+[5]
    assert len(components(split(g,4,7), [12,14])) == 1
    assert not on_cycle(split(g,4,7))
    print("Appendix A: OPT=%d, r=%s, arbitrary split fails at 5 > 4" % (opt, values))


def main():
    controls()
    for n in range(4, 9):
        for k in range(2, n+1, 2):
            if (2*n-k) % 4 != 2:
                continue
            gaps, parts, counts = Counter(), Counter(), Counter()
            for g in instances(n, k):
                opt, slack, components_count, good, values = check(g)
                gaps[slack] += 1
                parts[components_count] += 1
                counts[good] += 1
            print("n=%d cubic=%d graphs=%d slack=%s components=%s qualifying=%s" %
                  (n, k, sum(gaps.values()), sorted(gaps.items()),
                   sorted(parts.items()), sorted(counts.items())))


if __name__ == "__main__":
    main()
