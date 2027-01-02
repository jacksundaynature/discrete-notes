"""usage: python3 presentations.py G

Independent check (no gluing): list all numerical semigroups of genus <= G by brute force,
decide complete intersection by counting the relations of a minimal presentation
(Rosales' graph method), and compare with the gluing enumeration and with the bound
(c + k m)^k >= k^k m^(k+1), k = e - 1."""
import sys, itertools
from functools import lru_cache
G = int(sys.argv[1])

def semigroups(G):
    # tree of numerical semigroups by removing minimal generators > Frobenius (Rosales et al.)
    # a semigroup is represented by its set of gaps (frozenset)
    out = [frozenset()]
    frontier = [frozenset()]
    for g in range(1, G + 1):
        new = []
        for gaps in frontier:
            F = max(gaps) if gaps else -1
            gens = mingens(gaps)
            for x in gens:
                if x > F:
                    new.append(gaps | {x})
        out += new
        frontier = new
    return out

def member(gaps, x):
    return x >= 0 and x not in gaps

def mingens(gaps):
    F = max(gaps) if gaps else -1
    m = min(x for x in range(1, F + 3) if x not in gaps)
    res = []
    for x in range(m, max(F + m, m) + 1):
        if x in gaps: continue
        if not any(member(gaps, x - y) and (x - y) > 0 for y in range(m, x) if y not in gaps):
            res.append(x)
    return res

def factorizations(n, gens):
    res = []
    def rec(i, rem, cur):
        if i == len(gens) - 1:
            if rem % gens[i] == 0:
                res.append(tuple(cur + [rem // gens[i]]))
            return
        for t in range(rem // gens[i] + 1):
            rec(i + 1, rem - t * gens[i], cur + [t])
    rec(0, n, [])
    return res

def relations(gaps):
    gens = mingens(gaps)
    F = max(gaps) if gaps else -1
    bound = F + 2 * max(gens) + min(gens) + 1
    total = 0
    for n in range(1, bound + 1):
        if n in gaps: continue
        fs = factorizations(n, gens)
        if len(fs) < 2: continue
        # components: factorizations joined when their supports meet
        parent = list(range(len(fs)))
        def find(i):
            while parent[i] != i:
                parent[i] = parent[parent[i]]; i = parent[i]
            return i
        for i in range(len(fs)):
            for j in range(i + 1, len(fs)):
                if any(a and b for a, b in zip(fs[i], fs[j])):
                    parent[find(i)] = find(j)
        comps = len({find(i) for i in range(len(fs))})
        total += comps - 1
    return gens, total

sg = semigroups(G)
ci = []
sym_other = []
for gaps in sg:
    if not gaps:
        continue
    gens, r = relations(gaps)
    if r == len(gens) - 1:
        ci.append((max(gaps) + 1, gens))
    elif max(gaps) + 1 == 2 * len(gaps):
        sym_other.append((max(gaps) + 1, gens))
byg = {}
for c, g in ci:
    byg[c // 2] = byg.get(c // 2, 0) + 1
print("semigroups", len(sg), "complete intersections (genus 1..%d)" % G, len(ci))
print("by genus", [byg.get(g, 0) for g in range(1, G + 1)])
bad = 0; eq = []
for c, g in ci:
    m, k = g[0], len(g) - 1
    lhs, rhs = (c + k * m) ** k, k ** k * m ** (k + 1)
    if lhs < rhs: bad += 1; print("VIOLATION", g, c)
    if lhs == rhs: eq.append(g)
print("violations", bad, "equality cases", eq)
below = [g for c, g in sym_other if (c + (len(g) - 1) * g[0]) ** (len(g) - 1) < (len(g) - 1) ** (len(g) - 1) * g[0] ** len(g)]
below2 = [g for g in below if g[0] >= 2 ** (len(g) - 1)]
print("symmetric, not complete intersection:", len(sym_other), "of them below the bound:", len(below),
      "of these with m >= 2^(e-1):", len(below2), "first:", below2[:3])
# compare with the gluing enumeration of enumerate_ci.py (conductor <= 2G)
from enumerate_ci import enumerate_ci
glued = set(tuple(S.g) for S in enumerate_ci(2 * G) if S.c > 0)
mine = set(tuple(g) for c, g in ci)
print("same set as gluing enumeration:", glued == mine, len(glued), len(mine))
