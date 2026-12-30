"""Binary prefix images and integer certificates, independent of check.py."""
from itertools import combinations, permutations


def exchange(x, i, j):
    y = list(x)
    y[i], y[j] = x[j], x[i]
    return tuple(y)


def forward(x, pair):
    i, j = pair
    return exchange(x, i, j) if x[i] > x[j] else x


def reaches(n):
    initial = frozenset(tuple((mask >> i) & 1 for i in range(n)) for mask in range(2**n))
    stack = [initial]
    seen = {initial}
    edges = 0
    while stack:
        states = stack.pop()
        for i, j in combinations(range(n), 2):
            moving = [x for x in states if x[i] > x[j]]
            if not moving:
                continue
            assert any(exchange(x, i, j) in states for x in moving)
            image = frozenset(forward(x, (i,j)) for x in states)
            assert len(image) < len(states)
            edges += 1
            if image not in seen:
                stack.append(image)
                seen.add(image)
    print('wires', n, 'images', len(seen), 'active transitions', edges)


def family(n):
    return ([(i,i+1) for end in range(n,4,-1) for i in range(1,end)]
            + [(1,2),(3,4),(1,3),(2,4),(2,3),(1,2)])


def slacks(n, word, steps, scale):
    assert len(word) == len(steps)
    y = [scale*i for i in range(n+1)]
    upper = []
    for (i,j), t in zip(word[::-1], steps[::-1]):
        upper.append(y[j]-y[i]-t)
        y[i] += t
        y[j] -= t
    return y[1:], upper[::-1]


def three_wires():
    word = [(1,2), (1,3), (2,3), (1,2), (1,2)]
    swaps = [0]*len(word)
    for p in permutations((1,2,3)):
        y = (0,) + p
        for k, pair in enumerate(word):
            z = forward(y, pair)
            swaps[k] += int(z != y)
            y = z
        assert y == (0,1,2,3)
    assert swaps == [3,2,4,0,0]
    transfers = [6,3,19,4,8]
    x, h = slacks(3, word, transfers, 20)
    assert x == [41,41,38] and h == [6,6,13,0,12]
    y = [0] + x
    for k, ((i,j), t) in enumerate(zip(word, transfers)):
        if k == 3:
            assert y[i] > y[j]
        a, b = y[i], y[j]
        y[i] -= t
        y[j] += t
        assert y[i] <= min(a,b) and y[j] >= max(a,b)
    assert y == [0,20,40,60]
    print('wires 3 swaps', swaps, 'scale 20 input', x, 'upper', h)


def example(n):
    word = family(n)
    q = len(word)
    hits = set()
    for p in permutations(range(1,n+1)):
        y = (0,) + p
        for k, pair in enumerate(word):
            z = forward(y, pair)
            if z != y:
                hits.add(k)
            y = z
        assert y == tuple(range(n+1))
    assert hits == set(range(q-1))
    scale = 64*q
    steps = [1]*(q-6) + [k*scale//32 for k in (1,8,4,16,24,32)]
    x, h = slacks(n, word, steps, scale)
    assert min(steps) > 0 and min(h[:-1]) > 0 and h[-1] == 0
    if n == 4:
        assert [v*32//scale for v in x+h] == [69,71,76,104,3,36,4,56,40,0]
    print('wires', n, 'length', q, 'scale', scale, 'input', x, 'upper', h)


def corrections():
    c = [(2,4),(1,3),(3,4),(2,3),(1,2),(2,3)]
    def run(x, word):
        for pair in word:
            x = forward(x, pair)
        return x
    assert run((0,1,4,2,3), c[1:]) == (0,1,2,4,3)
    print('rejected deletion of first comparison on 1423')
    for n in range(5,7):
        for end in range(5,n+1):
            prefix = family(n)[:-6]
            first = sum(m-1 for m in range(n,end,-1))
            bad = (0,) + tuple(int(i == 1 or i > end) for i in range(1,n+1))
            good = (0,) + tuple(range(n,0,-1))
            for k, pair in enumerate(prefix):
                if first <= k < first+end-1:
                    assert forward(good, pair) != good
                    if end < n:
                        assert forward(bad, pair) == bad
                bad, good = forward(bad, pair), forward(good, pair)
    print('rejected binary pass witness at n=6, end=5')
    initial = tuple(tuple((m >> i) & 1 for i in range(3)) for m in range(8))
    image = {forward(x, (0,1)) for x in initial}
    inverted = [x for x in image if x[1] > x[0]]
    assert len(inverted) == 2 and all(exchange(x,1,0) not in image for x in inverted)
    print('rejected partner claim for reversed wire order')
    word = family(4)
    _, h = slacks(4, word, [1,8,4,16,24,33], 32)
    assert h[-1] < 0
    print('rejected oversized last transfer')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('assertions required')
    corrections()
    for width in range(2,6):
        reaches(width)
    three_wires()
    for width in range(4,7):
        example(width)
