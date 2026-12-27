"""Finite enumeration of residual rooted states using a hitting-time budget."""
from functools import lru_cache
from small import winners
from trees import graph, distances, objective, recurrence, side


def G(j):
    return (j**3-4*j)//3+j*(j%2)


def bound(d):
    h, l = (d+1)//2, d//2
    a = (h*h+1)//2
    return G(h)+G(l)+l*(2*a-l*l-l%2)+2*(a-1)**2


def construction(d, m):
    h, l = (d+1)//2, d//2
    a = (h*h+1)//2
    count, r = divmod(m-d, a)
    def path(k):
        t = ()
        for _ in range(k-1):
            t = (t,)
        return t
    tree = (path(h), path(l))+(((),)*(a-1),)*count+((),)*r
    g = graph(tree)
    dist = distances(g)
    assert max(map(max, dist)) == d
    k, x, c = side(g, 0)
    assert k == m+1 and x <= 2*a
    assert 2*m*(2*a)-c == 3*m+2*(bound(d)-2*(a-1)*(a-1-r))
    return tree


def templates(d, cap):
    # The subtree root is at depth depth. Its own cost is charged by its
    # parent. budget is the remaining allowance after reaching this root.
    @lru_cache(None)
    def forest(depth, budget, count):
        if count == 0:
            return {(0, 0): 0}
        if depth == d-2 or budget < 1:
            return {}
        out = {}
        limit = min(count, (budget+1)//2)
        if depth == 0:
            limit = min(limit, budget//2-1)
        for p in range(1, limit+1):
            remaining = budget-(2*p-1)
            first = remaining+depth-1
            if first > cap or (depth == 0 and first+p-1 > cap):
                continue
            branch = forest(depth+1, remaining, p-1)
            if not branch:
                continue
            rest = forest(depth, budget, count-p)
            for (g, e), v in branch.items():
                for (h, f), w in rest.items():
                    height = max(g+1, h)
                    diam = max(e, f, g+1+h)
                    loss = first+v+w
                    if diam <= d and loss <= cap:
                        key = height, diam
                        out[key] = min(out.get(key, cap+1), loss)
        return out

    values = {}
    for a in range(2, 3*cap//2+1):
        for r in range(1, cap+1):
            for (h, D), loss in forest(0, 2*a, r).items():
                if max(D, h+2) == d:
                    key = a, r%a
                    values[key] = min(values.get(key, cap+1), loss)
        forest.cache_clear()
    return values


def evaluate(values, m):
    return min(v for (a, rem), v in values.items() if m%a == rem)


if __name__ == '__main__':
    for d in range(5, 13):
        a = (((d+1)//2)**2+1)//2
        for m in range(d, d+2*a+1):
            construction(d, m)
        for j in range(d+1):
            assert G(j) == sum((j-i)**2+i-2+j%2 for i in range(1, j+1))
    print("Construction checked for d=5..12, each remainder, zero to two full branches")
    assert [G(j)+G(6-j) for j in range(4)] == [64, 40, 16, 16]
    table = recurrence(17)
    assert min(32*x-c for (h, d, x), (_, c) in table[17].items() if d == 6) == 80
    for m in range(16, 102, 5):
        g = graph(construction(6, m))
        assert min(objective(g, distances(g))) == 3*m+32
    print("d=6 m=16 exact recurrence minimum 80 scaled, constructions m=16,21,...,101")
    for d, cap in [(5, 20), (6, bound(6))]:
        values = templates(d, cap)
        print("d", d, "cap", cap, "attainable (a,residue) with cost at most cap", len(values))
        if d == 5:
            for m in range(21, 21+2520):
                assert evaluate(values, m) == winners(m)[0]
            print("d=5 template minimum agrees for m=21..2540")
        else:
            for m in range(51, 502, 5):
                assert evaluate(values, m) == 16
            print("d=6 template minimum 16 for m=51,56,...,501")
