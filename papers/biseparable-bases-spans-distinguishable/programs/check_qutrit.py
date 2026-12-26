"""All 27 three-qutrit sets U_hqm: the complement W is not spanned by vectors whose three
flattenings all have rank <= 2.  Independent of any description of W by tiles: W is computed as
a nullspace, and we look for differences w_a - w_b whose cube lies in the span of the 3x3 minors."""
from fractions import Fraction
from itertools import product, combinations, permutations
from vectors import *

def mul(a, b):
    out = {}
    for k1, v1 in a.items():
        for k2, v2 in b.items():
            k = tuple(sorted(k1 + k2))
            out[k] = out.get(k, 0) + v1 * v2
    return out

def reduce(v, piv):
    v = {k: x for k, x in v.items() if x}
    while v:
        k = max(v)
        if k not in piv:
            return v
        c = v[k]
        for j, a in piv[k].items():
            v[j] = v.get(j, 0) - c * a
            if not v[j]:
                del v[j]
    return v

def analyse(h, q, m, cuts=(0, 1, 2)):
    U = qutrit_ubb(h, q, m)
    assert len(U) == 19 and all(dot(a, b) == 0 for i, a in enumerate(U) for b in U[:i])
    W = nullspace(U, 27)
    assert len(W) == 8
    cell = [{(j,): W[j][i] for j in range(8) if W[j][i]} for i in range(27)]   # linear forms in t
    piv = {}
    for cut in cuts:
        mat = [[None] * 9 for _ in range(3)]
        for idx in product(range(3), repeat=3):
            rest = [idx[i] for i in range(3) if i != cut]
            mat[idx[cut]][3 * rest[0] + rest[1]] = cell[9 * idx[0] + 3 * idx[1] + idx[2]]
        for cols in combinations(range(9), 3):
            det = {}
            for p in permutations(range(3)):
                sign = (-1) ** sum(p[i] > p[j] for i, j in combinations(range(3), 2))
                for k, x in mul(mul(mat[0][cols[p[0]]], mat[1][cols[p[1]]]), mat[2][cols[p[2]]]).items():
                    det[k] = det.get(k, 0) + sign * x
            r = reduce(det, piv)
            if r:
                k = max(r)
                piv[k] = {j: a / r[k] for j, a in r.items()}
    found = []
    for a, b in combinations(range(27), 2):
        d = {k: cell[a].get(k, 0) - cell[b].get(k, 0) for k in set(cell[a]) | set(cell[b])}
        d = {k: x for k, x in d.items() if x}
        if d and not reduce(mul(mul(d, d), d), piv):
            found.append([d.get((j,), Fraction(0)) for j in range(8)])
    free = len(nullspace(found, 8))        # dim of {w in W : all found differences vanish}
    return len(piv), len(found), free

if __name__ == "__main__":
    for h, q, m in product(range(3), repeat=3):
        rank, n, dim = analyse(h, q, m)
        print("h q m = %d %d %d: rank of minors %d, differences with cube in the span %d, "
              "they cut W (dim 8) down to dim %d" % (h, q, m, rank, n, dim), flush=True)
        assert dim < 8
    rank, n, dim = analyse(0, 0, 0, cuts=(0,))
    print("control, first flattening only: rank %d, differences %d, dim %d" % (rank, n, dim))
    print("ALL QUTRIT CHECKS PASSED")
