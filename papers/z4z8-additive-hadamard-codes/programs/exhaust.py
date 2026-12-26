"""Exhaustive search over all column multisets (every homomorphism class, trivial one included)."""
from itertools import product
from common import *
from theorem import predicted

def run(ex):
    s = max(ex)
    M = 1 << s
    G = elements([1 << x for x in ex])
    N = len(G) // 2
    classes, seen = [], set()
    for chi in product(*[range(1 << e) for e in ex]):
        full = tuple((c << (s - e)) % M for c, e in zip(chi, ex))
        if full in seen:
            continue
        o = 1
        while any((o * a) % M for a in full):
            o *= 2
        seen.update(tuple((u * a) % M for a in full) for u in range(1, max(o, 2), 2))
        j = max(o.bit_length() - 1, 1)          # trivial character: a zero binary coordinate
        c = tuple(a >> (s - j) for a in full)
        S = [(1 << (j - 1)) - 2 * sum(gray(j, sum(x * y for x, y in zip(c, g)) % (1 << j))) for g in G]
        classes.append((1 << (j - 1), j, c, S, o == 1))
    classes.sort(key=lambda t: -t[0])
    sols, nodes = [], 0
    def dfs(i, left, acc, chosen):
        nonlocal nodes
        nodes += 1
        if left == 0:
            if all(v <= 0 for v in acc[1:]):
                sols.append(tuple(chosen))
            return
        if i == len(classes) or any(v > left for v in acc[1:]):   # one binary coordinate lowers S by at most 1
            return
        w, j, c, S, _ = classes[i]
        a, k = acc, 0
        while k * w <= left:
            dfs(i + 1, left - k * w, a, chosen + [i] * k)
            a = [x + y for x, y in zip(a, S)]
            k += 1
    dfs(0, N, [0] * len(G), [])
    out = []
    for sol in sols:
        al = [0] * s
        for i in sol:
            al[classes[i][1] - 1] += 1
        S = [sum(classes[i][3][k] for i in sol) for k in range(len(G))]
        neg = [G[k] for k in range(1, len(G)) if S[k]]
        out.append((tuple(al), tuple(neg), len(set(sol)) == len(sol)))
    hs = [h for h in product(*[(0, 1 << (e - 1)) for e in ex]) if any(h)]
    print("G", [1 << x for x in ex], "N", N, "classes", len(classes), "nodes", nodes, "solutions", len(sols),
          "involutions", len(hs))
    ok = sorted(n[0] for _, n, _ in out) == sorted(hs) and all(len(n) == 1 and d for _, n, d in out)
    for al, neg, _ in out:
        e = min(x - 1 for x, y in zip(ex, neg[0]) if y)
        ok = ok and al == predicted(ex, e)
    print("   types", sorted(set(a for a, _, _ in out)), "one solution per involution, types as predicted:", ok, flush=True)

if __name__ == "__main__":
    import sys
    for ex in [(1, 1), (2, 1), (2, 2), (3, 1), (3, 2), (4, 1), (2, 1, 1), (3, 1, 1), (4, 2), (3, 3), (2, 2, 1)]:
        run(ex)
