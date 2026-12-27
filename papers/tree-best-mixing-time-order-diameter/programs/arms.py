"""Check the long-path optimization by a subset recurrence on volumes."""
from small import maximum
from trees import distances, objective


def arm(j, t):
    u, r = divmod((t+(j-t)%2-j*j)//2, j)
    return tuple(2*i+1+2*u+2*(i >= j-r) for i in range(j))


def sq(xs):
    return sum(x*x for x in xs)


def balanced(m, d):
    a = (d-3)//2
    b = d-3-a
    base = m*m+m+d-2-int(m%2 == 0)
    vals = [(base+2*m*t-sq(arm(a, t))-sq(arm(b, t)), t) for t in range(m*a+1)]
    best = max(vals)[0]
    return best, {t for value, t in vals if value == best}


def subsets(m, length):
    # Distinct odd entries in [3, 2m-3], exact sum, minimum cost.
    layers = [{0: 0}]+[{} for j in range(length)]
    for w in range(3, 2*m-2, 2):
        for j in range(length, 0, -1):
            layer = layers[j]
            for t, c in layers[j-1].items():
                layer[t+w] = min(layer.get(t+w, 10**15), c+w*w)
    for j in range(1, length+1):
        for t, c in layers[j].items():
            r = ((t-j*j)//2)%j
            assert c == sq(arm(j, t)), (j, t, c, arm(j, t))
            assert j*c == t*t+j*j*(j*j-1)//3+4*r*(j-r)*(j+1)
    return layers


def relaxed(m, d, layers):
    best = m*m
    ties = set()
    for D in range(3, d+1):
        for i in range((D-3)//2+1):
            j = D-3-i
            for u, c in layers[i].items():
                for v, f in layers[j].items():
                    value = m*m+m+D-2-int(m%2 == 0)+2*m*min(u, v)-c-f
                    if value > best:
                        best = value
                        ties.clear()
                    if value == best:
                        ties.add((D, i, j, u, v))
    return best, ties


def realize(m, d, t, z):
    a = (d-3)//2
    b = d-3-a
    w = (1,)+arm(a, t)+(z,)+tuple(2*m-x for x in reversed(arm(b, t)))+(2*m-1,)
    counts = [(y-x)//2-1 for x, y in zip(w, w[1:])]
    assert min(counts) >= 0 and sum(counts) == m-d
    g = [[] for _ in range(m+1)]
    def join(v, u):
        g[v].append(u)
        g[u].append(v)
    for i in range(d):
        join(i, i+1)
    k = d+1
    for i, count in enumerate(counts, 1):
        for _ in range(count):
            join(i, k)
            k += 1
    rows = distances(g)
    assert max(map(max, rows)) == d
    return min(objective(g, rows)), w, counts


if __name__ == '__main__':
    for t in range(73):
        k = (t+1)//2
        extra = 2 if k%2 == 0 else 8
        exact = 144*t-sq(arm(1, t))-sq(arm(2, t))
        linear = 292*k-145 if t%2 else 284*k-1
        assert exact == -6*k*k+linear-extra
    assert balanced(72, 6) == (8664, {47})
    for d in range(5, 11):
        for m in (12*d, 12*d+1):
            a = (d-3)//2
            b = d-3-a
            best, ticks = balanced(m, d)
            expected = {(d, a, b, sum(arm(a, t)), sum(arm(b, t))) for t in ticks}
            assert relaxed(m, d, subsets(m, d-3)) == (best, expected)
            for t in sorted(ticks):
                for z in sorted({m-1+m%2, m+1-m%2}):
                    value, w, counts = realize(m, d, t, z)
                    assert value == best
                    if (m, d) == (72, 6):
                        print("volumes", w, "extra leaves", counts)
            print("d", d, "m", m, "scaled maximum", best, "t", sorted(ticks), flush=True)
    for m in range(50, 501):
        assert balanced(m, 5)[0] == maximum(m)
    print("Diameter five maximum agrees for m=50..500")
