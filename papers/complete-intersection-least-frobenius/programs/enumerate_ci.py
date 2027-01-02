"""All complete intersection numerical semigroups with conductor c <= C, built by Delorme's
gluing S = a S1 + b S2 (a in S2 and b in S1 sums of two nonzero elements, gcd(a, b) = 1),
starting from N.  For each semigroup the minimal generators, the conductor and the
multiplicity are recomputed from the generators (not from the gluing formulas), and the
formulas are checked against them.  Python 3, standard library only.

usage: python3 enumerate_ci.py C [table_kmax table_mmax]
"""
import sys
from math import gcd

def members(gens, top):
    """bitmask of the elements of <gens> in [0, top]"""
    s = 1
    for x in range(1, top + 1):
        for g in gens:
            if g <= x and (s >> (x - g)) & 1:
                s |= 1 << x
                break
    return s

def minimal_generators(gens):
    gens = sorted(set(gens))
    res = []
    for x in gens:
        if not (members(res, x) >> x) & 1 if res else True:
            res.append(x)
    return res

def conductor(gens):
    """least c with [c, oo) in <gens> (gcd 1 assumed); computed by brute force"""
    m = min(gens)
    top = 2 * m * max(gens) + 2
    while True:
        s = members(gens, top)
        run, c = 0, None
        for x in range(top + 1):
            if (s >> x) & 1:
                run += 1
                if run == m:
                    c = x - m + 1
                    break
            else:
                run = 0
        if c is not None:
            # c is the start of the first run of m consecutive elements; the conductor is
            # the start of that run: everything after is in S.  Step back over elements.
            while c > 0 and (s >> (c - 1)) & 1:
                c -= 1
            return c
        top *= 2

class SG:
    __slots__ = ("g", "c", "m", "mask", "k")
    def __init__(self, g, c, k):
        self.g, self.c, self.m, self.k = g, c, g[0], k
        self.mask = members(g, c)
    def has(self, x):
        return x >= self.c or (x >= 0 and (self.mask >> x) & 1)
    def nonmin(self, x):
        if x <= 0 or not self.has(x):
            return False
        return any(self.has(y) and self.has(x - y) for y in range(self.m, x - self.m + 1))

def enumerate_ci(C):
    N = SG([1], 0, 0)
    allsg = [N]
    seen = {(1,)}
    done = 0
    while True:
        n = len(allsg)
        new = []
        for i in range(n):
            A = allsg[i]
            for j in range(n):
                if i < done and j < done:
                    continue
                B = allsg[j]
                # S = a A + b B with a in B, b in A; a >= 2 mB, b >= 2 mA
                a = 2 * B.m
                while a * A.c + 2 * A.m * B.c + (a - 1) * (2 * A.m - 1) <= C:
                    if B.nonmin(a):
                        b = 2 * A.m
                        while True:
                            c = a * A.c + b * B.c + (a - 1) * (b - 1)
                            if c > C:
                                break
                            if gcd(a, b) == 1 and A.nonmin(b):
                                g = minimal_generators([a * x for x in A.g] + [b * y for y in B.g])
                                key = tuple(g)
                                if key not in seen:
                                    assert len(g) == len(A.g) + len(B.g), "embedding dimension"
                                    assert conductor(g) == c, "conductor formula"
                                    assert g[0] == min(a * A.m, b * B.m), "multiplicity formula"
                                    seen.add(key)
                                    new.append(SG(g, c, A.k + B.k + 1))
                            b += 1
                    a += 1
        done = n
        if not new:
            return allsg
        allsg += new

if __name__ == "__main__":
    C = int(sys.argv[1])
    kmax = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    mmax = int(sys.argv[3]) if len(sys.argv) > 3 else 0
    L = enumerate_ci(C)
    L.sort(key=lambda S: (S.c, S.g))
    print(f"complete intersections with conductor <= {C}: {len(L)} (including N)")
    byg = {}
    for S in L:
        byg[S.c // 2] = byg.get(S.c // 2, 0) + 1
    print("number by genus g = c/2:", " ".join(f"{g}:{byg[g]}" for g in sorted(byg)))
    viol, eq = 0, []
    for S in L:
        k, m, c = S.k, S.m, S.c
        assert k == len(S.g) - 1
        if k == 0:
            continue
        lhs, rhs = (c + k * m) ** k, k ** k * m ** (k + 1)
        if lhs < rhs:
            viol += 1
            print("VIOLATION", S.g, c)
        if lhs == rhs:
            eq.append(S.g)
    print("violations of Theorem 1:", viol)
    print("equality cases:", eq)
    # equality cases must be T_k(q) = <q^k, q^k + q^(k-1), ..., q^k + 1>
    for g in eq:
        k = len(g) - 1
        q = round(g[0] ** (1 / k))
        while q ** k < g[0]: q += 1
        while q ** k > g[0]: q -= 1
        assert q ** k == g[0] and g == sorted([q ** k] + [q ** k + q ** j for j in range(k)]), g
    print("every equality case is T_k(q)")
    if kmax:
        best = {}
        for S in L:
            key = (S.k, S.m)
            if S.k and (key not in best or S.c < best[key][0]):
                best[key] = (S.c, [S.g])
            elif S.k and S.c == best[key][0]:
                best[key][1].append(S.g)
        print(f"least conductor for e = k+1 generators and multiplicity m (exact where shown; c <= {C}):")
        for k in range(1, kmax + 1):
            row = []
            for m in range(2 ** k, mmax + 1):
                if (k, m) in best:
                    row.append(f"{m}:{best[(k, m)][0]}")
                else:
                    row.append(f"{m}:>{C}")
            print(f"e={k+1}: " + " ".join(row))
