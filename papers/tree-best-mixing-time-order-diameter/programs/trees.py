"""Unlabelled enumeration, integer hitting times and small diameters."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from small import winners, cost, packed, maximum, nearest

@lru_cache(None)
def rooted(n):
    if n == 1:
        return [()]

    def forests(left, lower):
        if left == 0:
            yield ()
            return
        for k in range(lower[0], left+1):
            for child in rooted(k):
                if (k, child) >= lower:
                    for rest in forests(left-k, (k, child)):
                        yield (child,) + rest

    return list(forests(n-1, (1, ())))


def graph(tree):
    g = []
    def add(t):
        v = len(g)
        g.append([])
        for child in t:
            w = add(child)
            g[w].append(v)
            g[v].append(w)
        return v
    add(tree)
    return g


def distances(g):
    rows = []
    for v in range(len(g)):
        row = [-1]*len(g)
        row[v] = 0
        queue = [v]
        for i in queue:
            for j in g[i]:
                if row[j] < 0:
                    row[j] = row[i]+1
                    queue.append(j)
        rows.append(row)
    return rows


def centers(dist):
    ecc = list(map(max, dist))
    return [i for i, e in enumerate(ecc) if e == min(ecc)]


def code(g, v, parent=-1):
    return tuple(sorted(code(g, w, v) for w in g[v] if w != parent))


def canonical(tree):
    g = graph(tree)
    return min(code(g, v) for v in centers(distances(g)))


def side(g, v, parent=-1):
    children = [side(g, w, v) for w in g[v] if w != parent]
    size = 1+sum(k for k, x, c in children)
    hit = max([0]+[x+2*k-1 for k, x, c in children])
    cost_sum = sum(c+(2*k-1)**2 for k, x, c in children)
    return size, hit, cost_sum


def objective(g, dist):
    n = len(g)
    m = n-1
    M = 2*m
    trans = list(map(sum, dist))
    H = [[m*dist[i][v]+trans[v]-trans[i] for v in range(n)] for i in range(n)]
    F = []
    for v in range(n):
        col = [row[v] for row in H]
        assert col[v] == 0
        for i, adj in enumerate(g):
            if i != v:
                assert len(adj)*(col[i]-1) == sum(col[w] for w in adj)
        avg = sum(len(g[i])*col[i] for i in range(n))
        k, x, c = side(g, v)
        assert (k, x, c) == (n, max(col), avg)
        F.append(M*x-c)
        terms = [x-col[i]+dist[v][i]-2 for i in range(n) if i != v]
        assert F[v] == 3*m+2*sum(terms)
        if max(map(max, dist)) >= 5:
            assert min(terms) >= x%2
        # Scaled expected departures for the optimal rule.
        y = [len(g[i])*(x-col[i]) for i in range(n)]
        assert sum(y) == F[v]
        for i in range(n):
            assert y[i]-sum(x-col[w] for w in g[i]) == M*(i == v)-len(g[i])
    edges = []
    for v in range(n):
        for u in g[v]:
            if v < u:
                k, L, c = side(g, u, v)
                _, R, f = side(g, v, u)
                z = 2*k-1
                edges.append(M*min(L, R)+z*(M-z)-c-f)
    assert min(F) == max(edges)
    return F


def parts(g, v, other=-1):
    return tuple(sorted((len(g[x]) for x in g[v] if x != other), reverse=True))


def small_tree(g, d, ctr, F):
    m = len(g)-1
    val = min(F)
    if d == 1:
        assert val == 1
    if d == 2:
        assert val == m
    if d == 3:
        a, b = [len(g[v])-1 for v in ctr]
        assert val == 2*m+(2*a+1)*(2*b+1)-(m-1)
        return tuple(sorted((a, b)))
    if d == 4:
        v, = ctr
        P = parts(g, v)
        assert F.count(val) == 1 and F[v] == val
        assert val == 3*m+4*sum(r*(P[0]-r) for r in P)
        return P
    if d == 5:
        assert all(F[v] > val for v in range(m+1) if v not in ctr)
        for u, v in (ctr, ctr[::-1]):
            P, Q = parts(g, u, v), parts(g, v, u)
            z = 2*sum(P)+1
            c = z*z+4*sum(x*x for x in P+Q)-3*(m-1)
            assert F[v] == 2*m*max(2*Q[0], 2*P[0]+z)-c
            loss = cost(m, sum(P), P[0], Q[0])
            assert F[v] >= 3*m+2*loss
            assert (F[v] == 3*m+2*loss) == (P == packed(sum(P), P[0]) and Q == packed(sum(Q), Q[0]))
        return tuple(sorted((P, Q)))


def classifications(m, d, rows):
    low = min(x for x, _ in rows)
    high = max(x for x, _ in rows)
    mins = {p for x, p in rows if x == low}
    maxs = {p for x, p in rows if x == high}
    if d == 3:
        assert mins == {(1, m-2)} and maxs == {((m-1)//2, m//2)}
    if d == 4:
        equal = {(p,)*(m//p) for p in range(2, m//2+1) if m%p == 0}
        assert low == 3*m+4*int(not equal)
        assert mins == (equal or {(2,)*(m//2)+(1,)})
        assert high == 3*m+4*((m-1)**2//4-2)
        assert maxs == {(p, 2)+(1,)*(m-p-2) for p in range(2, m-1)
                        if (m-p)*(p-1) == (m-1)**2//4}
    if d == 5:
        qmin, triples = winners(m)
        assert low == 3*m+2*qmin
        assert mins == {tuple(sorted((packed(A, p), packed(m-1-A, q)))) for A, p, q in triples}
        assert high == maximum(m)
        assert maxs == {((t,)+(1,)*((m-1)//2-t), (t,)+(1,)*(m//2-t)) for t in nearest(m)}
        if m == 14:
            print("n=15 d=5 minimum", low, sorted(mins), "maximum", high, sorted(maxs))
    if d == 6 and m < 16:
        assert low >= 3*m+2*min(16, m)


def merge(left, right):
    h, d, x = left
    g, e, y = right
    return max(h, g+1), max(d, e, h+g+1), h+g+1


def recurrence(limit):
    table = [{}, {(0, 0, 0): (0, 0)}]
    for n in range(2, limit+1):
        out = {}
        for i in range(1, n):
            j = n-i
            z = 2*j-1
            for left, (lo, hi) in table[i].items():
                for right, (bot, top) in table[j].items():
                    h, d, _ = merge(left, right)
                    x = max(left[2], right[2]+z)
                    assert x <= (n-1)**2
                    key = h, d, x
                    old = out.get(key, (10**12, -1))
                    out[key] = min(old[0], lo+bot+z*z), max(old[1], hi+top+z*z)
        table.append(out)
    return table


def extrema(table, n):
    M = 2*(n-1)
    @lru_cache(None)
    def build(k, key, index):
        if k == 1:
            return {()}
        trees = set()
        for i in range(1, k):
            j = k-i
            z = 2*j-1
            for a, ca in table[i].items():
                for b, cb in table[j].items():
                    if ca[index]+cb[index]+z*z != table[k][key][index]:
                        continue
                    if (*merge(a, b)[:2], max(a[2], b[2]+z)) == key:
                        for t, u in product(build(i, a, index), build(j, b, index)):
                            trees.add(tuple(sorted(t+(u,))))
        return trees

    low, high = {}, {}
    for key, (_, c) in table[n].items():
        h, d, x = key
        val = M*x-c
        if d not in low or val < low[d][0]:
            low[d] = val, set()
        if val == low[d][0]:
            low[d][1].update(map(canonical, build(n, key, 1)))
    for i in range(1, n):
        j = n-i
        z = 2*i-1
        for a, (c, _) in table[i].items():
            for b, (f, _) in table[j].items():
                d = merge(a, b)[1]
                val = M*min(a[2], b[2])+z*(M-z)-c-f
                if d not in high or val > high[d][0]:
                    high[d] = val, set()
                if val == high[d][0]:
                    for t, u in product(build(i, a, 0), build(j, b, 0)):
                        high[d][1].add(canonical(t+(u,)))
    return low, high


def main():
    table = recurrence(15)
    total = classes = 0
    print("n trees classes [d, count, min, max] scaled by 2m for d=4,5")
    for n in range(2, 16):
        rows = defaultdict(list)
        seen = {}
        for t in rooted(n):
            g = graph(t)
            dist = distances(g)
            ctr = centers(dist)
            if 0 not in ctr or any(code(g, v) < code(g, 0) for v in ctr):
                continue
            d = max(map(max, dist))
            F = objective(g, dist)
            shape = small_tree(g, d, ctr, F)
            rows[d].append((min(F), shape))
            key = code(g, 0)
            assert key not in seen
            seen[key] = (d, min(F))
        low, high = extrema(table, n)
        assert set(low) == set(high) == set(rows)
        for d, seq in rows.items():
            classifications(n-1, d, seq)
            for op, data in ((min, low), (max, high)):
                value = op(x for x, _ in seq)
                assert data[d] == (value, {k for k, pair in seen.items() if pair == (d, value)})
        total += len(seen)
        classes += len(rows)
        print(n, len(seen), len(rows), [(d, len(rows[d]), low[d][0], high[d][0])
                                       for d in (4, 5) if d in rows], flush=True)
    print("total", total, "classes", classes)


if __name__ == "__main__":
    main()
