# Two-stage (vertical strips, each cut horizontally) construction with pockets instead of Phi.
# Scale: 200 units per row; a cell has 16 columns (10 units wide each) and 12 rows.
import itertools
from collections import defaultdict
from build import template as old_template, cells, random_H

S = 200; ROWS = 12; WCOL = 16; CX = 8              # units per row, rows per cell, columns per cell, centre column
# universal pockets (inner cut templates, found by univ.py; values are heights with the parity of the local column)
POCKET = {
 7: [[78], [23, 35, 73, 103], [42, 48, 140, 176], [11, 19, 63, 103], [22, 54, 86, 116, 118], [13, 19, 153, 175], [118]],
 8: [[46], [33, 39, 107, 109], [82, 96, 148, 174], [37, 51, 57, 119, 141], [54, 76, 116, 118], [125, 135, 137, 187], [46, 50, 70, 114], [59]],
 9: [[62], [45, 67, 155, 157], [104, 138, 164, 180], [65, 93], [150, 174], [51, 79, 97, 109], [10, 34], [45, 63, 91, 151], [130]],
}

def sh(col):   # stagger of odd columns, in units
    return 10 * (col % 2)

def cell_targets(d, parity):
    """target intervals of a cell of type d in rows, by local column 0..15."""
    t = old_template(set(d), parity); out = defaultdict(list)
    for j, L in t.items():
        for a, b in L: out[j + 6].append((a, b))
    if 'L' in d:
        for j in range(0, 6): out[j].append((5, 7) if j % 2 == 0 else (6, 8))
    if 'R' in d:
        for j in range(12, 16): out[j].append((5, 7) if j % 2 == 0 else (6, 8))
    return out

GROUPS = {   # (first column, last column, 'low' or 'high' slab of every column)
 'LR': [(0,7,'low'),(8,15,'low'),(0,7,'high'),(8,15,'high')],
 'UD': [(0,7,'low'),(9,15,'low')],
 '': [(0,7,'low'),(8,15,'low')],
 'LU': [(0,8,'low'),(9,15,'low'),(0,7,'high')],
 'LD': [(0,7,'low'),(0,8,'high'),(9,15,'low')],
 'RU': [(0,7,'low'),(8,15,'low'),(9,15,'high')],
 'RD': [(0,7,'low'),(8,15,'high'),(9,15,'low')],
 'LRU': [(0,7,'low'),(8,15,'low'),(0,7,'high'),(9,15,'high')],
 'LRD': [(0,7,'low'),(9,15,'low'),(0,7,'high'),(8,15,'high')],
 'LUD': [(0,7,'low'),(0,7,'high'),(9,15,'low')],
 'RUD': [(0,7,'low'),(9,15,'low'),(9,15,'high')],
}

def key(d): return ''.join(sorted(d, key='LRUD'.index))

def build(H, par):
    """H: grid graph (edges between grid points); par: set of midpoint cells with the parity variant.
    returns (rects, targets, pockets) with rects = (x0, y0, x1, y1, kind) kind = -1 target, >=0 pocket id."""
    dirs, mid = cells(H, None)
    X = max(x for x, y in dirs); Y = max(y for x, y in dirs)
    ncol = WCOL * (X + 1); top = ROWS * S * (Y + 1)
    tg = defaultdict(list)                       # absolute target intervals per column
    for X0 in range(X + 1):
        for Y0 in range(Y + 1):
            d = dirs.get((X0, Y0), set())
            if not d: continue
            for j, L in cell_targets(d, (X0, Y0) in par).items():
                c = WCOL * X0 + j
                for a, b in L:
                    tg[c].append((int(round((ROWS*Y0 + a) * S)) + sh(c), int(round((ROWS*Y0 + b) * S)) + sh(c)))
    slabs = {}                                   # (cell x, cell y, local col) -> list of (lo, hi) sorted
    for X0 in range(X + 1):
        for Y0 in range(Y + 1):
            for j in range(WCOL):
                c = WCOL * X0 + j
                lo = 0 if Y0 == 0 else ROWS * Y0 * S + sh(c)
                hi = ROWS * (Y0 + 1) * S if Y0 == Y else ROWS * (Y0 + 1) * S + sh(c)
                ts = sorted((a, b) for a, b in tg[c] if lo <= a and b <= hi + 0)
                cur = lo; L = []
                for a, b in ts:
                    assert a >= cur, 'overlapping targets'
                    if a > cur: L.append((cur, a))
                    cur = b
                if hi > cur: L.append((cur, hi))
                slabs[(X0, Y0, j)] = L
    cuts = defaultdict(set); pockets = []
    for c in range(ncol):
        for a, b in tg[c]: cuts[c].update((a, b))
    for X0 in range(X + 1):
        for Y0 in range(Y + 1):
            d = dirs.get((X0, Y0), set()); name = key(d)
            for (c0, c1, which) in GROUPS[name]:
                cols = list(range(c0, c1 + 1)); w = len(cols)
                assert w in POCKET, (name, c0, c1)
                sel = []
                for j in cols:
                    L = slabs[(X0, Y0, j)]
                    assert L, ('no slab', name, j, which)
                    sel.append(L[0] if which == 'low' else L[-1])
                gl = [WCOL * X0 + j for j in cols]
                lo = max(a for a, b in sel); hi = min(b for a, b in sel)
                vals = sorted({v for L in POCKET[w] for v in L}); rank = {v: i for i, v in enumerate(vals)}
                base = (lo // 4) * 4 + 4
                assert base + 4 * len(vals) + 3 < hi, ('window too small', name, lo, hi)
                for k, c in enumerate(gl):
                    cuts[c].update((sel[k][0], sel[k][1]))
                    for v in POCKET[w][k]:
                        cuts[c].add(base + 4 * rank[v] + (1 if c % 2 == 0 else 3))
                pockets.append((len(pockets), gl, sel))
    # slabs not used by a pocket must not exist
    used = defaultdict(int)
    for pid, gl, sel in pockets:
        for c, (a, b) in zip(gl, sel): used[(c, a, b)] += 1
    for (X0, Y0, j), L in slabs.items():
        for a, b in L: assert used[(WCOL * X0 + j, a, b)] == 1, ('slab not tiled once', X0, Y0, j, a, b)
    # rectangles
    rects = []; kind = []
    pk = {}
    for pid, gl, sel in pockets:
        for c, (a, b) in zip(gl, sel): pk[(c, a, b)] = pid
    for c in range(ncol):
        ys = sorted(cuts[c] | {0, top})
        ts = {(a, b) for a, b in tg[c]}
        for a, b in zip(ys, ys[1:]):
            rects.append((10 * c, a, 10 * (c + 1), b))
            if (a, b) in ts: kind.append(-1); continue
            # pocket membership: the block range [lo,hi] containing (a,b)
            pid = None
            for (cc, lo_, hi_), p in pk.items():
                if cc == c and lo_ <= a and b <= hi_: pid = p; break
            assert pid is not None, ('free rectangle', c, a, b)
            kind.append(pid)
    return rects, kind, pockets
