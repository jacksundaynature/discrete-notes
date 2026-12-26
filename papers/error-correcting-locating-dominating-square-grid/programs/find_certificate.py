"""Search for the certificate (LP/MILP, needs numpy and scipy). Not needed for the proof:
data/certificate.txt is checked by check.py alone. Run as: python3 find_certificate.py OUT.txt"""
import sys
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import csr_matrix, hstack

NB = [(1, 0), (-1, 0), (0, 1), (0, -1)]
CENTRES = [(x, y) for y in (1, 2) for x in (1, 2, 3)]
cells = sorted({(x + a, y + b) for x, y in CENTRES for a, b in NB + [(0, 0)]}, key=lambda c: (c[1], c[0]))
I = {c: i for i, c in enumerate(cells)}
n_cells = len(cells)

# patterns of non-detectors: rows of a 0/1 matrix
P = ((np.arange(2 ** n_cells)[:, None] >> np.arange(n_cells)) & 1).astype(np.int8)
for x, y in CENTRES:
    P = P[P[:, [I[(x + a, y + b)] for a, b in NB + [(0, 0)]]].sum(1) <= 2]
for u in CENTRES:
    for v in CENTRES:
        if u < v and abs(u[0] - v[0]) == 1 and abs(u[1] - v[1]) == 1:
            Nu = {(u[0] + a, u[1] + b) for a, b in NB + [(0, 0)]}
            Nv = {(v[0] + a, v[1] + b) for a, b in NB + [(0, 0)]}
            P = P[P[:, [I[c] for c in sorted(Nu ^ Nv)]].sum(1) <= 3]
m = len(P)

blocks, keylists, bases = [], [], []
for dx, dy in ((1, 0), (0, 1)):
    base = [c for c in cells if (c[0] + dx, c[1] + dy) in I]
    w = 1 << np.arange(len(base), dtype=np.int64)
    ka = P[:, [I[c] for c in base]].astype(np.int64) @ w
    kb = P[:, [I[(c[0] + dx, c[1] + dy)] for c in base]].astype(np.int64) @ w
    keys, inv = np.unique(np.concatenate([ka, kb]), return_inverse=True)
    M = csr_matrix((np.r_[np.ones(m), -np.ones(m)], (np.r_[np.arange(m), np.arange(m)], inv)), shape=(m, len(keys)))
    blocks.append(M)
    keylists.append(keys)
    bases.append(base)
M = hstack(blocks).tocsr()
M.sum_duplicates()
M.eliminate_zeros()
n = M.shape[1]
load = P[:, [I[c] for c in CENTRES]].sum(1).astype(float)
r = milp(np.ones(2 * n), constraints=LinearConstraint(hstack([M, -M]).tocsr(), -np.inf, 2 - load + 1e-9),
         integrality=np.ones(2 * n), bounds=Bounds(0, 6), options={"time_limit": 120})
phi = np.round(r.x[:n] - r.x[n:]).astype(int)
assert (load + M @ phi <= 2 + 1e-9).all()
print("patterns", m, "unknowns", n, "nonzero", (phi != 0).sum(), r.message)
with open(sys.argv[1], "w") as out:
    out.write("# f|g  value  cells of the non-detector set, as xy pairs ('-' = empty set)\n")
    off = 0
    for name, base, keys in zip("fg", bases, keylists):
        for i, key in enumerate(keys):
            if phi[off + i]:
                cs = [c for j, c in enumerate(base) if int(key) >> j & 1]
                out.write("%s %+d %s\n" % (name, phi[off + i], " ".join("%d%d" % c for c in cs) or "-"))
        off += len(keys)
