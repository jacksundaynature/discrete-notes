# Search for a "pocket": three adjacent columns A,B,C (block rectangles between lo and hi in each column),
# with outside rectangles above/below in the same columns and one outside rectangle left and right.
# internal vertex = touches only block rectangles.  A = minimum number of internal guards covering all
# block rectangles; B = the same when every non-internal vertex is free.  A pocket needs A == B > 0.
import random, itertools, sys
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from scipy.sparse import lil_matrix

def build(cols, top=100):
    """cols = [(cuts_list, lo_index_range)] given as three lists of cut heights; the first and last cut of each
    column are the block's lower and upper boundary, the rectangles between them are block rectangles."""
    R = []; blk = []
    # outer left / right columns: single rectangles, outside
    R.append((-1, 0, 0, top)); blk.append(False)
    for c, cuts in enumerate(cols):
        ys = [0] + list(cuts) + [top]
        for i, (a, b) in enumerate(zip(ys, ys[1:])):
            R.append((c, a, c+1, b)); blk.append(1 <= i <= len(ys)-3)
    R.append((len(cols), 0, len(cols)+1, top)); blk.append(False)
    return R, blk

def vertices(R):
    pts = set()
    for x0, y0, x1, y1 in R: pts.update([(x0, y0), (x0, y1), (x1, y0), (x1, y1)])
    N = {}
    for (x, y) in pts:
        N[(x, y)] = frozenset(i for i, r in enumerate(R) if r[0] <= x <= r[2] and r[1] <= y <= r[3])
    return N

def solve(sets, costs, universe):
    if not sets: return None
    idx = {e: i for i, e in enumerate(sorted(universe))}
    A = lil_matrix((len(idx), len(sets)))
    for k, s in enumerate(sets):
        for e in s:
            if e in idx: A[idx[e], k] = 1
    r = milp(np.array(costs, float), constraints=LinearConstraint(A.tocsr(), 1, np.inf),
             integrality=np.ones(len(sets)), bounds=Bounds(0, 1))
    return None if r.status != 0 else int(round(r.fun))

def evaluate(cols):
    R, blk = build(cols)
    N = vertices(R)
    if max(len(s) for s in N.values()) > 3: return None
    B = frozenset(i for i, b in enumerate(blk) if b)
    internal = [s for s in N.values() if s and s <= B]
    outside = [s & B for s in N.values() if s and not s <= B and s & B]
    a = solve(internal, [1]*len(internal), B)
    b = solve(internal + outside, [1]*len(internal) + [0]*len(outside), B)
    return a, b, len(B)

if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1])); trials = int(sys.argv[2]); nc = int(sys.argv[3]); kmax = int(sys.argv[4])
    found = {}; feas = 0; gap = {}
    for _ in range(trials):
        ks = [rng.randint(1, kmax) for _ in range(nc)]
        cols = [sorted(rng.sample(range(1, 4*kmax+4), k+2)) for k in ks]
        cols = [[nc*h + c for h in cut] for c, cut in enumerate(cols)]
        r = evaluate(cols)
        if r is None or r[0] is None: continue
        a, b, n = r; feas += 1
        gap[a-b] = gap.get(a-b, 0) + 1
        if a == b and a > 0: found.setdefault((a, n), cols)
    print('columns', nc, 'trials', trials, 'internally coverable', feas, 'gap histogram (A-B):', sorted(gap.items()))
    print('pockets found (K, block size):', sorted(found))
    for k, v in sorted(found.items())[:2]: print(k, v)
