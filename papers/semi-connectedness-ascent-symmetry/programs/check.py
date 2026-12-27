"""Enumerate optimal orders, then count compatible ties and shuffles."""
from collections import Counter
from hashlib import sha256
from itertools import combinations, permutations, product


def orders(n, edges):
    score = {w: sum(w.index(i) < w.index(j) for i, j in edges)
             for w in permutations(range(n))}
    best = max(score.values())
    return [w for w in score if score[w] == best]


def strong(n, edges):
    for direction in (edges, [(v, u) for u, v in edges]):
        seen = {0}
        for _ in range(n):
            seen.update([v for u, v in direction if u in seen])
        if len(seen) != n:
            return False
    return True


def components(n):
    """Keep all labels for the counts, one copy per orbit for further work."""
    count = Counter()
    classes = Counter()
    seen = set()
    terminals = []
    for digits in product(range(3), repeat=n*(n-1)//2):
        edges = [(i, j) if d == 1 else (j, i)
                 for (i, j), d in zip(combinations(range(n), 2), digits) if d]
        if not strong(n, edges):
            continue
        key = tuple(sorted(edges))
        if key in seen:
            continue
        orbit = {tuple(sorted((p[i], p[j]) for i, j in edges))
                 for p in permutations(range(n))}
        seen.update(orbit)
        words = orders(n, edges)
        pairs = {w[:2] for w in words if w[0] < w[1] and (w[0], w[1]) not in edges}
        assert all(any((i, j) in edges for i, j in combinations(w[:3], 2))
                   for w in words)
        count[len(pairs)] += len(orbit)
        classes[len(pairs)] += 1
        if n <= 4:
            assert all((w[0], w[1]) in edges and (w[-2], w[-1]) in edges for w in words)
        if n == 5 and len(pairs) >= 2:
            lasts = {w[-1] for w in words}
            chains = []
            for pair in sorted(pairs):
                tails = [w[2:] for w in words if w[:2] == pair]
                if len(tails) == 1:
                    assert all(e in edges for e in zip(tails[0], tails[0][1:]))
                    chains.append(set(pair))
                else:
                    assert any(e not in edges for w in tails for e in zip(w,w[1:]))
            assert len(chains) <= 2
            assert all(not lasts <= a | b for a, b in combinations(chains, 2))
            front = [p for p in pairs if any(w[:2]==p and (w[2],w[3]) not in edges
                                             for w in words)]
            assert len(front) == int(len(pairs)==4)
            if front:
                assert not (chains[0] & chains[1])
            terminals.append((edges, words))
    print(n, 'vertices, labeled and unlabeled by initial pair count',
          sorted(count.items()), sorted(classes.items()))
    return terminals


def vector(data, x, y):
    # Each triple of gaps determines one strict order. Record mergeable neighbors.
    v = [0]*7
    for w, t, ties in data:
        r = next((i for i in range(t) if x >> w[i] & 1), t)
        s = next((i for i in range(t) if y >> w[i] & 1), t)
        for i in range(r+1):
            for j in range(i, s+1):
                # x and y tie only with the next terminal letter.
                if i < j and i < r:
                    v[i] += t-j+1
                if j < s and j < t:
                    v[j+1] += t-j
                for k in range(j, t):
                    v[k+2] += 1
                for k in range(j, t+1):
                    for h in ties:
                        if h+1 not in (i, j, k):
                            v[h+(i <= h)+(j <= h)+(k <= h)] += 1
    return v


def test_tail(edges, words):
    cache = {}
    # Terminal is the reverse of the listed graph.
    starters = {w[-1] for w in words}
    checked = forks = 0
    digest = sha256()
    fork_digest = sha256()
    for q in range(1, 32):
        data = []
        for order in words:
            w = order[::-1]
            t = next(i for i in range(5) if q >> w[i] & 1)
            ties = [i for i in range(4) if w[i] < w[i+1] and (w[i+1], w[i]) not in edges]
            data.append((w, t, ties))
        seen = {}
        vectors = cache[q] = {}
        for x, y in product(range(32), repeat=2):
            v = vector(data,x,y)
            vectors[x,y] = v
            digest.update(bytes(str(tuple(v)), "ascii"))
            delta = tuple(a-v[0] for a in v[1:])
            opposite = tuple(-a for a in delta)
            assert any(delta) or v[0] < len(words)
            if opposite in seen:
                assert seen[opposite]+v[0] < 2*len(words)
            seen[delta] = max(seen.get(delta,0), v[0])
            checked += 1
    for q in range(1,32):
        vectors = cache[q]
        gap_count = sum(1+next(i for i in range(5) if q >> w[i] & 1)
                        for w in (order[::-1] for order in words))
        seen = {}
        for v in vectors.values():
            delta = tuple(a-v[0] for a in v[1:])
            seen[delta] = max(seen.get(delta,0),v[0])
        # After two internal pairs, concatenate y,a,b or y,b,a.
        # If y and a are unrelated also allow a,y,b and a tie y,a.
        for p in range(1,32):
            if any(not ((p|q) >> i & 1) for i in starters):
                continue
            for h in range(32):
                for free in (False,True):
                    f = [a+b for a,b in zip(vectors[h,p],cache[p][h,q])]
                    f[1] += len(words)  # a and b tied immediately after y
                    if free:
                        f = [a+b for a,b in zip(f,vectors[p,h])]
                        f[0] += gap_count
                    fork_digest.update(bytes(str(tuple(f)), "ascii"))
                    key = tuple(f[0]-i for i in f[1:])
                    assert any(key) or f[0] < 6*len(words)
                    if key in seen:
                        assert seen[key]+f[0] < 6*len(words)
                    forks += 1
    print('reversed' , ' '.join(sorted(str(i)+str(j) for i,j in edges)),
          'chain', checked, 'fork', forks, 'survivors', 0)
    print(digest.hexdigest())
    print(fork_digest.hexdigest())


def middle():
    cycle = [(0,1),(1,2),(2,3),(3,0)]
    # The second chain consists of a triangle, a singleton and a triangle.
    tested = 0
    uniform = 0
    for chords in ([], [(0,2)], [(0,2),(1,3)]):
        words = orders(4, cycle+chords)
        for v, u in permutations(range(4), 2):
            for inputs, outputs in product(range(1,8), repeat=2):
                counts = Counter()
                for c, d, w in product(range(3), range(3), words):
                    lo = max(i+1 for i in range(3) if inputs >> ((i+c)%3) & 1)
                    hi = min(i+4 for i in range(3) if outputs >> ((i+d)%3) & 1)
                    # Choose the three levels occupied by the long chain alone.
                    for alone in combinations(range(7), 3):
                        slots = [i for i in range(7) if i not in alone]
                        if slots[w.index(v)] >= lo and slots[w.index(u)] < hi:
                            counts[alone] += 1
                if counts and len({counts[a] for a in combinations(range(7),3)}) == 1:
                    uniform += 1
                    three = Counter()
                    for c, d, w in product(range(3), range(3), words):
                        lo = max(i+1 for i in range(3) if inputs >> ((i+c)%3) & 1)
                        hi = min(i+4 for i in range(3) if outputs >> ((i+d)%3) & 1)
                        for gaps in combinations(range(8), 4):
                            for extra in gaps:
                                long = [i for i in range(8) if i != extra]
                                short = gaps
                                if short[w.index(v)] > long[lo-1] and short[w.index(u)] < long[hi]:
                                    three[tuple(i for i in short if i != extra)] += 1
                    assert len({three[a] for a in combinations(range(8),3)}) > 1
                tested += 1
    print('middle tested', tested, 'uniform for four pairs', uniform, 'also for three', 0)


def controls():
    def one(n, edges):
        return [sum((w[i],w[i+1]) not in edges and w[i]<w[i+1] for w in orders(n,edges))
                for i in range(n-1)]
    assert one(3, [(0,1),(0,2)]) == [0,1]
    assert one(4, [(0,1),(0,2),(1,3),(2,3)]) == [0,1,0]
    assert one(3, [(0,1),(1,2),(2,0)]) == [0,0]
    assert one(4, []) == [12,12,12]
    # A constant vector can still be too small to come from the fork.
    e = [tuple(map(int,a)) for a in '01 02 12 23 24 30 41'.split()]
    for mask, expected in [(14,[2]*7),(16,[55,55,55,52,46,40,40])]:
        data = []
        for word in orders(5,e):
            w = word[::-1]
            t = next(i for i in range(5) if mask >> w[i] & 1)
            ties = [i for i in range(4) if w[i] < w[i+1] and (w[i+1],w[i]) not in e]
            data.append((w,t,ties))
        assert vector(data,0,0) == expected
    print('controls passed')


if __name__ == '__main__':
    controls()
    components(3)
    components(4)
    for graph, words in components(5):
        test_tail(graph, words)
    middle()
