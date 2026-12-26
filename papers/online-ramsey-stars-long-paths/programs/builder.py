"""Builder strategy of Theorem 2 against several Painters; checks the move count."""
import random, itertools

def run(k, n, painter, rng):
    D = k-1
    red = []; deg = []; bdeg = []; comp = []; asked = set(); moves = 0
    def new():
        deg.append(0); bdeg.append(0); comp.append(len(comp)); return len(comp)-1
    def find(x):
        while comp[x] != x: comp[x] = comp[comp[x]]; x = comp[x]
        return x
    def ask(a, b):
        nonlocal moves
        assert frozenset((a, b)) not in asked
        asked.add(frozenset((a, b))); moves += 1
        col = 'blue' if (deg[a] >= D or deg[b] >= D) else painter(a, b, deg, rng)
        if col == 'red': deg[a] += 1; deg[b] += 1
        else: bdeg[a] += 1; bdeg[b] += 1; comp[find(a)] = find(b)
        return col
    new(); v, p = 1, 1
    pool = [0]                                   # available vertices
    while True:
        pool = [x for x in pool if bdeg[x] < 2 and deg[x] < D]
        pair = next(((a, b) for a, b in itertools.combinations(pool, 2)
                     if find(a) != find(b) and frozenset((a, b)) not in asked), None)
        if pair:
            if ask(*pair) == 'blue': p -= 1
        elif v+p-1 < n:
            assert len(pool) <= D+1
            pool.append(new()); v += 1; p += 1
        else:
            break
    assert n <= v+p-1 <= n+1
    nb = {}
    for e in asked:
        pass
    # ends of the paths
    verts = range(v)
    paths = {}
    for x in verts: paths.setdefault(find(x), []).append(x)
    ends = [[x for x in c if bdeg[x] < 2] for c in paths.values()]
    assert len(ends) == p
    def bridge(a, b):
        if deg[a] >= D and deg[b] >= D:
            w = new(); assert ask(a, w) == 'blue' and ask(b, w) == 'blue'
        else:
            good = []
            for _ in range(2*k-1):
                w = new()
                if ask(a, w) == 'blue': good.append(w)
                if len(good) == k: break
            assert len(good) == k
            assert any(ask(b, w) == 'blue' for w in good)
    left = ends[0]
    head, tail = left[0], left[-1]
    for e in ends[1:]:
        bridge(tail, e[0]); tail = e[-1]
    M = v+p-1
    return moves, M

painters = {
    'random': lambda a, b, d, r: 'red' if r.random() < .5 else 'blue',
    'always red while legal': lambda a, b, d, r: 'red',
    'mostly red': lambda a, b, d, r: 'red' if r.random() < .85 else 'blue',
    'mostly blue': lambda a, b, d, r: 'red' if r.random() < .15 else 'blue',
}
for k in (4, 5, 6):
    for name, f in painters.items():
        rng = random.Random(7)
        ex = []
        for n in (200, 800, 2000):
            moves, M = run(k, n, f, rng)
            ex.append(round(moves - (M-1) - (k-2)*(M+1)/2, 1))
        print(f"k={k}, {name}: moves - [(M-1)+(k-2)(M+1)/2] for n=200,800,2000: {ex}", flush=True)
