# Universal pocket: w adjacent columns, block rectangles between the first and last cut of each column.
# Inner cuts lie in a central window above every lower boundary and below every upper boundary.
# A  = minimum number of INTERNAL vertices (touching only block rectangles) covering all block rectangles.
# B* = minimum number of internal vertices covering the "core" S = block rectangles of columns 1..w-2 that are
#      neither the first nor the last of their column.  Every non-internal vertex touches an outside rectangle, hence
#      lies on the line left of column 0, on the line right of column w-1, or at a boundary cut, and covers no rectangle
#      of S.  So any solution (with arbitrary extra guards elsewhere) needs >= B* internal guards.  Universal pocket: A == B* > 0.
import random, sys, time
from pocket import build, vertices, solve

def analyse(cols, lo, hi):
    """cols[c] = inner cuts of column c (sorted), lo[c], hi[c] boundary cuts."""
    full = [[lo[c]] + cols[c] + [hi[c]] for c in range(len(cols))]
    R, blk = build(full)
    # rectangle index -> (column, position inside the block stack)
    pos = {}; k = 1
    for c, cuts in enumerate(full):
        m = len(cuts)
        for i in range(1, m): pos[k + i] = (c, i - 1, m - 1)
        k += m + 1
    N = vertices(R)
    if max(len(s) for s in N.values()) > 3: return None
    B = frozenset(i for i, b in enumerate(blk) if b)
    internal = [s for s in N.values() if s and s <= B]
    S = frozenset(i for i in B if 1 <= pos[i][0] <= len(cols) - 2 and 0 < pos[i][1] < pos[i][2] - 1)
    A = solve(internal, [1]*len(internal), B)
    Bs = solve(internal, [1]*len(internal), S) if S else 0
    return A, Bs, len(B), len(S)

def search(w, seed, seconds, maxin=5):
    rng = random.Random(seed); T = time.time() + seconds
    lo = [2 + c % 2 for c in range(w)]; hi = [200 + c % 2 for c in range(w)]
    def slots(c): return [h for h in range(10, 190) if h % 2 == c % 2]
    def sc(inner):
        r = analyse(inner, lo, hi)
        if r is None or r[0] is None or r[1] is None: return None
        return (r[0] - r[1], r[2], r[0], r[1])
    best = None
    while time.time() < T:
        inner = [sorted(rng.sample(slots(c), rng.randint(1, maxin))) for c in range(w)]
        s = sc(inner)
        if s is None: continue
        for _ in range(200):
            new = [list(x) for x in inner]; c = rng.randrange(w); op = rng.random()
            if op < .35 and len(new[c]) < maxin: new[c] = sorted(set(new[c]) | {rng.choice(slots(c))})
            elif op < .55 and len(new[c]) > 1: new[c].pop(rng.randrange(len(new[c])))
            else:
                i = rng.randrange(len(new[c])); new[c][i] = rng.choice(slots(c)); new[c] = sorted(set(new[c]))
            t = sc(new)
            if t is not None and t[0] <= s[0]: inner, s = new, t
            if s[0] <= 0 and s[2] > 0: return s, inner
        if best is None or s < best[0]: best = (s, inner)
    return best

if __name__ == '__main__':
    w = int(sys.argv[2]); r = search(w, int(sys.argv[1]), float(sys.argv[3]))
    print('width', w, 'result (A-B*, block, A, B*) =', r[0]); print('inner cuts', r[1])
