# Control: with one cell type broken (LRU, column 3 set to [6,8]) the incidence check fails;
# parity variants are switched off for both, so only the broken type differs.
import random
from check import *

def offending(H, bad):
    ncol, cols, top = columns(H, set(), bad)
    R, W = rects_of(ncol, cols)
    N = vertex_cover_sets(R)
    mx = maximal_sets(N, W)
    return sum(1 for e in W if sum(e in s for s in mx) != 2)

rng = random.Random(5); n = det = intact = 0
while n < 30:
    H = random_H(rng, rng.randint(2, 4), rng.randint(2, 3), .9)
    if not H or suppress(H) is None: continue
    dirs, _ = cells(H, None)
    if not any(''.join(sorted(d, key='LRUD'.index)) == 'LRU' for d in dirs.values()): continue
    n += 1
    det += offending(H, True) > 0
    intact += offending(H, False) > 0
print('control: broken type detected %d of %d; failures with the intact type on the same inputs: %d' % (det, n, intact))
