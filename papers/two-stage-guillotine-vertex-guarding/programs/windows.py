# For every cell type and group: the common interval of the slabs of the group, in rows (cell-relative).
from pbuild import cell_targets, GROUPS, S, ROWS, sh, POCKET
out = []
for name, groups in GROUPS.items():
    d = set(name)
    for parity in (False, True) if name in ('LR', 'UD') else (False,):
        t = cell_targets(d, parity) if d else {}
        for c0, c1, which in groups:
            los, his = [], []
            for j in range(c0, c1 + 1):
                T = sorted((int(round(a*S)) + sh(j), int(round(b*S)) + sh(j)) for a, b in t.get(j, []))
                lo, hi = sh(j), ROWS*S + sh(j); cur = lo; slabs = []
                for a, b in T:
                    if a > cur: slabs.append((cur, a))
                    cur = b
                if hi > cur: slabs.append((cur, hi))
                a, b = slabs[0 if which == 'low' else -1]; los.append(a); his.append(b)
            out.append((min(his) - max(los), name or 'empty', parity, c0, c1, which, max(los)/S, min(his)/S))
out.sort()
need = max(4*len({v for c in POCKET[w] for v in c}) + 8 for w in POCKET)
print('smallest common interval: %g rows (%s, strips %d-%d, %s); the inner cuts need less than %g rows' % (out[0][0]/S, out[0][1], out[0][3], out[0][4], out[0][5], need/S))
assert out[0][0] > need
