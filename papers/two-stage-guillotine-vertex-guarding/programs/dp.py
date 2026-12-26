# Two-stage guillotine rectangulations (vertical strips, each cut horizontally).
# RVG optimum by a sweep over heights with a state of m bits (is the current rectangle of
# each column already covered?).  Time O(2^m * n) after sorting the cuts.
import itertools, sys

def rects_of(cols, top):
    """cols[c] = sorted list of interior cut heights of column c; returns rectangles."""
    R = []
    for c, cuts in enumerate(cols):
        ys = [0] + list(cuts) + [top]
        for a, b in zip(ys, ys[1:]): R.append((c, c+1, a, b))
    return R

def dp_opt(cols, top):
    m = len(cols)
    # events: cuts, sorted by height; adjacent columns have no common cut height (T-junctions only)
    ev = sorted((y, c) for c, cuts in enumerate(cols) for y in cuts)
    for (y, c), (y2, c2) in zip(ev, ev[1:]):
        if y == y2: assert abs(c - c2) != 1, 'four-way meeting'
    INF = 10**9
    def boundary(cur):
        # the m+1 vertices of the bottom (or top) side, one at a time; vertex b touches columns b-1 and b
        for b in range(m+1):
            bits = 0
            if b-1 >= 0: bits |= 1 << (b-1)
            if b < m: bits |= 1 << b
            nxt = dict(cur)
            for mask, cost in cur.items():
                if cost + 1 < nxt.get(mask | bits, INF): nxt[mask | bits] = cost + 1
            cur = nxt
        return cur
    cur = boundary({0: 0})
    for y, c in ev:
        nxt = {}
        # two vertices of the cut: on line c (right, touches column c+1 if it exists) and line c+1... (columns 0..m-1; column c lies between lines c and c+1)
        left = c-1 >= 0; right = c+1 < m
        for mask, cost in cur.items():
            for g1 in (0, 1):            # vertex on line c: touches column c (both sides) and column c-1
                for g2 in (0, 1):        # vertex on line c+1: touches column c and column c+1
                    mk = mask
                    cover_c = g1 or g2
                    if g1 and left: mk |= 1 << (c-1)
                    if g2 and right: mk |= 1 << (c+1)
                    below_ok = (mask >> c & 1) or cover_c
                    if not below_ok: continue
                    mk = (mk & ~(1 << c)) | ((1 if cover_c else 0) << c)
                    k = cost + g1 + g2
                    if k < nxt.get(mk, INF): nxt[mk] = k
        cur = nxt
    # top: the top rectangles must be covered, top corners may host guards
    return boundary(cur)[(1 << m) - 1]
