"""Check the examples using pairs of symbols and actual codewords."""
from collections import Counter
from itertools import combinations, product
from pathlib import Path

here = Path(__file__).parent
swaps = {2, 4, 5, 6, 7, 12, 13}


def generator(n):
    if n == 24:
        blocks = [line.split() for line in (here / 'planes.txt').read_text().splitlines()]
        assert len(blocks) == 24 and all(len(b) == 2 for b in blocks)
        return [tuple((int(u[j]), int(v[j])) for u, v in blocks) for j in range(5)]
    pairs = [(0, 0), (1, 0), (0, 1), (1, 1)]
    return [tuple(pairs[int(c)] for c in line)
            for line in (here / f'g{n}.txt').read_text().splitlines()]


def det(r, s):
    return [a*d - b*c for (a, b), (c, d) in zip(r, s)]


def exchange(w, positions):
    return tuple(pair[::-1] if i in positions else pair
                 for i, pair in enumerate(w, 1))


def comparison(w, v):
    # Encode (a,b) as 3a+b and order columns by larger symbol first.
    row = [0] * 28
    for (a,b),(c,d) in zip(w,v):
        x, y = 3*a+b, 3*c+d
        if x and y and x != y:
            u, t = sorted((x, y))
            row[(t-1)*(t-2)//2 + u-1] += 1 if x < y else -1
    return row


def certificate(words):
    partners = [2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,19,20,21,22,
                24,27,28,29,30,31,33,36]
    matrix = [comparison(words[1], words[j]) for j in partners]
    determinant = 1
    for j in range(28):
        i = next(i for i in range(j, 28) if matrix[i][j] % 3)
        if i != j:
            matrix[i], matrix[j] = matrix[j], matrix[i]
            determinant *= -1
        pivot = matrix[j][j] % 3
        determinant *= pivot
        for i in range(j+1, 28):
            factor = matrix[i][j] * pivot  # Each nonzero residue is its own inverse.
            matrix[i] = [(a-factor*b) % 3 for a,b in zip(matrix[i], matrix[j])]
    print('28-pair determinant modulo 3', determinant % 3)
    assert determinant % 3 == 2


def common_basis(words):
    basis = {}
    for number, (w,v) in enumerate(combinations(sorted(words), 2), 1):
        row = comparison(w, v)
        for j, pivot in basis.items():
            multiplier = row[j]
            row = [(a-multiplier*b) % 3 for a,b in zip(row,pivot)]
        for j, a in enumerate(row):
            if a % 3:
                basis[j] = [a*b % 3 for b in row]
                break
        if len(basis) == 28:
            print('common alphabet rank', len(basis), 'after', number, 'pairs')
            return len(basis)
    print("control rank after swaps", len(basis))
    return len(basis)


def check(n, p, k, weights, projection_sizes):
    rows = generator(n)
    assert len(rows) == k and all(len(r) == n for r in rows)
    messages = []
    for msg in product(range(p), repeat=k):
        w = tuple(tuple(sum(x*a for x, a in zip(msg, column)) % p
                        for column in zip(*block)) for block in zip(*rows))
        messages.append(w)
    words = set(messages)
    assert len(words) == p**k
    distribution = Counter(sum(a != (0, 0) for a in w) for w in words)
    assert distribution == weights
    print(n, 'weights', sorted(distribution.items()))
    for m, expected in enumerate(projection_sizes, 1):
        sizes = Counter(len({tuple(w[i] for i in positions) for w in words})
                        for positions in combinations(range(n), m))
        print('projection', m, sorted(sizes.items()))
        assert sizes == expected
    if n == 11:
        assert len({w[:2] for w in words}) == 8
    defects = {(i+1, j+1): sum(det(rows[i], rows[j])) % p
               for i, j in combinations(range(k), 2)}
    print('unmodified nonzero pairings', {ij:v for ij,v in defects.items() if v})
    assert any(defects.values())
    if p == 2:
        bad = [i for i, x in enumerate(det(rows[0], rows[2]), 1) if x % 2]
        assert bad == ({11:[2,7,8,9,10], 12:[1,2,3,8,12]}[n])
        assert any(sum(a != (0, 0) for a in w) % 2 for w in words)
        return
    sizes = [len({w[:m] for w in words}) for m in (3, 4)]
    print('first three and first four projection sizes', sizes)
    assert sizes == [81, 243]
    certificate(messages)
    assert common_basis(words) == 28
    assert common_basis({exchange(w, swaps) for w in words}) == 27
    changed = [exchange(w, swaps) for w in words]
    witness = ((0, 1), (1, 0)) + ((0, 0),) * 22
    assert witness not in changed and all(sum(det(witness, w)) % 3 == 0 for w in changed)
    print('weight-two dual witness verified')
    assert all(sum(det(w, v)) % p == 0 for w, v in combinations(changed, 2))
    witness_rows = [exchange(w, swaps) for w in rows]
    gram = [sum(det(r, s)) for r, s in combinations(witness_rows, 2)]
    print('integer upper triangle', gram)
    assert gram == [-12,-15,-12,-9,18,21,21,0,6,-3]
    for i in range(n):
        wrong = [exchange(w, {i+1}) for w in witness_rows]
        assert any(sum(det(r, s)) % p for r, s in combinations(wrong, 2))
    print('all single reversals rejected')
    for i, subset, index in [(1,[2],5),(1,[3,10],4),(2,[3,10],3),
                             (3,[1,11],1),(6,[1,7],2)]:
        def span(positions):
            cols = [v for pos in positions for v in zip(*(r[pos-1] for r in rows))]
            return {tuple(sum(a*b for a,b in zip(coeff, col)) % 3
                          for col in zip(*cols)) for coeff in product(range(3), repeat=len(cols))}
        assert span([i]) & span(subset) == {
            tuple(a * (j == index) for j in range(1,6)) for a in range(3)}
    print('five intersections verified')


check(11, 2, 5, {0:1,8:15,9:16}, [{4:11}])
check(12, 2, 7, {0:1,8:45,9:64,12:18}, [{4:12},{16:66},{32:12,64:208}])
check(24, 3, 5, {0:1,21:166,22:60,23:6,24:10}, [{9:24},{27:1,81:275}])
