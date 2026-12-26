import sys, random
from exhaustive import *
rng = random.Random(int(sys.argv[1])); n = int(sys.argv[2]); ok = fails = 0; sizes = []
while ok + fails < n:
    H = random_H(rng, rng.randint(4, 7), rng.randint(4, 6), rng.uniform(.5, 1))
    d = defaultdict(int)
    for a, b in H: d[a] += 1; d[b] += 1
    if not H or not any(v == 3 for v in d.values()): continue
    if not admissible(H): continue
    try: sizes.append(strict(H)[1]); ok += 1
    except AssertionError as ex: fails += 1; print('FAIL', len(H), ex)
print('random large H: trials', ok + fails, 'failures', fails, 'max rects', max(sizes))
