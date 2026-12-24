"""Theorem 1 against two known formulas for a=1.
Z: Zhang, Example 2.4(3) (k=4) and Proposition 2.5 (k>=6), {1,k,c}, k even; as used in AMR-2026-028 (check_literature.py)
E: Eriksson, 10.5281/zenodo.24641740, {1,k,M(k-1)-1}, k>=6 even"""
from formula import formula, bound
from states import direct, onset

def zhang(k, c):
    r = c % (k+1); i = (k-r)//2 - 1
    if r in (1, k): return 0, k+1
    if r % 2: return 0, c+k
    if r == k-2: return 0, c+1
    if (k, r) == (4, 0): return c+6, c+1               # an exception in the source
    return i*(c+k+2) - k, c+1

def eriksson(k, M):
    h = k//2; q, r = divmod(M, k+1); c = M*(k-1) - 1
    if 2 <= r <= h: return (r-1)*q*(k*k-1) + (r*r-2)*(k-1) + 2*(r-2) + 1, c+1
    return 0, k+1 if r in (0, k) else c+1 if r == 1 else c+k

n = bad = ctl = 0
for k in range(4, 31, 2):
    for c in range(bound(k, 1), bound(k, 1) + 3*(k+1)):
        z = zhang(k, c); l, p, E, w = formula(k, 1, c); n += 1
        bad += (l, p) != z; ctl += (l, p) != zhang(k, c+1)
print('Zhang: k = 4..30, values', n, 'differences', bad, 'control (c moved by 1)', ctl)
n = bad = nd = bd = 0
for k in range(6, 17, 2):
    for M in range(k+1, 41*(k+1)):
        c = M*(k-1) - 1
        if c < (k+1)*(k+2) + (k//2+5)*(k+1) + 3: continue
        e = eriksson(k, M); l, p, E, w = formula(k, 1, c); n += 1; bad += (l, p) != e
        if k <= 10 and M < 7*(k+1): nd += 1; bd += onset(direct(1, k, c, (k//2+4)*c + 2*p), p) != e[0]
print('Eriksson: pairs (k,M)', n, 'differences', bad, '| direct computation', nd, 'differences', bd)
