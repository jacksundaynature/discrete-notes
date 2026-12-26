import sys
from sat import *
def longest(k):
    N = S(k) - 1
    while True:
        nv, cl, v = base(k, N + 1)
        m = solve(nv, cl)
        if m is None:
            return N
        N += 1
        last = word(m, N)
for k in map(int, sys.argv[1:]):
    N = longest(k)
    nv, cl, v = base(k, N)
    print(k, "U-1 =", N, "U-S =", N + 1 - S(k), word(solve(nv, cl), N), flush=True)
