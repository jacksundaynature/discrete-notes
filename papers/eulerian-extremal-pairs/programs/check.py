"""Definition-level tests. All maps are given in source-state order."""
from collections import Counter, deque
from itertools import combinations, product
from math import gcd


def require(ok, message):
    if not ok:
        raise ValueError(message)


def eulerian(letters):
    n = len(letters[0])
    return (all(len(f) == n for f in letters)
            and Counter(q for f in letters for q in f) == Counter(dict.fromkeys(range(n), len(letters))))


def synchronizing(letters):
    n = len(letters[0])
    pairs = set(combinations(range(n), 2))
    while pairs:
        old = len(pairs)
        pairs = {(i, j) for i, j in pairs
                 if all(tuple(sorted((f[i], f[j]))) in pairs for f in letters)}
        if len(pairs) == old:
            return False
    return True


def length(letters, s):
    # Search only up to the first change. Earlier shrinkage would imply
    # simultaneous growth under another letter by the degree identity.
    todo = deque([(s, 0)])
    found = {s}
    while todo:
        u, distance = todo.popleft()
        for f in letters:
            v = frozenset(i for i, t in enumerate(f) if t in u)
            if len(v) > len(s):
                return distance + 1
            if len(v) == len(s) and v not in found:
                todo.append((v, distance + 1))
                found.add(v)
    return None


def forward(letters, word):
    image = list(range(len(letters[0])))
    for x in word:
        image = [letters[x][i] for i in image]
    return image


def histogram(letters, s, depth):
    return Counter(sum(i in s for i in forward(letters, w))
                   for w in product(range(len(letters)), repeat=depth))


def reject(label, predicate):
    try:
        require(predicate, label)
    except ValueError:
        print('rejected', label)
        return
    raise RuntimeError('unexpected acceptance of ' + label)


def family(k):
    a = tuple(range(k))*2 + (2*k,)
    b = tuple(k+(i+1)%k for i in range(k)) + (2*k,) + tuple(range(k+1, 2*k)) + (k,)
    return a, b


def test_family():
    for k in range(2, 41):
        maps = family(k)
        good = frozenset([k-1, 2*k-1])
        bad = frozenset([0, k])
        require(eulerian(maps) and synchronizing(maps), 'family hypotheses')
        require(length(maps, good) == 2*k and length(maps, bad) == 2, 'pair times')
        if k <= 6:
            q = set(range(2*k+1))
            attaining = set()
            for m in range(1, 2*k+1):
                for s in combinations(q, m):
                    if length(maps, frozenset(s)) == 2*k:
                        attaining.add(frozenset(s))
            require(attaining == {good, frozenset(q-good)}, 'uniqueness')
            for s, t in [(good, 2*k), (bad, 2)]:
                for j in range(t):
                    require(histogram(maps, s, j) == {2: 2**j}, 'early change')
                require(max(histogram(maps, s, t)) > 2, 'growth')
    print('odd family k=2..40: reset and both lengths confirmed')
    print('k=2..6: all subsets and forward word tests confirmed')


def example():
    a = (0,1,2,0,1,2,6,7,8,9)
    b = (6,7,8,3,4,5,4,5,9,3)
    maps = (a, b)
    require(eulerian(maps) and synchronizing(maps), 'example hypotheses')
    s = frozenset([2,5,8])
    require(length(maps, s) == 9, 'example length')
    for j in range(9):
        require(histogram(maps, s, j) == {3: 2**j}, 'short word')
    hist = histogram(maps, s, 9)
    require(hist == {2: 1, 3: 510, 4: 1}, 'histogram')
    image = forward(maps, [int(x == 'b') for x in 'bbbabbabb'])
    require({q for q in range(10) if image[q] in s} == {2,3,8,9}, 'witness')
    reset = forward(maps, [int(x == 'b') for x in 'bbbabbabbabbbabbabbabbb'])
    require(set(reset) == {3}, 'reset word')
    print('ten states: length 9, counts', sorted(hist.items()), 'reset to 3')
    reject('noncoprime witness', gcd(10, len(s)) > 1)
    for u in [(0,3), (0,1,3,4), (0,1,3,4,6), (0,1,2)]:
        t = length(maps, frozenset(u))
        require(t == (1 if len(u)==3 else 2), 'negative length')
        require(sum(v in u for v in forward(maps, [1]*t)) > len(u) or len(u)==3, 'bb')
        reject('extremality of ' + str(u), t == 9)
    broken = (a, b[:-1]+(4,))
    reject('incorrect degrees', eulerian(broken))
    trapped = (a, (3,4,5,3,4,5,6,7,8,9))
    require(eulerian(trapped), 'trapped degrees')
    reject('reset in block example', synchronizing(trapped))
    ternary = ((0,0,2,2), (0,1,3,2), (3,1,1,3))
    require(eulerian(ternary) and synchronizing(ternary), 'ternary hypotheses')
    reject('pair exclusion with three letters', length(ternary, frozenset([0,1])) <= 2)
    two = ((0,0), (1,1))
    require(eulerian(two) and synchronizing(two), 'two states')
    reject('no attainment at n=2', length(two, frozenset([0])) <= 0)


test_family()
example()
