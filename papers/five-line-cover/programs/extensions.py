"""Check the exterior bound by local extensions of a five-arc and a line."""
from itertools import combinations, permutations
from collections import Counter

arc = frozenset(range(5))
edges = list(map(frozenset, combinations(range(5), 2)))
matchings = [(i,) for i in range(10)] + [
    (i, j) for i, j in combinations(range(10), 2) if edges[i].isdisjoint(edges[j])
]


def cores(s):
    # Permute arc labels. Permutations of line points just reorder rows.
    images = [[edges.index(frozenset(perm[v] for v in e)) for e in edges]
              for perm in permutations(range(5))]
    for rows in combinations(matchings, s):
        if len(set().union(*rows)) != sum(map(len, rows)):
            continue
        if any(sum(all(v in edges[i] for i in row) for row in rows) >= 2 for v in arc):
            continue
        key = tuple(sorted(rows))
        if all(key <= tuple(sorted(tuple(sorted(image[i] for i in row)) for row in rows))
               for image in images):
            yield key


def supports(lines):
    # Choose the core lines carrying the new point. At least one secant
    # is required. After those are fixed, only arc-to-line pairs remain.
    def extend(chosen, used, start):
        yield chosen
        for j in range(start, len(lines)):
            if used.isdisjoint(lines[j]):
                yield from extend(chosen | {j}, used | lines[j], j+1)

    for i, line in enumerate(lines):
        if len(line & arc) == 2:
            yield from extend(frozenset([i]), line, i+1)


def graph(rows, relaxed=False):
    s = len(rows)
    marks = frozenset(range(5, 5+s))
    points = arc | marks
    lines = [marks] + [edges[e] | {5+i} for i, row in enumerate(rows) for e in row]
    for pair in map(frozenset, combinations(sorted(points), 2)):
        if not any(pair <= line for line in lines):
            lines.append(pair)
    # Put every secant first so recursion starts at the first selected secant.
    lines.sort(key=lambda line: -len(arc & line))
    arcs = {k: [T for T in map(frozenset, combinations(sorted(points), k))
                if all(len(T & line) <= 2 for line in lines)] for k in (4, 5, 6)}
    if arcs[6]:
        raise ValueError("invalid core")
    profiles = [B for B in supports(lines)
                if all(any(len(T & lines[j]) == 2 for j in B) for T in arcs[5])]
    if any(len(B) < 2 and (s != 4 or len(lines[next(iter(B))]) != 3) for B in profiles):
        raise ValueError("profile may repeat")
    free = [points - set().union(*(lines[j] for j in B)) for B in profiles]

    def compatible(x, y):
        common = profiles[x] & profiles[y]
        if len(common) > 1 or (s == 4 and not relaxed and any(len(lines[j]) == 3 for j in common)):
            return False
        choices = free[x] & free[y]
        for T in arcs[4]:
            if any(len(T & lines[j]) == 2 for j in profiles[x] | profiles[y]):
                continue
            # The only triple left must use both new points.
            if common:
                if T.isdisjoint(lines[next(iter(common))]):
                    return False
            else:
                choices = choices & T
                if not choices:
                    return False
        return True

    neighbors = [set() for _ in profiles]
    for x, y in combinations(range(len(profiles)), 2):
        if compatible(x, y):
            neighbors[x].add(y)
            neighbors[y].add(x)
    return neighbors


def largest(neighbors):
    def visit(candidates):
        best = 0
        while candidates:
            x = candidates.pop()
            best = max(best, 1 + visit(candidates & neighbors[x]))
        return best

    return visit(set(range(len(neighbors))))


def main():
    for s in (4, 5):
        counts = Counter()
        for rows in cores(s):
            neighbors = graph(rows)
            bound = largest(neighbors)
            if bound >= 6:
                raise ValueError("six compatible exterior points")
            counts[bound] += 1
        print("s =", s, "cores =", sum(counts.values()), "histogram 0..5 =", [counts[i] for i in range(6)])
        if not counts:
            raise ValueError("empty search")


if __name__ == "__main__":
    main()
