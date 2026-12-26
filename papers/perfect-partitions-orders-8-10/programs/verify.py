"""Check of the perfect partitions of L_{8,1}, L_{9,1} and L_{10,1}; it uses nothing from search.cpp.

Usage: python3 verify.py DATA_DIRECTORY [OUTPUT_DIRECTORY]
The group is built here from the field, the base blocks are read from the data files.
With an output directory the complete lists of blocks are written there."""
import sys, os
from itertools import permutations
from collections import Counter

def field(p, k, red):            # elements 0..p^k-1, base p digits; red = x^k in digits
    q = p**k
    dig = lambda a: [a // p**i % p for i in range(k)]
    num = lambda d: sum(c * p**i for i, c in enumerate(d))
    add = lambda a, b: num([(x + y) % p for x, y in zip(dig(a), dig(b))])
    def mul(a, b):
        r, a = [0] * k, dig(a)
        for c in dig(b):
            r = [(x + c * y) % p for x, y in zip(r, a)]
            t = a[-1]; a = [0] + a[:-1]
            a = [(x + t * y) % p for x, y in zip(a, red)]
        return num(r)
    return q, add, mul

def generators(n):
    if n == 8:                   # x -> x+t, x -> w x, w^3 = w+1
        q, add, mul = field(2, 3, [1, 1, 0]); w = 2
    else:                        # x -> x+t, x -> (1+i) x, i^2 = -1; for n = 9 also x -> x^3
        q, add, mul = field(3, 2, [2, 0]); w = 4
    g = [tuple(add(x, t) for x in range(q)) for t in range(1, q)] + [tuple(mul(w, x) for x in range(q))]
    if n == 9: g.append(tuple(mul(x, mul(x, x)) for x in range(q)))
    if n == 10:                  # the point 9 is infinity; add x -> 1/x
        inv = {x: y for x in range(1, q) for y in range(1, q) if mul(x, y) == 1}
        g = [h + (9,) for h in g] + [(9,) + tuple(inv[x] for x in range(1, q)) + (0,)]
    return g

def conj(g, s):
    r = [0] * len(s)
    for i, j in enumerate(s): r[g[i]] = g[j]
    return tuple(r)

def closure(blocks, gens):
    seen = set(blocks); todo = list(seen)
    while todo:
        b = todo.pop()
        for g in gens:
            c = frozenset(conj(g, s) for s in b)
            if c not in seen: seen.add(c); todo.append(c)
    return seen

def errors(blocks, n):
    e = []; full = set(range(n)); ident = tuple(range(n))
    der = {p for p in permutations(range(n)) if all(p[i] != i for i in range(n))}
    cnt = Counter(s for b in blocks for s in b)
    x = sum(1 for s in cnt if s not in der); y = sum(1 for s in der if cnt[s] == 0); z = sum(1 for s in cnt if cnt[s] > 1)
    if x: e.append(f"{x} entries are not derangements")
    if y: e.append(f"{y} derangements missing")
    if z: e.append(f"{z} permutations repeated")
    bad = sum(1 for b in blocks if len(b) != n - 1 or any({s[j] for s in [ident, *b]} != full for j in range(n)))
    if bad: e.append(f"{bad} blocks are not reduced Latin squares")
    return len(der), e

ok = True
for n, name in ((8, "order8-agl18.txt"), (9, "order9-agal19.txt"), (10, "order10-pgl29.txt")):
    base = [frozenset(tuple(map(int, w)) for w in l.split()) for l in open(os.path.join(sys.argv[1], name)) if l[0] != '#']
    gens = generators(n); grp = {tuple(range(n))}; todo = list(grp)
    while todo:
        a = todo.pop()
        for g in gens:
            c = tuple(g[i] for i in a)
            if c not in grp: grp.add(c); todo.append(c)
    P = closure(base, gens); d, e = errors(P, n); ok &= not e
    print(f"n={n}: group order {len(grp)}, base blocks {len(base)}, blocks {len(P)} (needed {d//(n-1)}), derangements {d}:", e or "OK")
    print("   orbit length: number of base blocks:", dict(sorted(Counter(len(closure([b], gens)) for b in base).items())))
    t = (1, 0) + tuple(range(2, n)); Q = {frozenset(conj(t, s) for s in b) for b in P}
    q = errors(Q, n)[1]; common = len(P & Q); ok &= not q and common == 0
    print("   conjugate by the transposition (0 1):", q or "OK", "- blocks in common:", common); del Q
    L = sorted(sorted(b) for b in P); A = [list(b) for b in L]; A[0][0], A[1][0] = A[1][0], A[0][0]
    c1, c2 = errors(A, n)[1], errors(L[1:], n)[1]; ok &= bool(c1) and bool(c2)
    print("   control, two permutations exchanged between two blocks:", c1)
    print("   control, one block left out:", c2)
    if len(sys.argv) > 2:
        with open(os.path.join(sys.argv[2], f"all-blocks-{n}.txt"), "w") as f:
            for b in L: f.write(' '.join(''.join(map(str, s)) for s in b) + '\n')
print("ALL CHECKS PASSED" if ok else "FAILURE"); sys.exit(not ok)
