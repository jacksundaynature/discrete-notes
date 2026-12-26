# Certificates for the universal pockets: for each width, A (internal cover of all block rectangles),
# B* (internal cover of the core S), and an independent set of K core rectangles (no internal vertex touches two of them).
import itertools, sys
from pocket import build, vertices, solve
from univ import analyse
from pbuild import POCKET
import numpy as np

def info(w):
    inner = POCKET[w]
    lo = [2 + c % 2 for c in range(w)]; hi = [10**4 + c % 2 for c in range(w)]
    inner = [[4*v + (1 if c % 2 == 0 else 3) for v in inner[c]] for c in range(w)]   # same mapping type as pbuild
    A, Bs, nb, ns = analyse(inner, lo, hi)
    full = [[lo[c]] + inner[c] + [hi[c]] for c in range(w)]
    R, blk = build(full); N = vertices(R)
    B = frozenset(i for i, b in enumerate(blk) if b)
    pos = {}; k = 1
    for c, cuts in enumerate(full):
        m = len(cuts)
        for i in range(1, m): pos[k + i] = (c, i - 1, m - 1)
        k += m + 1
    S = [i for i in B if 1 <= pos[i][0] <= w - 2 and 0 < pos[i][1] < pos[i][2] - 1]
    internal = [s for s in N.values() if s and s <= B]
    # conflict graph on S: two rectangles share an internal vertex
    conf = {i: set() for i in S}
    for s in internal:
        t = [i for i in s if i in conf]
        for a, b in itertools.combinations(t, 2): conf[a].add(b); conf[b].add(a)
    # maximum independent set by branch and bound
    best = []
    def rec(cand, cur):
        nonlocal best
        if len(cur) + len(cand) <= len(best): return
        if not cand:
            if len(cur) > len(best): best = list(cur)
            return
        v = cand[0]
        rec([u for u in cand[1:] if u not in conf[v]], cur + [v])
        rec(cand[1:], cur)
    rec(sorted(S, key=lambda v: len(conf[v])), [])
    # explicit cover of all block rectangles by K internal vertices (from the integer program)
    import numpy as np
    from scipy.optimize import milp, LinearConstraint, Bounds
    from scipy.sparse import lil_matrix
    Bl = sorted(B); idx = {e: i for i, e in enumerate(Bl)}
    M = lil_matrix((len(Bl), len(internal)))
    for k, sset in enumerate(internal):
        for e in sset: M[idx[e], k] = 1
    r = milp(np.ones(len(internal)), constraints=LinearConstraint(M.tocsr(), 1, np.inf), integrality=np.ones(len(internal)), bounds=Bounds(0, 1))
    chosen = [internal[k] for k in range(len(internal)) if r.x[k] > .5]
    name = lambda i: '%d.%d' % (pos[i][0], pos[i][1])
    cover = [sorted(name(i) for i in sset) for sset in chosen]
    indep = sorted(name(i) for i in best)
    return A, Bs, nb, ns, len(best), indep, cover

for w in sorted(POCKET):
    A, Bs, nb, ns, ind, indep, cover = info(w)
    print('width %d: block rectangles %d, core %d, A=%d, B*=%d, independent core rectangles %d  ->  universal pocket with K=%d: %s' %
          (w, nb, ns, A, Bs, ind, A, 'yes' if A == Bs == ind else 'NO'))
    print('   rectangles are named column.position (position counted from the bottom of the block, from 0)')
    print('   independent core rectangles:', ' '.join(indep))
    print('   %d internal vertices covering all block rectangles (each vertex lists the rectangles it touches):' % len(cover))
    for c in cover: print('     ', ' '.join(c))
