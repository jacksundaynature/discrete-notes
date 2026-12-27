"""Seed-pair backward induction, labeled vertices, and finite checks."""
from functools import lru_cache
from itertools import product
from pathlib import Path
import sys


def graph(n, edges):
    adj = [0] * n
    for i, j in edges:
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    return tuple(adj)


def path(n):
    return graph(n, [(i, i+1) for i in range(n-1)])


def join(g, h):
    left, right = (1 << len(g))-1, ((1 << len(h))-1) << len(g)
    return tuple(x | right for x in g) + tuple((x << len(g)) | left for x in h)


def clique(n):
    return tuple(((1 << n)-1) ^ (1 << i) for i in range(n))


def moves(adj, a, b, extra=0, mutation=''):
    white = ((1 << len(adj))-1) ^ (a | b)
    own, other = set(), set()
    for i, neighbors in enumerate(adj):
        available = white & neighbors
        if available and available & (available-1) == 0:
            if a >> i & 1:
                own.add(available)
            if b >> i & 1:
                other.add(available)
    if white and white & (white-1) == 0:
        if extra & 1:
            own.add(white)
        if extra & 2:
            other.add(white)
    seeds = {1 << i for i in range(len(adj)) if white >> i & 1} - own
    safe = seeds - other
    if mutation == 'allow blocking':
        safe = seeds
    if mutation == 'ban blocking':
        seeds = safe
    return own, safe or seeds


def solver(adj, mutation=''):
    @lru_cache(None)
    def outcomes(a=0, b=0, extra=0):
        if (a | b) == (1 << len(adj))-1:
            return ((0, 0),)
        forces, seeds = moves(adj, a, b, extra, mutation)
        options = set()
        swap = ((extra & 1) << 1) + (extra >> 1)
        for v in seeds | forces:
            for first, second in outcomes(b, a | v, swap):
                options.add((second + (v in seeds), first))
        cost = min(x for x, y in options)
        ties = tuple(sorted(pair for pair in options if pair[0] == cost))
        return ties[-1:] if mutation == 'discard ties' else ties
    return outcomes


def colorings(n):
    for colors in product(range(3), repeat=n):
        yield tuple(sum(1 << i for i, c in enumerate(colors) if c == k)
                    for k in (1, 2))


def check_rows():
    rows = Path('output/audit.txt').read_text().splitlines()
    seen = 0
    for line in rows:
        if not line.startswith('graph '):
            continue
        fields = line.split()
        adj = tuple(map(int, fields[1:-6]))
        n = len(adj)
        assert all(0 <= s < 1 << n and not s >> i & 1
                   for i, s in enumerate(adj))
        assert all((s >> j & 1) == (t >> i & 1)
                   for i, s in enumerate(adj) for j, t in enumerate(adj))
        solve = solver(adj)
        f = n - min(map(sum, solve()))
        assert fields[-6] == 'f=' + str(f)
        # Ordinary closure in parallel rounds, taking all possible targets.
        idle_max = 0
        for w in range(1 << n):
            if not any(not w >> i & 1 and not s & w for i, s in enumerate(adj)):
                continue
            left = w
            while left:
                forced, _ = moves(adj, (1 << n)-1-left, 0)
                if not forced:
                    break
                left -= sum(forced)
            if not left:
                idle_max = max(idle_max, bin(w).count('1'))
        assert fields[-5] == 'I=' + str(idle_max) and idle_max > f
        for flags in (1, 2, 3):
            R = D = 0
            for a, b in colorings(n):
                white = ((1 << n)-1) ^ (a | b)
                count = bin(white).count('1') - min(map(sum, solve(a, b, flags)))
                R = max(R, count)
                if any(not white >> i & 1 and not s & white
                       for i, s in enumerate(adj)):
                    D = max(D, count)
            assert fields[-4+flags] == f'{R},{D}' and R <= f+1 and D <= f
        solve.cache_clear()
        seen += 1
    assert seen == 7
    print('All seven rows agree with full seed sets and ordinary closure.')


