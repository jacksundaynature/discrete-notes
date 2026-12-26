import random, sys
from dp import *
from check import cover_min
from build import vertex_cover_sets
rng = random.Random(int(sys.argv[1])); n = int(sys.argv[2]); done = 0
while done < n:
    m = rng.randint(1, 4); top = 40
    cols = [sorted(rng.sample(range(1, top), rng.randint(0, 5))) for _ in range(m)]
    try: a = dp_opt(cols, top)
    except AssertionError: continue
    R = [(x0, y0, x1, y1) for x0, x1, y0, y1 in rects_of(cols, top)]
    N = vertex_cover_sets(R)
    assert max(len(s) for s in N.values()) <= 3
    b = cover_min(N.values(), frozenset(range(len(R))))
    done += 1
    if a != b: print('MISMATCH', cols, a, b); break
else: print('dp == ILP on', done, 'random two-stage partitions with up to 4 columns')
