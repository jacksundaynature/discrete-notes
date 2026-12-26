# every grid subgraph (degrees 2/3, every component with a branch vertex, simple after suppression):
# validity of the partition and the structure of the target graph (no ILP).
import sys, time
from collections import defaultdict
from pcheck import *
from exhaustive import admissible

if __name__ == '__main__':
    w, h = int(sys.argv[1]), int(sys.argv[2])
    E = [((x, y), (x+1, y)) for x in range(w-1) for y in range(h)] + [((x, y), (x, y+1)) for x in range(w) for y in range(h-1)]
    cnt = fails = 0; t0 = time.time()
    for mask in range(1, 1 << len(E)):
        H = [E[i] for i in range(len(E)) if mask >> i & 1]
        d = defaultdict(int)
        for a, b in H: d[a] += 1; d[b] += 1
        if max(d.values()) > 3 or min(d.values()) < 2 or not admissible(H): continue
        cnt += 1
        try:
            par = parity_choice(H); R, kind, pk = build(H, par); N = valid(R); structure(H, R, kind, N)
        except AssertionError as ex: fails += 1; print('FAIL', H, ex, flush=True)
    print('grid %dx%d: checked %d subgraphs, failures %d, %.0f s' % (w, h, cnt, fails, time.time() - t0))
