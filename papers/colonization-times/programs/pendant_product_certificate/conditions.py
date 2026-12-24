"""Certify all small (C2) signs and the two analytic endpoint margins."""
from certify import logs, Q, PAIRS


def c2_bounds(M, c):
    d = M+c
    vals = [logs(p*(M+1-p), d) for p in range(1, M+1)
            if p*(M+1-p) < d]
    a = logs(M-1, d)
    b = logs(M+2*c, M+c)
    return (2*sum(v[0] for v in vals)+2*c*Q+2*c*a[0]-b[1],
            2*sum(v[1] for v in vals)+2*c*Q+2*c*a[1]-b[0])


failed = {}
for M in range(2, 10):
    failed[M] = []
    for c in range(1, M+1):
        lo, hi = c2_bounds(M, c)
        assert lo > 0 or hi < 0
        if hi < 0:
            failed[M].append(c)
    assert tuple(failed[M]) == PAIRS[M]
print('CERTIFIED C2 SIGNS: 44 pairs, 18 failures', failed)
g1 = 2*Q+6*logs(9, 11)[0]-logs(12, 11)[1]
gm = (-4*logs(2)[1]-4*logs(10, 9)[1]
      +20*(Q-logs(2)[1]+logs(9, 10)[0])-logs(3, 2)[1])
assert g1 > 0 and gm > 0
print('G(1), M=10: lower integer / (2Q)', g1)
print('G(M), M=10: lower integer / (2Q)', gm)
for M, expected in [(20, 27), (50, 78), (100, 164), (1000, 1711)]:
    assert all(c2_bounds(M, c)[0] > 0 for c in range(1, expected+1))
    assert c2_bounds(M, expected+1)[1] < 0
    print('CERTIFIED INITIAL C2 RANGE', M, expected)
