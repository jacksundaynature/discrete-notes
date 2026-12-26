"""The finite range of Section 6: integer upper bounds for |D_eps|."""
from collections import Counter
from common import *
def bound(X):
    """upper bound of max(max|D|, sum|D|/2), as an integer in units 2^-80"""
    r = [isqrt(x) + 1 for x in X]; return max(max(r), (sum(r) + 1) // 2)
cnt = Counter(); top = (F(0),); second = F(0)
for n in range(7, 301):
    c = None
    for L in lattices(n):
        N = min_norm(*L)
        if N < 9 or (N == 26 and n > 40): continue
        if c is None: c = cosines(n)
        b = bound(det_bounds(L, c)); assert b < p[n] << 80, (n, L)
        cnt[N] += 1; r = F(b, p[n] << 80)
        if r > top[0]: top = (r, n, N, L)
assert sum(cnt.values()) == 8609
assert F(14, 15) <= top[0] < F(14, 15) + F(1, 10**15) and top[3] == (3, 0, 3)
print("minimum norm: number of lattices", dict(sorted(cnt.items())), "(26 stands for >=27)")
print("lattices 8609, all below p_n; largest ratio 14/15 (up to 10^-15) at n=%d, basis (%d,0),(%d,%d)" % ((top[1],) + top[3]))
c = cosines(20); b = bound(det_bounds((20, 18, 1), c, True)); assert min_norm(20, 18, 1) == 3 and b > p[20] << 80
print("control: support {0,1,2}, n=20, is above p_n")
