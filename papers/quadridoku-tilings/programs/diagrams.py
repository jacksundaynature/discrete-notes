"""Generate matchings by parity and check oriented intersections."""


def graph(pairs):
    rows = [set() for _ in pairs]
    for i, (a, b) in enumerate(pairs):
        for j, (c, d) in enumerate(pairs[:i]):
            if (a < c < b) != (a < d < b):
                rows[i].add(j)
                rows[j].add(i)
    return rows


def matchings(k, n):
    # Each pair encloses k crossing ends plus twice the number of inner pairs.
    # For even k this gives a bijection from even positions to odd positions.
    size = 2 * n
    fixed = (0, k + 1)
    if k % 2 == 0:
        left = tuple(range(2, size, 2))
        right = tuple(i for i in range(1, size, 2) if i != k + 1)
    else:
        # In each parity class, match its first available point.
        left = tuple(i for i in range(1, size) if i != k + 1)
        right = ()

    def visit(todo, targets, pairs):
        if not todo:
            yield sorted(pairs)
            return
        a = todo[0]
        for b in (targets if targets else todo[1:]):
            distance = abs(a - b)
            if distance % 2 == k % 2 or min(distance, size - distance) <= k:
                continue
            new_todo = tuple(x for x in todo[1:] if x != b)
            new_targets = tuple(x for x in targets if x != b)
            free = new_todo + new_targets
            trial = pairs + [tuple(sorted((a, b)))]
            # Future crossings each consume one unused position on either side.
            for (u, v), row in zip(trial, graph(trial)):
                inside = sum(u < x < v for x in free)
                need = k - len(row)
                if need < 0 or need > min(inside, len(free) - inside):
                    break
            else:
                yield from visit(new_todo, new_targets, trial)

    yield from visit(left, right, [fixed])


def lifts(pairs, adj):
    # A proper colouring modulo three fixes the lift at every neighbour
    # of an already directed chord. The caller supplies a connected graph.
    n = len(pairs)
    color = {0: 0}
    order = [0]
    parent = {}
    for i in order:
        for j in sorted(adj[i]):
            if j != 0 and j not in parent:
                parent[j] = i
                order.append(j)
    if len(order) != n:
        raise ValueError("expected a connected diagram")

    def extend(t):
        if t < n:
            i = order[t]
            for c in range(3):
                if all(color.get(j) != c for j in adj[i]):
                    color[i] = c
                    yield from extend(t + 1)
                    del color[i]
            return
        labels = [None] * (2 * n)
        labels[0] = 0
        labels[pairs[0][1]] = 3
        for i in order[1:]:
            j = parent[i]
            a, b = pairs[i]
            u = pairs[j][0]
            step = (color[i] - color[j]) % 3
            if u > a:
                step -= 3
            labels[a] = (labels[u] + step) % 6
            labels[b] = (labels[a] + 3) % 6
        if accepted(pairs, labels):
            yield tuple(labels)

    yield from extend(1)


def accepted(pairs, labels, k=None):
    # Read a full turn from each endpoint, using its own directed edge.
    size = 2 * len(pairs)
    if len(labels) != size or sorted(x for p in pairs for x in p) != list(range(size)):
        return False
    mate = {}
    for a, b in pairs:
        if (labels[a] - labels[b]) % 6 != 3:
            return False
        mate[a], mate[b] = b, a
    for a in range(size):
        arc = {(a + j) % size for j in range(1, (mate[a] - a) % size)}
        through = [x for x in arc if mate[x] not in arc]
        if k is not None and len(through) != k:
            return False
        if any((labels[x] - labels[a]) % 6 not in (1, 2)
               for x in through):
            return False
    return True