def layers(filename):
    trace = {}
    for line in Path(filename).read_text().splitlines():
        t, a, b, off, on = map(int, line.split())
        trace[t,a,b] = (off, on)
    assert len(trace) == 5*3**7
    # Use a literal graph with t white universal vertices and one extra
    # precolored universal vertex for each set flag. No orbit reduction.
    core = path(5) + (0, 0)
    states = list(colorings(7))
    flags = (3, 1, 2, 0)
    tables = []
    for t in range(1, 6):
        table = {}
        for flag in flags:
            p, q = flag & 1, flag >> 1
            size = t+p+q
            solve = solver(join(core, clique(size)))
            for a, b in states:
                blue = a | (p << (7+t))
                red = b | (q << (7+t+p))
                table[a, b, flag] = solve(blue, red, 0)
                remaining = t+7-bin(a|b).count('1')
                last = 1 if remaining % 2 else 2
                packed = trace[t,a,b][int(bool(last & flag))]
                pairs = sorted((packed//1024, k) for k in range(10) if packed >> k & 1)
                actual = sorted(((remaining+1)//2-x, remaining//2-y)
                                for x,y in table[a,b,flag])
                assert pairs == actual, (t,a,b,flag,pairs,actual)
            solve.cache_clear()
        # Both t and t-2 give the mover one turn per two extra vertices.
        if t >= 4:
            differences = [sum(tuple((x+1, y+1) for x, y in tables[t-3][a,b,k])
                               != table[a,b,k] for a, b in states) for k in flags]
            print('layer', t, 'vs', t-2, differences)
            assert differences == ([23,72,25,74] if t == 4 else [0]*4)
        print('clique', t, 'root seeds', table[0,0,0])
        expected = {1: ((2,2),), 2: ((3,2),), 3: ((2,2),(2,3)), 4: ((3,2),)}
        forces = sorted(((7+t+1)//2-x, (7+t)//2-y) for x, y in table[0,0,0])
        assert forces == list(expected[min(t, 3 if t%2 else 4)])
        tables.append(table)
    # The induction predicts the next initial result on an actual 13-vertex join.
    solve = solver(join(core, clique(6)))
    assert solve(0, 0, 0) == ((4,4),)
    solve.cache_clear()
    print('clique 6 root seeds ((4, 4),)')


def controls():
    cycle = graph(4, [(0,1), (1,2), (2,3), (3,0)])
    assert 2 in moves(cycle, 0, 0)[1] and 8 in moves(cycle, 0, 2)[1]
    assert moves(cycle, 2, 8) == (set(), {1,4})
    assert moves(cycle, 8, 2) == (set(), {1,4})
    # Each player's only seed blocks, so it is legal alongside the force.
    assert moves(cycle, 1, 2) == ({8}, {4})
    assert moves(cycle, 2, 1) == ({4}, {8})
    print('C4: opposite whites allow no force, adjacent whites give both players a force.')
    square = graph(6, [(i, (i+d)%6) for i in range(6) for d in (1,2)])
    assert square[0] & 48 == 48 and square[1] & 48 == 32
    assert moves(square, 3, 12)[0] == {32}
    print('Cycle square: endpoint sees two whites, inner source sees one.')
    almost = list(clique(5))
    almost[3] ^= 16
    almost[4] ^= 8
    assert solver(almost)() == ((2,1),(2,2))
    assert solver(almost, 'discard ties')() == ((2,2),)
    star = graph(4, [(0,1), (0,2), (0,3)])
    assert moves(star, 0, 2) == (set(), {4,8})
    assert moves(star, 0, 2, 0, 'allow blocking') != (set(), {4,8})
    assert moves(star, 2, 4) == ({1}, {8})
    assert moves(clique(2), 0, 2) == (set(), {1})
    assert moves(clique(2), 0, 2, 0, 'ban blocking') != (set(), {1})
    assert min(map(sum, solver(join(path(4),path(4)))())) == 5
    assert min(map(sum, solver(clique(4))())) < 2*min(map(sum, solver(clique(2))()))
    print('Controls passed: blocking, last seed, contest, ties, K2 pair, P4 pair.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    controls()
    check_rows()
    layers(sys.argv[1])
