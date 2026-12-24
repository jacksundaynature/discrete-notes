"""(1) Theorem 1 against all rows of the tables of the preperiod in AMR-2026-035 (k=4,6,8,10; Theorem 4 there), for all a<=40 and all residues.
(2) Corollary 3: on each range of s/a, survivor and E are constant and l-Ec is one linear form.   Run in the folder data."""
import re
from fractions import Fraction as F
from formula import formula

def value(t, a, s, c=0):
    """value of a linear expression like 1c+-3/4a-2s"""
    v = F(0)
    for sign, num, var in re.findall(r'([+-]?)(\d+(?:/\d+)?)?([acs]?)', t.replace(' ', '').replace('+-', '-')):
        if num or var: v += (-1 if sign == '-' else 1)*F(num or 1)*{'a': a, 's': s, 'c': c, '': 1}[var]
    return v

def applies(row, a, j, s):
    if int(row[0]) != j or a < int(row[2]): return False
    z = re.split('≤|=', row[1])
    return value(z[0], a, s) <= s <= value(z[2], a, s) if '≤' in row[1] else s == value(z[1], a, s)

def cell(k, s, a, fr):
    x = F(s, a)
    for i, f in enumerate(fr):
        if x == f: return ('=', f)
        if x < f: return (fr[i-1], f)

n = bad = ctl = 0
for k in (4, 6, 8, 10):
    K = k+1; used = set(); possible = 0
    rows = [tuple(x.strip() for x in l.strip().strip('|').split('|')) for l in open('table_k%d.txt' % k, encoding='utf-8') if re.match(r'\| \d', l)]
    for a in range(1, 41):
        for j in range(K):
            for s in range(a):
                possible += 1; mine = [r for r in rows if applies(r, a, j, s)]
                if not mine: continue                  # the tables of AMR-2026-035 start at a least a in each row
                c = a*(K*6*k + j) + s; l, p, E, win = formula(k, a, c); n += 1
                for r in mine:
                    used.add(r); q = value(r[5], a, s, c)
                    bad += value(r[4], a, s, c) != l or p % q != 0 or (win != '0' and p != q); ctl += value(r[4], a, s, c) + 1 != l
    print('(1) k', k, 'rows', len(rows), 'used', len(used), 'residues so far', n, 'differences', bad, 'control', ctl, flush=True)
total = bad = cells = ctl = 0
for k in range(4, 13, 2):
    K = k+1; G = {}; fr = sorted({F(p, q) for q in range(1, k+1) for p in range(q+1)})
    for a in range(1, 61 if k <= 8 else 41):
        for s in range(a):
            z = cell(k, s, a, fr)
            for j in range(K):
                c = a*(K*6*k + j) + s; l, p, E, win = formula(k, a, c); G.setdefault((j, z), []).append((a, s, l-E*c, E, win))
    def linear(z, L):
        if z[0] == '=': return len({F(v, a) for a, s, v, *_ in L}) == 1
        q = next(((x, y) for x in L for y in L if x[0]*y[1] != x[1]*y[0]), None)
        if q is None: return True
        (a1, s1, v1, *_), (a2, s2, v2, *_) = q; d = a1*s2 - a2*s1; u = F(v1*s2 - v2*s1, d); v = F(a1*v2 - a2*v1, d)
        return u.denominator == v.denominator == 1 and all(u*a + v*s == w for a, s, w, *_ in L)
    for (j, z), L in G.items():
        cells += 1; total += len(L); bad += len({x[3:] for x in L}) != 1 or not linear(z, L)
        if len(L) > 2: ctl += linear(z, [L[0][:2] + (L[0][2]+1,) + L[0][3:]] + L[1:])
print('(2) ranges', cells, 'residues', total, 'violations', bad, ' control (one value changed), not noticed', ctl)
