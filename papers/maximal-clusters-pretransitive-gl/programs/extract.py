"""Check induced restrictions, reachability and every diamond obligation."""
from itertools import combinations


def closure(edges):
    paths = set(edges)
    while True:
        longer = {(u, z) for u, v in paths for w, z in edges if v == w}
        if longer <= paths:
            return paths
        paths.update(longer)


def pre(edges, targets):
    return {u for u, v in edges if v in targets}


def check(k):
    # Blocks in increasing order: terminal, limit, predecessor, root.
    root = 3 * k
    vertices = set(range(root + 1))
    tips = set(range(k))
    cycle = set(range(k, 2 * k))
    parents = set(range(2 * k, root))
    original = {(root, v) for v in vertices - {root}}
    original.update((w, x) for w in parents for x in cycle)
    original.update((u, t) for u in parents | cycle for t in tips if u % k != t)
    cross = set((u, v) for u in cycle for v in cycle if u != v)
    original.update(cross)
    colors = [{i, k + i} for i in range(k)]
    labels = [{2 * k + i} for i in range(k)]

    def counterexamples(edges):
        truth = vertices.copy()
        for p, q in zip(colors, labels):
            truth &= pre(edges, q & pre(edges, p))
        return truth

    assert counterexamples(original) == {root}
    paths = closure(original)
    for x in cycle:
        assert {v for v in vertices if (x, v) in paths and (v, x) in paths} == cycle
        w = x + k
        assert {v for u, v in original if u == w} & colors[x - k] == {x}
    preserved = acyclic = 0
    for size in range(root + 1):
        for subset in combinations(range(root), size):
            keep = set(subset) | {root}
            induced = {(u, v) for u, v in original if u in keep and v in keep}
            if root in counterexamples(induced):
                preserved += 1
                reach = closure(induced)
                acyclic += int(all((v, v) not in reach for v in keep))
    assert preserved == 2 ** k and acyclic == 0

    def inspect(keep, edges):
        reach = closure(edges)
        assert edges <= original and all((v, v) not in reach for v in keep)
        assert original & reach <= edges
        assert counterexamples(edges) == {root}
        # The finite graph represents the original obligations exactly.
        arguments = colors + [q & pre(original, p) for p, q in zip(colors, labels)]
        return sum(len((keep & pre(original, arg)) - pre(edges, arg))
                   for arg in arguments)

    thin = original - cross
    lost = inspect(vertices - tips, {(u, v) for u, v in thin if v not in tips})
    assert lost == k * (k - 1)
    assert inspect(vertices, thin) == 0
    # Dropping r -> x still preserves truth at r, but violates (3.7).
    broken = thin - {(root, k)}
    assert counterexamples(broken) == {root}
    assert (original & closure(broken)) - broken == {(root, k)}
    print(k, 2 ** root, preserved, acyclic, lost, 0)


if __name__ == '__main__':
    print("k subsets preserving acyclic_preserving missing_without_tips missing_with_tips")
    for colors_count in range(2, 6):
        check(colors_count)
    print("Detected failures: selectivity without tips, semisubframe without root shortcut")
