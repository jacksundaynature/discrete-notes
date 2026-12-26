# Control: damage the width-8 pocket (drop the last inner cut of its fourth column).  The optimum formula must then fail.
import random
from collections import defaultdict
import pbuild
import pcheck
from pbuild import random_H
from check import suppress
rng = random.Random(1); n = det = 0
pbuild.POCKET[8][3] = pbuild.POCKET[8][3][:-1]
while n < 6:
    H = random_H(rng, rng.randint(2, 3), rng.randint(2, 3), rng.uniform(.6, 1))
    if not H or suppress(H) is None: continue
    d = defaultdict(int)
    for a, b in H: d[a] += 1; d[b] += 1
    if not any(v == 3 for v in d.values()): continue
    n += 1
    try: pcheck.full(H, True)
    except AssertionError as ex: det += 1; print('detected:', str(ex)[:80])
print('control (damaged width-8 pocket): detected %d of %d' % (det, n))
