"""Enumerate parent assignments directly. Index 0 is unused, parent 0 marks the root."""
from collections import Counter
from itertools import combinations


def trees(n):
    parent = [0] * (n + 1)

    def extend(x):
        if x > n:
            yield tuple(parent)
        elif x == root:
            yield from extend(x + 1)
        else:
            for y in range(1, n + 1):
                if y == root and x > root:
                    continue
                # An unassigned vertex has parent 0. Reject a cycle as it closes.
                z = y
                while z and z != x:
                    z = parent[z]
                if z != x:
                    parent[x] = y
                    yield from extend(x + 1)
                    parent[x] = 0

    for root in range(2, n + 1):
        yield from extend(1)


def profile(t):
    return t[1], frozenset(i for i, y in enumerate(t) if y == 1)


def main():
    print("n  total  counts by increasing ell")
    for n in range(3, 9):
        v = range(2, n + 1)
        hist = Counter(map(profile, trees(n)))
        assert sum(hist.values()) == (n-1)**(n-1)
        assert len(hist) == (n-1) * 2**(n-2)
        for (p, children), count in hist.items():
            assert p in v and p not in children
            assert count == (n-2)**(n-2-len(children))
        allowed = {}
        for m in range(n):
            for group in combinations(v, m):
                a = frozenset(group)
                count = sum(k for (p, kids), k in hist.items() if p in a and kids <= a)
                expected = m * (n-1)**(m-1) * (n-2)**(n-1-m) if m else 0
                assert count == expected
                allowed[a] = count
        row = [allowed[frozenset(range(2, n-l+1))] for l in range(1, n-1)]
        print(n, sum(hist.values()), *row)
        if n == 4:
            wrong = sum(k for (p, kids), k in hist.items() if p != 4)
            assert wrong == 18 and row[0] == 12
            print("rejected parent-only restriction:", wrong, "versus", row[0])


if __name__ == "__main__":
    main()
