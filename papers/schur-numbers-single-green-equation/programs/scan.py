import sys, time
from sat import *
for k in map(int, sys.argv[1:]):
    t0 = time.time()
    N = S(k) - 1
    nv, cl, v = base(k, N + 1)
    m = solve(nv, cl)
    if m is not None:
        print(k, "k%11 =", k % 11, "single threshold WRONG", flush=True)
        continue
    nv, cl, v = base(k, N)
    nv = green_sum(k, N, nv, cl, v)
    m = solve(nv, cl)
    print(k, "k%11 =", k % 11, "threshold ok; extra colouring on [S-1]:", m is not None,
          word(m, N) if m else "", "(%.0fs)" % (time.time() - t0), flush=True)
