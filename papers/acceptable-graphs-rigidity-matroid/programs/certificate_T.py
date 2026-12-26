# exact certificate that T (K_{4,4} plus two disjoint edges in one side) satisfies (i) and (ii) for d = 3, n = 8.
# The placement is taken from the report ANS-957 (OpenAI Codex). A nonzero minor modulo 1009 is nonzero over the
# integers as a polynomial in the coordinates, so all 181 edge sets are independent for generic placements.
import itertools
P = 1009
p = [(6,19,13),(9,13,8),(2,18,14),(7,18,2),(11,3,13),(7,5,13),(6,3,5),(11,16,18)]
E = sorted([(i, j) for i in range(4) for j in range(4, 8)] + [(0, 1), (2, 3)])
cols = [c for c in range(24) if c not in (0, 1, 2, 4, 5, 8)]
def row(e):
    r = [0] * 24
    for k in range(3):
        r[3*e[0]+k] = (p[e[0]][k] - p[e[1]][k]) % P
        r[3*e[1]+k] = (p[e[1]][k] - p[e[0]][k]) % P
    return [r[c] for c in cols]
def det(F):
    A = [row(e) for e in sorted(F)]
    n, d = len(A), 1
    assert n == len(cols) == 18
    for c in range(n):
        q = next((r for r in range(c, n) if A[r][c]), None)
        if q is None:
            return 0
        if q != c:
            A[c], A[q], d = A[q], A[c], -d
        d = d * A[c][c] % P
        inv = pow(A[c][c], P - 2, P)
        for r in range(c + 1, n):
            m = A[r][c] * inv % P
            if m:
                A[r] = [(x - m * y) % P for x, y in zip(A[r], A[c])]
    return d % P
non = [f for f in itertools.combinations(range(8), 2) if f not in E]
D, total, count, out = det(E), det(E), 1, []
for f in non:
    q = 1
    for g in E:
        x = det([h for h in E if h != g] + [f])
        assert x != 0
        q, count = q * x % P, count + 1
    out.append(q)
    total = total * q % P
assert D != 0
print('D(E) =', D, '; nonedges', [''.join(map(str, f)) for f in non])
print('products', out, '; total', total, '; nonzero minors', count)
assert (D, total, count) == (862, 982, 181) and out == [703, 419, 956, 636, 866, 28, 980, 69, 871, 972]
# control: K_5 on 0..4 (10 edges, dependent) inside an 18-edge set must give a zero minor
K5 = list(itertools.combinations(range(5), 2))
rest = [e for e in itertools.combinations(range(8), 2) if e not in K5][:8]
assert det(K5 + rest) == 0
print('control: a set containing K_5 has minor 0')
print('certificate_T: ok')
