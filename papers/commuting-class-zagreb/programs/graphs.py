"""Definition-level checks for the product and for binary alternating maps."""
from collections import Counter
from itertools import combinations, product
from math import prod


def gap(rows):
    d = [len(s) for s in rows]
    L = sum(d)
    S = sum(t*t for t in d)
    T = sum(d[i]*d[j] for i, s in enumerate(rows) for j in s)
    return len(rows)*T-L*S


def full_graphs():
    for n in range(1,5):
        pairs = list(combinations(range(n), 2))
        for bits in product(range(2), repeat=len(pairs)):
            rows = [{i} for i in range(n)]
            for (i,j), bit in zip(pairs,bits):
                if bit:
                    rows[i].add(j)
                    rows[j].add(i)
            if gap([row-{i} for i,row in enumerate(rows)]) < 0:
                raise AssertionError("bad input")
            for z in (1,2):
                N = n+z
                all_rows = [row | set(range(n,N)) for row in rows]
                all_rows.extend([set(range(N)) for _ in range(z)])
                d = [len(row) for row in all_rows]
                yield (all_rows, n, (N,z,sum(d),sum(x*x for x in d),
                                     sum(d[i]*d[j] for i,r in enumerate(all_rows) for j in r)))


def test_products():
    cases = list(full_graphs())
    counts = Counter()
    for (r, n1, f), (s, n2, g) in product(cases, repeat=2):
        pairs = [(i,j) for i in range(len(r)) for j in range(len(s)) if i<n1 or j<n2]
        index = {pair:i for i,pair in enumerate(pairs)}
        rows = [{index[p] for p in product(r[i],s[j]) if p in index and p != (i,j)}
                for i,j in pairs]
        actual = gap(rows)
        N, Z, L, S, T = map(prod, zip(f,g))
        n = N-Z
        A = N*N-L
        B = N**3-2*N*L+S
        C = N*N*L-2*N*S+T
        if actual != n*C+(n*(n-2)+A)*B-2*(n-1)*A*A:
            raise AssertionError("moment mismatch")
        if (actual == 0) != (A == 0) or actual < 0:
            raise AssertionError("wrong sign")
        counts[actual > 0] += 1
    print("ordered products, strict, equality", len(cases)**2, counts[True], counts[False])


def spaces():
    # Every subspace has a unique reduced row echelon basis.
    for rank in range(1,7):
        for pivots in combinations(range(6),rank):
            free = [(i,j) for i,q in enumerate(pivots) for j in range(q+1,6)
                    if j not in pivots]
            for bits in product(range(2), repeat=len(free)):
                rows = [1<<q for q in pivots]
                for (i,j), bit in zip(free,bits):
                    rows[i] |= bit<<j
                yield rows


def exterior(x,y):
    return sum(((((x>>i)&(y>>j)) ^ ((x>>j)&(y>>i))) & 1)<<s
               for s,(i,j) in enumerate(combinations(range(4),2)))


def test_forms():
    points = range(1,16)
    wedge = [[exterior(x,y) for y in range(16)] for x in range(16)]
    counts = Counter()
    for forms in spaces():
        counts["total"] += 1
        zero = {q for q in range(64) if all(bin(q&r).count("1")%2 == 0 for r in forms)}
        K = {x:{y for y in points if wedge[x][y] in zero} for x in points}
        if any(len(row)==15 for row in K.values()):
            continue
        counts["faithful"] += 1
        weights = {x:((len(K[x])+1) << len(forms))//16 for x in points}
        vertices = [x for x in points for _ in range(weights[x])]
        rows = [{j for j,y in enumerate(vertices) if y in K[x] and i!=j}
                for i,x in enumerate(vertices)]
        D2 = gap(rows)
        if D2 < 0:
            raise AssertionError(forms)
        counts["strict"] += D2 > 0
        high = {x for x in points if len(K[x])==7}
        types = {len(K[x]&high) for x in points if len(K[x])==3}
        if {1,2} <= types and all(high <= K[x] for x in high):
            counts["mixed"] += 1
            if sorted(map(len, rows)) != [0]*4+[7]*16+[9]*2+[17]*8 or D2 != 298152:
                raise AssertionError("mixed example")
    print("binary spaces, zero radical, strict, mixed", counts["total"], counts["faithful"],
          counts["strict"], counts["mixed"])


test_products()
test_forms()
