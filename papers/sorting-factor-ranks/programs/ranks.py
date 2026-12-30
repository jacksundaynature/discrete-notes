"""Check the ranks with integer elimination. Use zero-based wires."""
from itertools import combinations, permutations, product
from math import gcd


def compare(x, pair):
    i, j = pair
    if x[i] <= x[j]:
        return x
    y = list(x)
    y[i], y[j] = y[j], y[i]
    return tuple(y)


def networks(n, cap):
    # Branch on permutation images. One comparator has at most two preimages.
    pairs = list(combinations(range(n), 2))

    def visit(word, states):
        if len(states) == 1:
            yield word
            return
        for pair in pairs:
            child = {compare(x, pair) for x in states}
            if child != states and len(child) <= 2 ** (cap - len(word) - 1):
                yield from visit(word + (pair,), child)

    yield from visit((), set(permutations(range(n))))


def sorts(word, inputs):
    for x in inputs:
        for pair in word:
            x = compare(x, pair)
        if list(x) != sorted(x):
            return False
    return True


def minimal(word, inputs):
    return all(not sorts([word[k] for k in keep], inputs)
               for size in range(len(word)) for keep in combinations(range(len(word)), size))


def rank(matrix):
    basis = {}
    for row in matrix:
        v = list(row)
        for i in range(len(v)):
            a = v[i]
            if not a:
                continue
            if i not in basis:
                basis[i] = v
                break
            w = basis[i]
            d = gcd(a, w[i])
            v = [(w[i] // d) * x - (a // d) * y for x, y in zip(v, w)]
    return len(basis)


def matrices(n, word):
    A, B_transpose = {}, {}
    for bits in product((0, 1), repeat=n):
        if 0 < sum(bits) < n:
            y = list(bits)
            row = []
            for i, j in word:
                row.extend([int(y[i] < y[j]), int(y[i] > y[j])])
                y[i], y[j] = max(y[i], y[j]), min(y[i], y[j])
            A[bits] = row
    for perm in permutations(range(1, n + 1)):
        x = perm
        col = []
        for i, j in word:
            gap = x[j] - x[i]
            col.extend([max(gap, 0), max(-gap, 0)])
            x = compare(x, (i, j))
        B_transpose[perm] = col
    return A, B_transpose


def check(n, word):
    q = len(word)
    A, BT = matrices(n, word)
    assert (rank([a[::2] for a in A.values()]), rank(A.values()),
            rank([b[1::2] for b in BT.values()]), rank(BT.values())) == (q, q+n-1, q, q+1)
    for bits, a in A.items():
        k = sum(bits)
        for perm, b in BT.items():
            slack = sum(x for x, bit in zip(perm, bits) if bit) - k*(k+1)//2
            assert sum(u*v for u, v in zip(a, b)) == slack

    # Use all adjacent-value edges, with no minimization.
    seen = set()
    for p, b in BT.items():
        for v in range(1, n):
            other = tuple(x + (x == v) - (x == v+1) for x in p)
            c = BT[other]
            k = max(t for t in range(q) if b[2*t+1] != c[2*t+1])
            if not b[2*k+1]:
                continue  # The other endpoint supplies the positive difference.
            a = A[tuple(int(x <= v) for x in p)]
            d = A[tuple(int(x <= v) for x in other)]
            assert b[2*k:2*k+2] == [0, 1] and c[2*k:2*k+2] == [1, 0]
            assert a[2*k:2*k+2] == [1, 0] and d[2*k:2*k+2] == [0, 1]
            assert a[2*k+2:] == d[2*k+2:] and b[2*k+2:] == c[2*k+2:]
            seen.add(k)
    assert seen == set(range(q))


def main():
    for n in (2, 3, 4, 5):
        bits = list(product((0, 1), repeat=n))
        counts = {}
        # Each strict exchange removes at least one inversion in some run.
        # The exhaustive cap here uses the proven A rank bound instead.
        for number, word in enumerate(networks(n, 9 if n == 5 else 2**n-n-1), 1):
            check(n, word)
            q = len(word)
            m = minimal(word, bits)
            singles = all(not sorts(word[:k] + word[k+1:], bits) for k in range(q))
            assert singles == m
            counts.setdefault(q, [0, 0])
            counts[q][0] += 1
            counts[q][1] += m
            if n == 5 and number == 40:
                break
        print("n =", n, "q -> (active sorters, minimal)", sorted(counts.items()))
        if n == 5:
            assert number == 40 and counts == {9: [40, 40]}

    C = ((0, 2), (0, 1), (1, 2))
    for q in (8, 13):
        A, BT = matrices(3, C + ((0, 1),)*(q-3))
        assert (rank(A.values()), rank(BT.values())) == (5, 4)
        assert rank(A.values()) < q and rank(BT.values()) < q
        print("inactive tail, q =", q, "ranks 5 and 4")
    assert rank(matrices(3, ((0, 1),))[0].values()) == 2
    assert rank(matrices(4, ((0, 1), (2, 3)))[1].values()) == 4
    print("active nonsorters: A rank 2 < 3 and B rank 4 > 3")
    print("rank, paired differences and slack checks passed")


if __name__ == "__main__":
    main()
