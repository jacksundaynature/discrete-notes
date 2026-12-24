"""Compare the certified table with formulas from the literature, and count the classes they cover.

Usage: python3 check_literature.py DIR      (DIR contains the files proof_h*.jsonl)

Formulas used (as we read them):
  M  : Manabe, arXiv:2609.05358v3, Table 1 (pure periodicity, 2 <= a, gcd(a,b,c) = 1, c != a+b)
  Z1 : Zhang, Example 2.4 and Proposition 2.5 ({1,b}, b even)
  Z2 : Zhang, Proposition 3.1 ({a,2a});  Z3 : Zhang, Proposition 4.1 with {a,a+1}
  P  : Pan, arXiv:2611.31336v2, Theorem 12 with Zhang's Example 5.1 ({6,17}), positive preperiods only
  L  : Low, arXiv:2612.36820v1, Theorem C.1 ({a,2a+1,(3a+1)k}, a >= 3)
A class with g = gcd(a,b,r) > 1 is reduced to (a/g, b/g, r/g) first: (l,p) scales by g.
Values are pairs (coefficient of c, constant)."""
import sys, glob, json
from math import gcd
from collections import Counter

def manabe(a, b, r):
    """least period if pure, else None"""
    h = a + b; k, e = divmod(b, a)
    if b <= 2*a:
        if a <= r <= b: return (0, h)
        if r == 0 or r > b: return (1, a)
        if b - a <= r < a: return (1, b)
        return None
    if e == 0: return (1, b) if k % 2 else None
    if r in (a, b): return (0, h)
    if r == b - 2*a: return (1, a)
    if k % 2 and e <= r % (2*a) <= a: return (1, b)
    if k % 2 == 0 and a <= r % (2*a) <= a + e and r <= b + e: return (1, b)
    return None

def zhang1(b, r):
    """{1,b}, b even, c large"""
    if b == 4 and r == 0: return (1, 6), (1, 1)
    if b == 2: return ((0, 0), (1, 1)) if r == 0 else ((0, 0), (0, 3))
    if r in (1, b): return (0, 0), (0, b+1)
    if r % 2: return (0, 0), (1, b)
    if r == b - 2: return (0, 0), (1, 1)
    m = (b - r)//2 - 1
    return (m, m*(b+2) - b), (1, 1)

def zhang2(a, r):
    l = (1, a - r) if 0 < r < a else (0, 0)
    if 2*r == a: return l, (0, 3*a//2)
    return l, ((0, 3*a) if a < 2*r and r <= 2*a else (1, a))

def zhang3(a, r):
    b = a + 1
    return (0, 0), ((0, a+b) if a <= r <= b else (1, a) if r == 0 or r > b else (1, b))

def scale(x, g): return (x[0], x[1]*g)

D = [json.loads(s) for f in sorted(glob.glob(sys.argv[1] + '/proof_h*.jsonl')) for s in open(f)]
n = Counter(); bad = Counter(); left = 0; left_prim = 0; left_bases = set()
def compare(name, got, want, key):
    n[name] += 1
    if got != want:
        bad[name] += 1
        if bad[name] <= 5: print('DIFFERENT', name, key, got, want)
for d in D:
    a, b, r = d['a'], d['b'], d['r']; l, p = tuple(d['l']), tuple(d['p'])
    g = gcd(gcd(a, b), r); A, B, R = a//g, b//g, r//g; key = (a, b, r); known = False
    if A >= 2:
        m = manabe(A, B, R)
        compare('M pure or not', l == (0, 0), m is not None, key)
        if m is not None: compare('M period', p, scale(m, g), key); known = True
    else:
        x = zhang1(B, R); compare('Z1', (l, p), (scale(x[0], g), scale(x[1], g)), key); known = True
    if b == 2*a: compare('Z2', (l, p), zhang2(a, r), key); known = True
    if B == A + 1: x = zhang3(A, R); compare('Z3', (l, p), (scale(x[0], g), scale(x[1], g)), key); known = True
    if (a, b) == (6, 17) and l != (0, 0):
        lam = r if r <= 4 else r - 12
        compare('P', (0 <= lam <= 4, l, p), (True, (9 - 2*lam, 147 - 35*lam), (1, 6)), key); known = True
    if B == 2*A + 1 and A >= 3 and R == 0:
        compare('L', (l, p), ((1, g*(3*A+2)), (1, g*A)), key); known = True
    if not known:
        left += 1; left_prim += g == 1
        if g == 1: left_bases.add((a, b))
print('classes', len(D), ' bases', len({(d['a'], d['b']) for d in D}))
print('positive preperiod', sum(d['l'] != [0, 0] for d in D))
for k in n: print(f'{k:15s} compared {n[k]:6d}  different {bad[k]}')
print('classes covered by none of these formulas:', left, ' of these with gcd(a,b,c) = 1:', left_prim, 'for', len(left_bases), 'bases')
