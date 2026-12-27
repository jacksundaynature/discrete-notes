"""Exact closed walks and elementary-basis determinant certificates."""
from collections import Counter, defaultdict
from itertools import product
from functools import lru_cache

colors = range(3)
zero = (0, 0, 0)
one = Counter({zero: 1})
units = [tuple(int(i == j) for j in colors) for i in colors]


def require(ok):
    if not ok:
        raise ValueError("certificate mismatch")


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def mul(p, q):
    r = Counter()
    for a, c in p.items():
        for b, d in q.items():
            r[add(a, b)] += c * d
    return r


def accumulate(p, q, scale=1):
    for a, c in q.items():
        p[a] += c * scale
        if not p[a]:
            del p[a]
    return p


@lru_cache(None)
def basis(i, j, k):
    if i:
        return mul(Counter(units), basis(i-1, j, k))
    if j:
        return mul(Counter(tuple(1-u for u in m) for m in units),
                   basis(0, j-1, k))
    return Counter({(k, k, k): 1})


def elementary(p):
    p = p.copy()
    ans = Counter()
    while p:
        a, b, c = max(p)
        require(a >= b >= c >= 0)
        key = a-b, b-c, c
        ans[key] = p[a, b, c]
        accumulate(p, basis(*key), -ans[key])
    return ans


def matrix(q, sheets):
    # Each site stores the incoming short and all q live long edges,
    # listed by remaining travel time. Derive the legal states directly.
    sites = [w for w in product(colors, repeat=q+1) if w[0] != w[1]]
    states = [s for s in product(sites, repeat=sheets)
              if all(sum(w.count(i) for w in s) == sheets*(q+1)//3
                     for i in colors)]
    # The short color can be reconstructed from the total for a single
    # sheet. For two sheets, keep the full incoming pair until compression.
    def key(s):
        return tuple((3-w[0]-w[1], *w[2:]) for w in s)
    edges = {}
    for s in states:
        u = key(s)
        row = []
        for pick in product(range(2), repeat=sheets):
            new = tuple((w[1-pick[j]], *w[2:], s[j-1][pick[j-1]])
                        for j, w in enumerate(s))
            if all(w[0] != w[1] for w in new):
                weight = tuple(sum(w[-1] == i for w in new) for i in colors)
                row.append((key(new), weight))
        if u in edges:
            require(sorted(row) == sorted(edges[u]))
        edges[u] = row
    return edges


def walks(edges, n, twist=False, divisor=1):
    traces = [Counter() for _ in range(n+1)]
    for start in edges:
        stop = start[::-1] if twist else start
        paths = {start: Counter({zero: 1})}
        for h in range(1, n+1):
            nxt = defaultdict(Counter)
            for u, poly in paths.items():
                for v, inc in edges[u]:
                    dest = nxt[v]
                    for (a,b,c), count in poly.items():
                        dest[a+inc[0], b+inc[1], c+inc[2]] += count
            paths = nxt
            for m, count in paths.get(stop, {}).items():
                require(all(i % divisor == 0 for i in m))
                traces[h][tuple(i//divisor for i in m)] += count
    return list(map(elementary, traces))


def determinant(traces):
    coeff = [one]
    for n in range(1, len(traces)):
        p = Counter()
        for j in range(1, n+1):
            accumulate(p, mul(traces[j], coeff[n-j]), -1)
        require(all(c % n == 0 for c in p.values()))
        coeff.append(Counter({m:c//n for m,c in p.items() if c}))
    return coeff


def combine(*terms):
    p = Counter()
    for mult, poly in terms:
        accumulate(p, poly, mult)
    return p


def single(q):
    edges = matrix(q, 1)
    n = len(edges)
    det = determinant(walks(edges, n))
    d = combine(*[(1, p) for p in det])
    if q == 2:
        require(d == {(0,0,0):1, (0,1,0):-1, (0,0,1):-2})
    else:
        # Time is recovered as the weighted elementary degree.
        # Coordinates here are exponents of e1, e2 and e3.
        p = Counter({zero:1, (0,0,1):-1, (0,0,2):-1, (0,0,3):-2,
                     (1,0,3):-1, (0,1,2):-1})
        r = Counter({zero:1, (0,0,1):-1, (0,0,2):-2, (0,0,3):-9,
                     (0,0,5):-3, (0,0,6):-12, (0,0,7):-23, (0,0,8):-72,
                     (1,0,3):-1, (1,0,6):-1, (0,2,4):-1,
                     (0,1,3):-3, (0,1,4):-2})
        residual = accumulate(mul(p,r), d, -1)
        require(len(residual) == 23 and sum(residual.values()) == 653)
        for (i,j,k), c in sorted(residual.items()):
            require(c > 0 and k >= 3*i+2*j)
            print("X,Y,u powers", i,j,k-3*i-2*j, "coefficient", c)
    print("steps", 1, q, "states", n, "arcs", sum(map(len,edges.values())),
          "determinant terms", len(d))


def double():
    edges = matrix(2, 2)
    require(len(edges) == 15)
    a = walks(edges, 9, False, 2)
    b = walks(edges, 9, True, 2)
    for sign, dim in [(1,9), (-1,6)]:
        projected = []
        for p,q in zip(a,b):
            s = combine((1,p),(sign,q))
            require(all(v % 2 == 0 for v in s.values()))
            projected.append(Counter({m:v//2 for m,v in s.items()}))
        d = determinant(projected[:dim+1])
        expected = ({zero:1, (0,1,0):-2, (0,0,1):-8, (0,2,0):1,
                     (0,1,1):8, (1,0,2):-8, (0,1,2):-4, (0,0,3):16}
                    if sign == 1 else {zero:1, (0,1,0):1, (0,0,2):-4})
        require(combine(*[(1,p) for p in d]) == expected)
        print("sheets sign",sign,"dimension",dim,"determinant",sorted(expected.items()))
    require(a[6] == {(0,3,0):2,(0,0,2):216})
    require(b[6] == {(0,3,0):6,(0,0,2):168})


if __name__ == "__main__":
    single(2)
    single(5)
    double()
    for bad in [{(3,0,0):1,(0,3,0):1,(0,0,3):1},
                {m:1 if m != (1,1,1) else 2 for m in product(colors,repeat=3)
                 if sum(m)==3}]:
        e = elementary(Counter(bad))
        require(min(e.values()) < 0)
        print("negative control rejected", sorted(e.items()))
