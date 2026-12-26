"""Rank and kernel dimension of the binary images over all choices of the generator of each column.
phi_3(5u) is a permutation of phi_3(u) (checked below), so only {1,5} versus {3,7} matters for s=3."""
from itertools import product, permutations
from collections import Counter
from common import *
from theorem import columns, involutions

def is_perm(s, lam):
    m = 1 << s
    A = sorted(tuple(gray(s, u)[y] for u in range(m)) for y in range(m // 2))
    B = sorted(tuple(gray(s, lam * u % m)[y] for u in range(m)) for y in range(m // 2))
    return A == B

print("s, units u with phi_s(u x) = permuted phi_s(x):",
      {s: [l for l in range(1, 1 << s, 2) if is_perm(s, l)] for s in (2, 3, 4)})

def run(ex):
    done = set()
    G = elements([1 << x for x in ex])
    for h, e in involutions(ex):
        if e in done:
            continue
        done.add(e)
        cols = columns(ex, h)
        N = len(G) // 2
        idx = [i for i, (s, _) in enumerate(cols) if s == 3]
        res = Counter()
        for ch in product((1, 3), repeat=len(idx)):
            cc = list(cols)
            for i, u in zip(idx, ch):
                s, c = cc[i]
                cc[i] = (s, tuple((u * a) % 8 for a in c))
            B = [to_int(word(g, cc)) for g in G]
            assert is_hadamard(B, N)
            res[(span_rank(B), kernel_dim(B))] += 1
        print("G", [1 << x for x in ex], "height", e, "N", N, "octary columns", len(idx),
              "(rank,kernel): count", sorted(res.items()), flush=True)

for ex in [(3, 2), (3, 1, 1), (3, 2, 1), (3, 3), (3, 2, 2)]:
    run(ex)
