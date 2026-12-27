"""Check the arithmetic decision and the actual binary codes, using integers."""
from collections import Counter
from itertools import combinations
import sys


def triangular(i):
    return i * (i + 1) // 2


def attainable(limit):
    # Use a bit set for each exact budget. Keep one witness per score.
    bits = [1]
    witnesses = {0: ()}
    for cost in range(1, limit + 1):
        row = 0
        for b in range(cost, 0, -1):
            shift = triangular(b)
            row |= bits[cost - b] << shift
        bits.append(row)
        new = row
        while new:
            score = (new & -new).bit_length() - 1
            new &= new - 1
            if score in witnesses:
                continue
            for b in range(cost, 0, -1):
                t = score - triangular(b)
                if t >= 0 and (bits[cost - b] >> t) & 1:
                    witnesses[score] = (b,) + witnesses[t]
                    break
            w = witnesses[score]
            assert sum(w) == cost and sum(map(triangular, w)) == score
    return witnesses


def independent(limit):
    # Enumerate multisets by choosing the multiplicity of each index.
    scores = set()
    def visit(b, left, value):
        if b == 0:
            scores.add(value)
            return
        for count in range(left // b + 1):
            visit(min(b - 1, left - count*b), left - count*b,
                  value + count * sum(range(1, b+1)))
    visit(limit, limit, 0)
    return scores


def parameters():
    for k in range(4, 43):
        p = k // 2
        lookup = attainable(p)
        assert set(lookup) == independent(p)
        if k % 8 not in (1, 2, 4, 5):
            continue
        yes = []
        for r in range(2, k - 1):
            if 2**r - 1 <= 3*k//2:
                continue
            target = 2**(r - 2) + k//8
            yield k, r, lookup.get(target)
            if target in lookup:
                yes.append(r)
        if k >= 9:
            print('k', k, 'lower exponents', yes)
    assert 9 not in attainable(4) and 9 in attainable(5)
    assert 34 not in attainable(8)


def lower(k, parts):
    # Start from the complete simplex. Each signed edge changes one copy.
    columns = Counter(range(1, 1 << k))
    offset = 0
    for b in parts + (0,) * (k//2 - sum(parts)):
        a = max(b, 1)
        vertices = [0] + [1 << i for i in range(offset, offset + 2*a)]
        signs = [-1 if 1 <= j <= a-b else 1 for j in range(len(vertices))]
        for i, j in combinations(range(len(vertices)), 2):
            columns[vertices[i] ^ vertices[j]] -= signs[i] * signs[j]
        offset += 2*a
    if k % 2:
        columns[1 << (k-1)] += (-1)**(k//4)
    elif k % 8 == 4:
        columns[7] -= 1
    assert min(columns.values()) >= 0
    return list(columns.elements())


def outside(k, r):
    # Compute the quotient label by cancelling bits in equal residue classes.
    result = []
    for v in range(1 << k):
        label = 0
        for j in range(k):
            if (v >> j) & 1:
                label ^= 1 << (j % (k-r))
        if label:
            result.append(v)
    return result


def upper(k, r):
    columns = outside(k, r)
    q, residue = divmod(k, 8)
    deletes = q + int(residue in (4, 5))
    singles = int(residue in (1, 2))
    for i in range(k//2):
        u, v = 1 << (2*i), 2 << (2*i)
        if i < deletes:
            for w in (u, v, u ^ v):
                columns.remove(w)
        elif i < deletes + singles:
            columns.remove(u)
            columns.append(v)
        else:
            columns.remove(u ^ v)
            columns.extend((u, v))
    if residue in (4, 5):
        columns.append(1)
    if residue == 4:
        columns.append(1)
    if k % 2:
        columns.append(1 << (k-1))
    return columns


def inspect(k, columns):
    # Each byte of a row stores eight coordinates. Visit messages in Gray order.
    rows = []
    for i in range(k):
        row = bytearray((len(columns)+7)//8)
        for j, v in enumerate(columns):
            row[j//8] |= ((v >> i) & 1) << (j % 8)
        rows.append(int.from_bytes(row, 'little'))
    words = Counter()
    kernel = 1
    word = 0
    for step in range(1, 1 << k):
        word ^= rows[(step & -step).bit_length() - 1]
        words[bin(word).count('1')] += 1
        if all(bin(word & row).count('1') % 2 == 0 for row in rows):
            kernel += 1
    assert kernel == 1 << (kernel.bit_length()-1)
    return len(columns), k - (kernel.bit_length()-1), min(words), sorted(words.items())


def certify(k, columns, n, d):
    length, rank, minimum, profile = inspect(k, columns)
    if length != n:
        raise ValueError('length')
    if rank != k:
        raise ValueError('Gram rank')
    if minimum < d:
        raise ValueError('distance')
    assert minimum == d
    return profile


def example():
    # Delete weight-one and weight-two columns confined to one coordinate group.
    cols = [v for v in range(1, 512)
            if bin(v).count('1') > 2 or sum(bool(v & m) for m in (15, 48, 192, 256)) > 1
            or v == 256]
    return cols + [256]


def control(which):
    cols = example()
    if which == 'rank':
        cols[-1] = 1
    elif which == 'distance':
        cols.remove(80)
        cols.append(1)
    else:
        raise ValueError('unknown control')
    print(which, inspect(9, cols), flush=True)
    try:
        certify(9, cols, 496, 246)
    except ValueError as error:
        if str(error) == ('Gram rank' if which == 'rank' else 'distance'):
            print('rejected for', error)
            sys.exit(1)
        raise
    raise RuntimeError('bad input accepted')


if __name__ == '__main__':
    if len(sys.argv) > 1:
        control(sys.argv[1])
    checked = 0
    for k, r, witness in parameters():
        if k > 13:
            continue
        n = 2**k - 2**r
        gap = k//4 + int(witness is None)
        construction = upper(k, r) if witness is None else lower(k, witness)
        profile = certify(k, construction, n, n//2-gap)
        checked += 1
        if k == 9 and r == 4:
            assert Counter(construction) == Counter(example())
            print('496 weight counts', profile)
        if k == 9 and r == 5:
            print('480 weight counts', profile)
    print('generator matrices checked', checked)
