"""Exact checks from supported permutations and the subset expansion."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from math import comb, factorial, prod


def graph(n, edges):
    adj = [set() for _ in range(n)]
    for a, b in edges:
        assert a != b and b not in adj[a]
        adj[a].add(b)
        adj[b].add(a)
    return adj


def edges_of(g):
    return [(i, j) for i, row in enumerate(g) for j in row if i < j]


def connected(g, skip=-1):
    todo = set(range(len(g))) - {skip}
    stack = [todo.pop()]
    while stack:
        adjacent = todo.intersection(g[stack.pop()])
        stack.extend(adjacent)
        todo -= adjacent
    return not todo


def codes(g):
    groups = defaultdict(list)
    for i, row in enumerate(g):
        groups[len(row)].append(i)
    for parts in product(*(permutations(groups[d]) for d in sorted(groups))):
        seq = sum(parts, ())
        yield tuple(int(j in g[i]) for i, j in combinations(seq, 2))


def two_connected(n):
    pairs = tuple(combinations(range(n), 2))
    seen = set()
    for size in range(n, len(pairs) + 1):
        for edges in combinations(pairs, size):
            g = graph(n, edges)
            if min(map(len, g)) < 2 or not all(connected(g, i) for i in range(n)):
                continue
            key = min(codes(g))
            if key not in seen:
                seen.add(key)
                yield g


def tutte_count(g):
    # T(1,0) by alternating connected spanning subgraphs.
    edges = edges_of(g)
    n = len(g)
    total = 0
    for size in range(n - 1, len(edges) + 1):
        for subset in combinations(edges, size):
            if connected(graph(n, subset)):
                total += (-1) ** (size - n + 1)
    return (total + 1) // 2


def supported(g):
    n = len(g)
    for p in permutations(range(n)):
        if any(i != j and j not in g[i] for i, j in enumerate(p)):
            continue
        fixed = sum(i == j for i, j in enumerate(p))
        done = set()
        cycles = 0
        for i in range(n):
            if i not in done:
                cycles += 1
                while i not in done:
                    done.add(i)
                    i = p[i]
        yield cycles, fixed, tuple((i, j) for i, j in enumerate(p) if i != j)


def rank(order):
    return tuple(order.index(i) for i in range(len(order)))


def polynomial(perms, order):
    r = rank(order)
    return Counter((c, f, sum(r[i] < r[j] for i, j in arcs))
                   for c, f, arcs in perms)


def distinct(g):
    # One vertex first by rotation. Pack the exact coefficient vector in
    # base > n!, with distinct digit positions for distinct triples.
    n = len(g)
    width = factorial(n).bit_length()
    perms = [(width * (c * (n + 1) + f) * (n + 1), arcs)
             for c, f, arcs in supported(g)]
    values = set()
    for tail in permutations(range(1, n)):
        r = rank((0,) + tail)
        value = 0
        for pos, arcs in perms:
            asc = sum(r[i] < r[j] for i, j in arcs)
            value += 1 << (pos + width * asc)
        values.add(value)
    return len(values)


def expand(b, data):
    paths = []
    next_id = b
    for a, z, length in data:
        path = [a] + list(range(next_id, next_id + length - 1)) + [z]
        paths.append(path)
        next_id += length - 1
    return graph(next_id, [edge for p in paths for edge in zip(p, p[1:])]), paths


def tuples(budget, low=1):
    if budget == 0:
        yield ()
    for length in range(low, budget + 2):
        for tail in tuples(budget - length + 1, max(2, length)):
            yield (length,) + tail


def census():
    for n in range(4, 7):
        winners = []
        count = 0
        for g in two_connected(n):
            count += 1
            d, bound = distinct(g), tutte_count(g)
            assert d <= bound
            if d == bound:
                winners.append(min(codes(g)))
        cycle = graph(n, [(i, (i+1) % n) for i in range(n)])
        chord = graph(n, edges_of(cycle) + [(0, 2)])
        assert set(winners) == {min(codes(cycle)), min(codes(chord))}
        assert count == {4: 3, 5: 10, 6: 56}[n]
        print('Census', n, count, 'passing', len(winners))
    for n in range(4, 9):
        count = passed = 0
        for lengths in tuples(n - 2):
            if len(lengths) < 3:
                continue
            g, _ = expand(2, [(0, 1, l) for l in lengths])
            d, bound = distinct(g), tutte_count(g)
            expected = (prod(lengths) - prod(l-1 for l in lengths)
                        + int(len({l % 2 for l in lengths}) == 1)) // 2
            assert bound == expected
            assert (d == bound) == (len(set(lengths)) == len(lengths)
                                    or lengths == (1, 2, 2))
            count += 1
            passed += d == bound
            print('Theta', lengths, 'N', bound, 'D', d)
        print('Theta totals', n, count, 'passing', passed)


def cycles(g):
    for length in range(3, len(g)+1):
        for c in permutations(range(len(g)), length):
            if c[0] == min(c) and c[1] < c[-1] and all(
                    c[i-1] in g[c[i]] for i in range(length)):
                yield c


def circulation(c, r):
    return sum(1 if r[c[i-1]] < r[v] else -1 for i, v in enumerate(c))


def reject(name, condition):
    if condition:
        raise AssertionError('negative control passed: ' + name)
    print('Rejected:', name)


def examples():
    for chords, left, right, expected in [
        ('02 03 04 26', '0123465', '0132456', (22, 21)),
        ('02 04', '0136542', '0143265', (9, 9))]:
        g = graph(7, [(i, (i+1) % 7) for i in range(7)] +
                  [tuple(map(int, e)) for e in chords.split()])
        orders = [tuple(map(int, t)) for t in (left, right)]
        perms = list(supported(g))
        a, b = [polynomial(perms, p) for p in orders]
        delta = {k: a[k]-b[k] for k in a.keys() | b.keys() if a[k] != b[k]}
        counts = (tutte_count(g), distinct(g))
        assert counts == expected
        print('Chords', chords, 'N,D', counts, 'difference', dict(sorted(delta.items())))
        rows = []
        for c in cycles(g):
            h, j = (circulation(c, rank(o)) for o in orders)
            rem = [str(i)+str(k) for i, k in sorted(edges_of(g)) if i not in c and k not in c]
            rows.append((''.join(map(str, c)), h, j, ','.join(rem)))
        print('Cycle, signed sums, complement edges')
        for cycle, first, second, complement in rows:
            print(cycle, first, second, complement or '-')
        signed = {cycle: (first, second) for cycle, first, second, _ in rows}
        if counts == (9, 9):
            assert signed == {
                '012': (1, 1), '01234': (1, -1), '0123456': (-1, -1),
                '0234': (0, -2), '023456': (-2, -2), '0456': (-2, 0)}
        else:
            assert {c: pair for c, pair in signed.items() if abs(pair[0]) != abs(pair[1])} == {
                '0123': (2, 0), '0234': (2, 0), '0326': (0, 2), '0456': (0, 2),
                '01234': (3, 1), '03456': (1, 3), '012654': (2, 0), '026543': (0, -2)}
        assert sorted((len(c), abs(h)) for c,h,j,e in rows) == sorted(
            (len(c), abs(j)) for c,h,j,e in rows)
        if counts == (22, 21):
            assert len(set(codes(g))) == prod(factorial(m) for m in
                                              Counter(map(len, g)).values())
            assert not delta and len(rows) == 20
            reject('equal polynomials imply equal absolute circulations',
                   all(abs(h) == abs(j) for c,h,j,e in rows))
        else:
            assert delta == {(3,1,2): 1, (3,1,3): -2, (3,1,4): 1}
            reject('single-cycle distributions suffice', a == b)


def direct(g, m, order):
    # Expand the transformed polynomial as a Laurent coefficient dictionary.
    n = len(g)
    out = Counter()
    for (c, f, a), count in polynomial(supported(g), order).items():
        for i in range(m+1):
            for j in range(f+1):
                key = (n+f-2*c, 2*a-n+f, n-f+2*(i+j))
                out[key] += count * (-1)**(c-f+i) * comb(m,i) * comb(f,j)
    return {key: value for key, value in out.items() if value}


def core(paths, b, order, loop_weight=2):
    r = rank(order)
    m = len(paths)
    out = Counter()
    for state in product((0,1,-1), repeat=m):
        used = [i for i, x in enumerate(state) if x]
        arcs = [(paths[i][::state[i]][0], paths[i][::state[i]][-1]) for i in used]
        succ = dict(arcs)
        if len(succ) != len(arcs) or set(succ) != {v for u,v in arcs}:
            continue
        free = set(range(b)) - set(succ)
        k = 0
        while succ:
            v = next(iter(succ))
            k += 1
            while v in succ:
                v = succ.pop(v)
        length = sum(len(paths[i])-1 for i in used)
        h = sum(state[i]*sum(1 if r[u]<r[v] else -1
                             for u,v in zip(paths[i], paths[i][1:])) for i in used)
        rest = [i for i,x in enumerate(state) if not x]
        for bits in product((0,1), repeat=len(rest)):
            deg = [Counter(),Counter()]
            shift = 0
            for i,bit in zip(rest,bits):
                p = paths[i]
                shift += bit*(len(p)-1)
                deg[bit][p[0]] += 1
                deg[bit][p[-1]] += loop_weight-1 if p[0]==p[-1] else 1
            factors = [(1,-1)] * len(used) + [(1-deg[1][v],1-deg[0][v]) for v in free]
            poly = [(-1)**(k+sum(bits))]
            for a,beta in factors:
                result = [0]*(len(poly)+1)
                for j,x in enumerate(poly):
                    result[j] += a*x
                    result[j+1] += beta*x
                poly = result
            for j,x in enumerate(poly):
                out[length-2*k,h,length+2*(shift+j)] += x
    return {key: value for key, value in out.items() if value}


def feasible(g):
    # Enumerate the circulation lattice in coordinates from a spanning tree.
    tree = graph(len(g), [])
    chords = []
    for u,v in sorted(edges_of(g)):
        reached = {u}
        for _ in g:
            reached.update(set().union(*(tree[i] for i in reached)))
        if v in reached:
            chords.append((u,v))
        else:
            tree[u].add(v)
            tree[v].add(u)
    cs = list(cycles(g))
    matrix = []
    for c in cs:
        arcs = set(zip(c, c[1:]+c[:1]))
        matrix.append([int((u,v) in arcs)-int((v,u) in arcs) for u,v in chords])
    ranges = []
    for i in range(len(chords)):
        length, = [len(c) for c,row in zip(cs,matrix) if row[i] and sum(map(abs,row)) == 1]
        ranges.append(range(2-length,length,2))
    predicted = set()
    relaxed = set()
    for coords in product(*ranges):
        values = tuple(sum(a*b for a,b in zip(coords,row)) for row in matrix)
        if all(abs(h) <= len(c) for c,h in zip(cs,values)):
            relaxed.add(values)
            if all(abs(h) < len(c) and (h-len(c)) % 2 == 0 for c,h in zip(cs,values)):
                predicted.add(values)
    observed = set()
    for p in permutations(range(len(g))):
        r = rank(p)
        observed.add(tuple(circulation(c,r) for c in cs))
    assert observed == predicted
    return len(observed), len(relaxed - observed)


def identities():
    cases = [
        (1, [(0,0,3),(0,0,4)]),
        (2, [(0,0,3),(0,1,2),(1,1,3)]),
        (2, [(0,1,l) for l in (1,2,3,4)]),
        (4, [(0,1,2),(1,2,1),(2,0,1),(0,3,2),(2,3,1),(1,3,1)]),
        (3, [(0,1,1),(0,1,2),(0,1,3),(1,2,2)]),
        (3, [(0,1,1),(0,1,2),(0,1,3)]),
        (2, [(0,1,2)]*3),
        (2, [(0,0,3),(1,1,3),(0,1,1),(0,1,3)])]
    for i,(b,data) in enumerate(cases):
        g,paths = expand(b,data)
        n = len(g)
        for order in [tuple(range(n)),tuple(range(0,n,2))+tuple(range(1,n,2))]:
            a = direct(g,len(paths),order)
            assert a == core(paths,b,order)
            if i == 0 and order == tuple(range(n)):
                reject('count a loop once in the degree', a == core(paths,b,order,1))
        count, extra = feasible(g)
        print('Formal identity', i+1, 'vertices', n, 'two orders OK, vectors', count,
              'extra with relaxed bounds', extra)
        if i == 6:
            reject('allow saturation on nonfundamental cycles', extra == 0)
    g,paths = expand(*cases[-1])
    types = set()
    for c, f, arcs in supported(g):
        if (c,f,sum(i<j for i,j in arcs)) == (4,2,3):
            types.add(sum((j,i) not in arcs for i,j in arcs))
    assert {4,6} <= types
    reject('a monomial fixes the number of long cycles', len(types)==1)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    census()
    examples()
    identities()
