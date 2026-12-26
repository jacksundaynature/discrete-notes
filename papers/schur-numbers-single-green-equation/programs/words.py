"""SAT: one colouring of [S_k] passing the single test, for 6<=k<=9 and 13<=k<=49."""
from sat import *
for k in list(range(6, 10)) + list(range(13, 50)):
    N = S(k)
    nv, cl, v = base(k, N)
    m = solve(nv, cl)
    assert m is not None, k
    print(k, word(m, N))
