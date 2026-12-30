"""Finite checks for the five-line theorem. Python 3, standard library."""
from itertools import combinations, product
from collections import Counter

A = set(range(5))
edges = list(combinations(range(5), 2))


def check(ok):
    if not ok:
        raise ValueError("failed check")


def reject(name, test):
    try:
        test()
    except ValueError:
        print("Rejected", name)
        return
    raise ValueError("negative control accepted")


def validate(points, lines):
    used = set()
    for line in lines:
        check(line <= points and len(line) >= 2)
        for pair in combinations(sorted(line), 2):
            check(pair not in used)
            used.add(pair)
    check(len(used) == len(points) * (len(points) - 1) // 2)


def is_arc(points, lines):
    return all(len(points & line) <= 2 for line in lines)


def plane(q):
    vectors = [v for v in product(range(q), repeat=3) if next((a for a in v if a), 0) == 1]
    return [frozenset(i for i, v in enumerate(vectors)
                      if sum(a*b for a, b in zip(v, w)) % q == 0) for w in vectors]


def witness():
    lines = plane(3)
    pts = set(range(14))
    lines.extend(frozenset((i, 13)) for i in range(13))
    validate(pts, lines)
    check(any(is_arc(set(t), lines) for t in combinations(pts, 5)))
    check(all(not is_arc(set(t), lines) for t in combinations(pts, 6)))
    check(all(set().union(*c) != pts for c in combinations(lines, 4)))
    check(set().union(*(line for line in lines if 0 in line)) == pts)
    reject("no five-arc", lambda: check(all(not is_arc(set(t), lines) for t in combinations(pts, 5))))
    print("Plane plus one point: arc number 5, cover number 5")
    reject("overlapping lines", lambda: validate(pts, lines + [{0, 1, 13}]))
    reject("four-line cover", lambda: check(set().union(*lines[:4]) == pts))
    # Use a parabola and its point at infinity.
    vectors = [v for v in product(range(5), repeat=3) if next((a for a in v if a), 0) == 1]
    conic = {vectors.index((1, i, i*i % 5)) for i in range(5)} | {vectors.index((0, 0, 1))}
    reject("no six-arc in the plane of order five", lambda: check(not is_arc(conic, plane(5))))


def local_controls():
    from extensions import cores, graph, largest
    # Removing the capacity condition admits too many profiles in one clique.
    key = ((0,), (1, 5), (2, 8), (9,))
    check(key in set(cores(4)))
    reject("four exterior additions suffice as a bound", lambda: check(largest(graph(key)) <= 4))
    reject("omitting the four-point line limit", lambda: check(largest(graph(key, relaxed=True)) <= 5))


def small_lines():
    tested = 0
    for size in range(6, 11):
        for graph in combinations(edges, size):
            tested += 1
            degrees = Counter(v for e in graph for v in e)
            adjacent = sum(d*(d-1)//2 for d in degrees.values())
            check(adjacent > sum((size-degrees[v])//2 for v in A))
    print("Graphs on five labels with at least six edges:", tested)


if __name__ == "__main__":
    witness()
    small_lines()
    local_controls()
