"""Conjecture 12: for D = complement of the a-th power of C_n, check  m > 2n-2+t  (so D is not a TRVG)
for 2a+5 <= n <= 2a+7.  Edges and triangles are counted by brute force from the definition (cyclic distance > a)."""
from itertools import combinations
def counts(a, n):
    adj = lambda i, j: min((i - j) % n, (j - i) % n) > a
    m = sum(adj(i, j) for i, j in combinations(range(n), 2))
    t = sum(adj(i, j) and adj(j, k) and adj(i, k) for i, j, k in combinations(range(n), 3))
    return m, t
rows = {}
for a in range(3, 41):
    for n in range(2 * a + 4, 2 * a + 8):
        m, t = counts(a, n)
        s = n - 2 * a
        ex = m - (2 * n - 2 + t)
        assert m == n * (s - 1) // 2
        tf = 0 if s < a + 3 else n * ((s - a - 1) * (s - a - 2) // 2) // 3
        assert t == tf, (a, n, t, tf)
        if s == 4: assert ex < 0, (a, n, ex)          # control: n = 2a+4 is a TRVG, so (1) must not be violated
        else: assert ex > 0, (a, n, ex)
        rows.setdefault((s, a if a < 5 else 5), set()).add(ex)
for k in sorted(rows): print("s=%d a%s: excess %s" % (k[0], "=%d" % k[1] if k[1] < 5 else ">=5", sorted(rows[k])[:4]))
print("checked a=3..40, n=2a+4..2a+7")
