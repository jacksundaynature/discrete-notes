"""Check order obstructions by testing possible witnesses in partial orientations."""
from itertools import permutations, combinations


def graph(n):
    # Four blocks x,y,p,q. Each auxiliary block lists the cycle then shadows.
    X, Y, P, Q = (list(range(k*n, (k+1)*n)) for k in range(4))
    adj = {v: {v} for v in range(4*n+18)}

    def join(a, b):
        adj[a].add(b)
        adj[b].add(a)

    for i in range(n):
        for a, b in combinations([P[i], X[i], Y[i], X[(i+1) % n]], 2):
            join(a, b)
        join(Q[i], X[i])
        join(Q[i], Y[i])
    for start, terminals in [(4*n, P), (4*n+9, Q)]:
        a, b, c, d, e, f, g, h, k = range(start, start+9)
        for vertex, targets in [(a, [b,e,f,k]), (b, [c,g]), (c, [d,f,h]),
                                (d, [e,g,k]), (e, [h]), (terminals[0], [f,g,h,k])]:
            for target in targets:
                join(vertex, target)
        for terminal in terminals[1:]:
            join(terminal, b)
            join(terminal, e)
    join(P[0], Q[2])
    return adj, X, Y, P, Q


def colorings(neighbors, colors):
    if len(colors) == len(neighbors):
        yield colors.copy()
        return
    v = max(neighbors.keys() - colors.keys(),
            key=lambda w: (len(neighbors[w] & colors.keys()), len(neighbors[w]), -w))
    used = {colors[w] for w in neighbors[v] if w in colors}
    for c in range(3):
        if c not in used:
            colors[v] = c
            yield from colorings(neighbors, colors)
            del colors[v]


def compatible(adj, arcs):
    # Loops are implicit. An unassigned edge is possible in either direction.
    rows = {v: {v} for v in adj}
    cols = {v: {v} for v in adj}
    for u, v in arcs:
        rows[u].add(v)
        cols[v].add(u)
    possible_rows = {v: adj[v] - (cols[v] - {v}) for v in adj}
    possible_cols = {v: adj[v] - (rows[v] - {v}) for v in adj}
    for u, v in reversed(arcs):
        if not any(rows[z] <= possible_rows[u] and cols[z] <= possible_cols[v]
                   for z in possible_rows[u] & possible_cols[v]):
            return False
    return True


def extend(adj, arcs, free):
    if not compatible(adj, arcs):
        return False
    if not free:
        return True
    a, b = free[0]
    return any(extend(adj, arcs + [(u, v)], free[1:]) for u, v in [(a,b), (b,a)])


def regression():
    # The old walk test would reject this complete acyclic orientation.
    arcs = [('a','b'), ('b','c'), ('c','d'), ('b','z'), ('z','c')]
    adj = {v: {v} for v in 'abcdz'}
    for u, v in arcs:
        adj[u].add(v)
        adj[v].add(u)
    assert not set.intersection(*(adj[v] for v in 'abcd'))
    assert compatible(adj, arcs)
    path = {v: adj[v] - {'z'} for v in 'abcd'}
    assert not compatible(path, arcs[:3])
    print('five-vertex counterexample accepted, path on four vertices rejected')


def obstruction():
    adj, x, y, p, q = graph(3)
    thin = [(a,b) for a in adj for b in adj[a] if a < b and len(adj[a] & adj[b]) == 2]
    neighbors = {}
    for a, b in thin:
        neighbors.setdefault(a, set()).add(b)
        neighbors.setdefault(b, set()).add(a)
    assert len(thin) == 43 and len(neighbors) == 24
    assert sum(len(s)-1 for s in adj.values()) == 134
    free = [(t, v) for i in range(3) for t, v in
            [(p[i],x[i]), (p[i],x[(i+1) % 3]), (q[i],x[i]),
             (p[i],y[i]), (q[i],y[i]), (x[i],y[i]), (y[i],x[(i+1) % 3])]]
    assert len(free) == 21
    assert set(map(frozenset, thin + list(combinations(x, 2)) + free)) == {
        frozenset((a, b)) for a in adj for b in adj[a] if a < b}
    total = accepted = 0
    for colors in colorings(neighbors, {}):
        oriented = [tuple(sorted(pair, key=colors.get)) for pair in thin]
        for order in permutations(x):
            total += 1
            accepted += extend(adj, oriented + list(combinations(order, 2)), free)
    print('triangle-free edges', len(thin), 'colorings', total//6,
          'coloring/order pairs', total, 'pairs admitting an (F) completion', accepted)
    assert total == 3600 and accepted == 0


def core(n):
    adj, x, y, _, _ = graph(n)
    vertices = x + y
    pairs = [(a,b) for a,b in combinations(vertices, 2) if b in adj[a]]
    count = 0
    for order in permutations(vertices):
        pos = dict(zip(order, range(2*n)))
        rows = [{i} for i in vertices]
        cols = [{i} for i in vertices]
        for a,b in pairs:
            if pos[a] > pos[b]:
                a,b = b,a
            rows[a].add(b)
            cols[b].add(a)
        if all(any(rows[z] <= rows[i] and cols[z] <= cols[j] for z in rows[i] & cols[j])
               for i in vertices for j in rows[i]):
            count += 1
    print('bare core n', n, 'passing orders', count)
    return count


regression()
obstruction()
assert core(3) == 600
assert core(4) == 20560
