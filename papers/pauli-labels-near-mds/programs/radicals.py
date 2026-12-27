"""Binary dimension four. Compare radical inversion with direct sums of forms."""
from itertools import combinations, product
from collections import Counter

pairs = list(combinations(range(4), 2))
vectors = range(16)


def contract(form, x):
    y = 0
    for k, (i,j) in enumerate(pairs):
        if form >> k & 1:
            y ^= ((x >> i & 1) << j) ^ ((x >> j & 1) << i)
    return y


def subspaces():
    spaces = {frozenset([0])}
    for a in vectors:
        spaces.update([S.union(x ^ a for x in S) for S in spaces])
    return spaces


def combine(left, right):
    result = Counter()
    for x, a in left.items():
        for y, b in right.items():
            result[x ^ y] += a*b
    return result


rad = {f: frozenset(x for x in vectors if contract(f,x) == 0) for f in range(64)}
spaces = subspaces()
assert len(spaces) == 67
full = [f for f in rad if len(rad[f]) == 1]
assert len(full) == 28
for mask in (15, 3, 0):
    # Pull back along the projection that keeps the selected basis vectors.
    keep = sum(1 << k for k, (i,j) in enumerate(pairs) if (mask >> i & mask >> j & 1))
    direct = Counter(f & keep for f in full)
    inverted = Counter()
    for S in spaces:
        d = len(S).bit_length()-1
        mu = (-1)**d * 2**(d*(d-1)//2)
        for f in rad:
            if S <= rad[f]:
                inverted[f & keep] += mu
    assert all(inverted[x] == direct[x] for x in rad)
    current = Counter({0:1})
    for n in range(1,4):
        current = combine(current, inverted)
        brute = sum(a ^ b ^ c == 0 for a,b,c in
                    product(direct.elements(), direct.elements() if n>=2 else [0],
                            direct.elements() if n>=3 else [0]))
        assert current[0] == brute
        print('projection rank', bin(mask).count('1'), 'copies', n, 'tuples', brute)
    if mask == 15:
        assert direct[0] == 0 and combine(direct, direct)[0] == 28
