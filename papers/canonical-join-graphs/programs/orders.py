"""Check order obstructions using only an undirected edge list and closed neighborhoods."""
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
    # Only reject paths already present. Extra edges may complete new paths.
    for b, c in arcs:
        common = adj[b] & adj[c]
        for a, end in arcs:
            if end == b:
                possible = common & adj[a]
                for start, d in arcs:
                    if start == c and possible.isdisjoint(adj[d]):
                        return False
    return True


def extend(adj, arcs, free):
    if not compatible(adj, arcs):
        return False
    if not free:
        return True
    a, b = free[0]
    return any(extend(adj, arcs + [(u, v)], free[1:]) for u, v in [(a,b), (b,a)])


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
            [(p[i],x[i]), (p[i],x[(i+1) % 3]), (q[i],x[i])]]
    total = accepted = 0
    for colors in colorings(neighbors, {}):
        oriented = [tuple(sorted(pair, key=colors.get)) for pair in thin]
        for order in permutations(x):
            total += 1
            accepted += extend(adj, oriented + list(combinations(order, 2)), free)
    print('triangle-free edges', len(thin), 'colorings', total//6,
          'coloring/order pairs', total, 'extendible under walk test', accepted)
    assert total == 3600 and accepted == 0
    # Relax the common-neighbor test by putting one vertex in every neighborhood.
    relaxed = {v: s | {-1} for v, s in adj.items()}
    assert extend(relaxed, oriented + list(combinations(x, 2)), free)
    print('universal common neighbor control accepted')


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


obstruction()
assert core(3) == 600
assert core(4) == 20560
