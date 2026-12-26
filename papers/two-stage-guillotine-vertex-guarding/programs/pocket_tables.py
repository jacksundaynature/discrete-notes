# Second, independent check of the three pockets, by the two rules of the paper (no code shared with pcert.py),
# and the markdown tables of Section 4.
import re
from pbuild import POCKET
L = open('../logs/pocket_certificates.txt').read().splitlines()
cert = {}
for i, line in enumerate(L):
    m = re.match(r'width (\d+):', line)
    if m:
        w = int(m.group(1)); ind = L[i+2].split(':')[1].split()
        K = int(re.match(r'\s+(\d+) internal', L[i+3]).group(1))
        cert[w] = (ind, [L[i+4+j].split() for j in range(K)])
INF = float('inf'); out = []
for w in sorted(POCKET):
    T = [sorted(c) for c in POCKET[w]]; ind, verts = cert[w]
    ends = [[-INF] + c + [INF] for c in T]
    iv = lambda r: (ends[r[0]][r[1]], ends[r[0]][r[1]+1])
    par = lambda r: tuple(map(int, r.split('.')))
    I = [par(r) for r in ind]
    for c, p in I: assert 1 <= c <= w-2 and 1 <= p <= len(T[c]) - 1, 'not core'
    for x in I:
        for y in I:
            if x >= y: continue
            if x[0] == y[0]: assert abs(x[1] - y[1]) > 1, ('stacked', x, y)
            if abs(x[0] - y[0]) == 1: assert min(iv(x)[1], iv(y)[1]) < max(iv(x)[0], iv(y)[0]), ('overlap', x, y)
    covered = set(); rows = []
    for v in verts:
        R = [par(r) for r in v]
        cols = [r[0] for r in R]
        c = max(set(cols), key=cols.count); two = sorted(r for r in R if r[0] == c); (one,) = [r for r in R if r[0] != c]
        d = one[0]; i = two[1][1]
        assert two[0] == (c, i-1) and abs(c - d) == 1 and 0 <= d < w
        y = T[c][i-1]                                   # height of cut i of column c
        assert iv(one)[0] < y < iv(one)[1], ('third rectangle', v)
        covered |= set(R); rows.append((c, i, d, R))
    allr = {(c, p) for c in range(w) for p in range(len(T[c]) + 1)}
    assert covered == allr and len(rows) == len(I)
    nm = lambda r: '%d.%d' % r
    out.append('**Width %d** (%d block rectangles, K = %d).\n' % (w, len(allr), len(I)))
    out.append('Inner cuts, column by column: ' + '; '.join('%d: %s' % (c, ' '.join(map(str, T[c]))) for c in range(w)) + '.\n')
    fm = lambda t: '-inf' if t == -INF else 'inf' if t == INF else str(t)
    out.append('I_%d (rectangle and height interval): ' % w + ', '.join('%s (%s,%s)' % (nm(r), fm(iv(r)[0]), fm(iv(r)[1])) for r in sorted(I)) + '.\n')
    out.append('The %d vertices (column c, cut i, neighbouring column d: rectangles touched):\n' % len(rows))
    out.append('| c | i | d | height | touches |\n|---|---|---|---|---|')
    for c, i, d, R in sorted(rows):
        out.append('| %d | %d | %d | %d | %s |' % (c, i, d, T[c][i-1], ' '.join(nm(r) for r in sorted(R))))
    out.append('')
    print('width %d: independent set of %d core rectangles and %d vertices covering all %d block rectangles: verified' % (w, len(I), len(rows), len(allr)))
open('../logs/pocket_tables.md', 'w').write('\n'.join(out) + '\n')
