import sys, random, time
from collections import defaultdict
from pcheck import *
from exhaustive import admissible
rng = random.Random(int(sys.argv[1])); n = int(sys.argv[2]); done = fails = 0; sizes = []
while done < n:
    H = random_H(rng, rng.randint(3, 4), rng.randint(3, 4), rng.uniform(.6, 1))
    if not H: continue
    d = defaultdict(int)
    for a, b in H: d[a] += 1; d[b] += 1
    if not admissible(H) or not any(v == 3 for v in d.values()): continue
    try: r = full(H, True); sizes.append(r['rects']); print(done + 1, r, flush=True)
    except AssertionError as ex: fails += 1; print('FAIL', H, ex, flush=True)
    done += 1
print('large random instances (ILP on all rectangles): trials', done, 'failures', fails, 'max rectangles', max(sizes))
