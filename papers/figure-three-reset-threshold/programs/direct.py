"""Independent finite checks using the reversed outer coordinate."""
from collections import defaultdict


def tables(p):
    def image(i, letter):
        if i == 2*p:
            return 2*p+1 if letter == 'a' else 2
        if i == 2*p+1 and letter == 'a':
            return 3
        outer = i > 2*p
        h = 4*p-i if outer else i
        if (h % 2 == 1) == (letter == 'a'):
            h += 1
        elif h > (p+1 if outer else 0):
            h -= 1
        return 4*p-h if outer else h

    return {c: [image(i, c) for i in range(3*p)] for c in 'ab'}


def word(p):
    return ('ba'*p + 'ab'*(p-1) + 'aaaa' + 'ba'*(p-2)
            + ''.join('a'+'ba'*j for j in reversed(range(p, 2*p-1))) + 'ab'*p)


def bfs(p):
    tables_p = tables(p)
    layer = {frozenset(range(3*p))}
    seen = set(layer)
    depth = 0
    while layer:
        if any(len(s) == 1 for s in layer):
            return depth, len(seen)
        layer = {frozenset(f[i] for i in s) for s in layer
                 for f in tables_p.values()} - seen
        seen.update(layer)
        depth += 1
    raise ValueError('no singleton')


def explicit(p, cut=False):
    Q = frozenset(range(3*p))
    tr = tables(p)
    L = 3*p*p+4*p-1
    entries = defaultdict(set)

    def back(s, c):
        return frozenset(i for i, y in enumerate(tr[c]) if y in s)

    def run(node, length, first):
        d, S = node
        chain = [node]
        for i in range(length):
            S = back(S, 'ab'[(first+i) % 2])
            d += 1
            entries[d].add(S)
            chain.append((d, S))
        return chain

    for i in Q:
        entries[0].add(frozenset([i]))
    n = 2*p
    run((0, {3}), n-4, 0)
    T = run((0, {2}), n, 1)
    for k in range(p):
        r = p-k
        if k:
            A = run(T[n-4], n-5 if k == 1 else n-1 if r == 1 else 2*r-1, 0)
            run(T[n-3], p-2 if k == 1 else 2*r, 1)
            if r == 1:
                R = run(A[-1], n, 0)
                run(R[-4], p, 0)
                run(R[-3], p, 1)
        if k or not cut:
            run(T[n-2], n-3 if k <= 1 else 2*r+1, 0)
        run(T[n-1], r+1, 1)
        d, S = T[-1]
        T = run((d+1, back(S, 'a')), n+2*k if r > 1 else n-4, 1)
        entries[d+1].add(T[0][1])
    H = run(T[-1], n, 1)
    run(H[2], 1, 0)
    run(H[3], 1, 1)
    E = T[-1]
    for i in range(3):
        E = run(E, 1, 0)[1]
        if i == 0:
            run(E, n-5, 1)
    F = run(E, n-2, 1)
    G = run(F[-1], n, 0)
    run(G[-4], 2, 0)
    run(G[-3], 1, 1)
    assert G[-1] == (L, Q) and max(entries) == L
    # At each cost keep every maximal set encountered so far.
    maximal = []
    for d in range(L):
        assert Q not in entries[d]
        for target in entries[d+1]:
            if not any(target <= r for r in maximal):
                maximal = [r for r in maximal if not r < target]
                maximal.append(target)
        if d == 0:
            maximal.extend(entries[0])
        for s in entries[d]:
            for c in 'ab':
                y = back(s, c)
                if not any(y <= r for r in maximal):
                    raise ValueError(d, c, sorted(s), sorted(y))
    return sum(map(len, entries.values()))


if __name__ == '__main__':
    print('p threshold visited-through-first-singleton-layer')
    for p in range(3, 12):
        depth, count = bfs(p)
        assert depth == 3*p*p+4*p-1
        print(p, depth, count)
    print('p distinct-label-set-pairs')
    for p in range(6, 33):
        print(p, explicit(p))
    print('Reset word and last-letter deletion')
    for p in range(3, 65):
        tr = tables(p)
        w = word(p)
        assert len(w) == 3*p*p+4*p-1
        S = set(range(3*p))
        for c in w[:-1]:
            S = {tr[c][i] for i in S}
        assert S == {3, 2*p} and {tr[w[-1]][i] for i in S} == {2}
    print('p=3..64: prefix has two images, full word resets to 2')
    try:
        explicit(11, cut=True)
    except ValueError as e:
        assert e.args == (20, 'a', [3, 24], [4, 23, 25])
        print('Omitting C_0 rejected:', e.args)
    else:
        raise AssertionError('missing branch accepted')
