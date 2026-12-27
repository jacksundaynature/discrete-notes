"""Small oriented cores, exact ordered color classes, and a finite alphabet test."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, permutations, product
from math import factorial


def attach(core, length, cap=()):
    arcs = list(core)
    for i in range(3, 3 + length):
        arcs.append((i, 0 if i == 3 else i - 1))
    for i, row in enumerate(cap):
        arcs.append((3 + length + i, 2 + length))
        arcs.extend((3 + length + i, 3 + length + j) for j in row)
    return 3 + length + len(cap), arcs


def coefficients(n, arcs, base):
    # Evaluate at base > n!, so all ascent coefficients are recoverable.
    vertices = frozenset(range(n))
    incoming = [set() for _ in vertices]
    for i, j in arcs:
        incoming[j].add(i)

    @lru_cache(None)
    def solve(s):
        if not s:
            return {(): 1}
        ans = defaultdict(int)
        for k in range(1, len(s) + 1):
            for block in combinations(s, k):
                if any(incoming[i].intersection(block) for i in block):
                    continue
                rest = s.difference(block)
                weight = base ** sum(len(incoming[i] & rest) for i in block)
                for comp, val in solve(rest).items():
                    ans[comp + (k,)] += val * weight
        return ans

    result = solve(vertices)
    solve.cache_clear()
    return result


def test(n, arcs):
    tab = coefficients(n, arcs, factorial(n) + 1)
    # Missing compositions have coefficient zero.
    for comp, val in tab.items():
        for j in range(1, len(comp)):
            other = comp[:j-1] + (comp[j], comp[j-1]) + comp[j+1:]
            if tab.get(other, 0) != val:
                return False
    return True


def colorings(n, arcs, x, q):
    for f in product(range(len(x)), repeat=n):
        if all(f[i] != f[j] for i, j in arcs):
            w = q ** sum(f[i] < f[j] for i, j in arcs)
            for i in f:
                w *= x[i]
            yield f, w


def finite(core, cap, x, q, k):
    # Compare direct colorings with the product formula truncated in z.
    b = len(cap)
    end = k + b
    E = [1] + [0] * end
    for val in x:
        for i in range(end, 0, -1):
            E[i] += val * E[i-1]
    R = [0] * (end + 1)
    for f, w in colorings(3, core, x, q):
        B = [w] + [0] * end
        for i, val in enumerate(x):
            if i != f[0]:
                for j in range(end, 0, -1):
                    B[j] += val * (q if i < f[0] else 1) * B[j-1]
        R = [a + c for a, c in zip(R, B)]
    X = []
    for j in range(end + 1):
        X.append(R[j] + sum(E[i] * ((q**i-q)//(q-1)) * X[j-i]
                            for i in range(2, j+1)))
    A = sum(q ** sum(p[i] < p[j] for i, row in enumerate(cap) for j in row)
            for p in permutations(range(b)))
    expected = A * (X[end] - sum(E[i] * ((q**i-q)//(q-1)) * X[end-i]
                                 for i in range(2, b+1)))
    n, arcs = attach(core, k, cap)
    actual = sum(w for f, w in colorings(n, arcs, x, q))
    assert actual == expected and actual > 0, (core, cap, q, actual, expected, X, E)
    if b:
        wrong = A * sum(E[i] * X[end-i] for i in range(b+1))
        assert actual != wrong and actual != A * X[end]
        if core == [(1, 0), (2, 0), (2, 1)] and b == 2 and q == 2:
            print("Two-vertex cap: direct", actual, "wrong truncation", wrong)


def main():
    cores = []
    for signs in product([-1, 0, 1], repeat=3):
        core = [(i, j) if s == 1 else (j, i)
                for (i, j), s in zip(combinations(range(3), 2), signs) if s]
        cores.append(core)
    for k, cap in [(0, ()), (1, ()), (2, ()), (3, ()), (5, ()), (6, ()),
                   (6, ((1,), ()))]:
        good = [i for i, core in enumerate(cores) if test(*attach(core, k, cap))]
        print("length", k, "tournament order", len(cap), "symmetric indices", good)
        if k == 3:
            baseline = good
        if k >= 5:
            assert good == baseline and len(good) == 9
    # The three-vertex fork core is asymmetric even after a long attachment.
    assert not test(*attach([(0, 1), (0, 2)], 6))
    for core in cores:
        for q in (2, 3):
            for cap in [(), ((1,), ()), ((1,), (2,), (0,))]:
                finite(core, cap, (1, 3, 4, 7), q, 2)
    print("162 finite alphabet identities passed, 108 cases rejected both faulty factors.")


if __name__ == '__main__':
    main()
