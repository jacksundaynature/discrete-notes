"""Three-wire support certificates, with rows ordered by step then sign."""
from itertools import combinations, permutations, product


def trace(x, word, reverse):
    x = list(x)
    out = []
    for i, j in word:
        gap = x[j] - x[i]
        out.extend((max(gap, 0), max(-gap, 0)))
        if (gap > 0) == reverse:
            x[i], x[j] = x[j], x[i]
    return tuple(x), out


def fool(M, cells):
    return (all(M[r][s] > 0 for r, s in cells) and
            all(M[r][t] * M[u][s] == 0 for (r, s), (u, t) in combinations(cells, 2)))


def witness(M, k):
    # Backtrack through rows. Only nonzero cells are eligible.
    def extend(r, chosen):
        if len(chosen) == k:
            return chosen
        if len(chosen) + len(M) - r < k:
            return None
        for c, x in enumerate(M[r]):
            if x and all(M[r][j] * M[i][c] == 0 for i, j in chosen):
                found = extend(r+1, chosen + [(r, c)])
                if found:
                    return found
        return extend(r+1, chosen)

    return extend(0, [])


def split(B):
    # Partition the positive cells into five rectangular rank-one blocks.
    def search(M, factors):
        if not any(map(any, M)):
            return factors
        if len(factors) == 5:
            return None
        i, j = next((i, row.index(next(x for x in row if x))) for i, row in enumerate(M) if any(row))
        rows = [r for r in range(6) if M[r][j] and r != i]
        cols = [c for c in range(6) if M[i][c] and c != j]
        for nr in range(len(rows), -1, -1):
            for rs in combinations(rows, nr):
                u = [M[r][j] if r in (i, *rs) else 0 for r in range(6)]
                for nc in range(len(cols), -1, -1):
                    for cs in combinations(cols, nc):
                        v = [M[i][c] if c in (j, *cs) else 0 for c in range(6)]
                        if any(u[r]*v[c] != M[i][j]*M[r][c] for r in (i, *rs) for c in (j, *cs)):
                            continue
                        W = [row[:] for row in M]
                        for r in (i, *rs):
                            for c in (j, *cs):
                                W[r][c] = 0
                        if all(x % M[i][j] == 0 for x in u):
                            u = [x // M[i][j] for x in u]
                        else:
                            assert all(x % M[i][j] == 0 for x in v)
                            v = [x // M[i][j] for x in v]
                        result = search(W, factors + [(u, v)])
                        if result:
                            return result
        return None

    solution = search(B, [])
    if solution:
        columns, V = zip(*solution)
        return list(map(list, zip(*columns))), list(V)
    raise AssertionError("missing cover")


def multiply(U, V):
    return [[sum(x*y for x, y in zip(row, col)) for col in zip(*V)] for row in U]


P = list(permutations((1, 2, 3)))
C = ((0, 2), (0, 1), (1, 2))
count = 0
for word in product(list(combinations(range(3), 2)), repeat=3):
    if any(trace(p, word, False)[0] != P[0] for p in P):
        continue
    count += 1
    A = [trace(x, word, True)[1] for x in product((0, 1), repeat=3) if 0 < sum(x) < 3]
    B = list(map(list, zip(*(trace(p, word, False)[1] for p in P))))
    assert fool(A, witness(A, 6)) and fool(B, witness(B, 5))
    U, V = split(B)
    assert multiply(U, V) == B
    if word == C:
        F = [(0, 0), (1, 4), (2, 5), (3, 2), (5, 1)]
        assert fool(B, F)
        assert not fool(B, F + [(4, 0)])
        assert B[0][0] == 2 and B[1][0] == 0
        assert [row[5] for row in B[1::2]] == [2, 0, 0]
        print("B =", B)
        print("U =", U)
        print("V =", V)
        print("fooling set", F, "rejected extra cell (4,0)")
        U[0][0] += 1
        assert multiply(U, V) != B
        print("perturbed product rejected, unit-gap and unit-diagonal claims rejected")
assert count == 6
print("all six three-wire sorters of length three: nonnegative ranks 6 and 5")
