# Adds up the branch outputs of check_noSym_r4lines (argument: directory) and validates them strictly:
# exactly the files branch_1.txt .. branch_80.txt, in each one a row for every length 5..13 and one footer.
import sys, re, collections, os
d = sys.argv[1]
T = collections.Counter(); B = collections.Counter(); best = 0
ok = True
for v in range(1, 81):
    f = os.path.join(d, 'branch_%d.txt' % v)
    if not os.path.exists(f): print('missing', f); ok = False; continue
    rows = {}; footers = 0
    for l in open(f):
        m = re.match(r'length (\d+): tested (\d+) bad (\d+)$', l.strip())
        if m: rows[int(m[1])] = (int(m[2]), int(m[3]))
        m = re.match(r'longest bad containing a basis: (\d+)', l)
        if m: footers += 1; best = max(best, int(m[1]))
    if sorted(rows) != list(range(5, 14)) or footers != 1: print('incomplete', f); ok = False; continue
    for n, (t, b) in rows.items(): T[n] += t; B[n] += b
for n in sorted(T): print('length', n, 'tested', T[n], 'bad', B[n])
print('branches checked 80 ok' if ok else 'FAILED', 'longest', best)
if not ok or B[13] != 0 or T[13] == 0: sys.exit(1)
