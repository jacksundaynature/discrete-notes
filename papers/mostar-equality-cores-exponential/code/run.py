import random
from math import log2
from mostar import *

random.seed(int(3))
# 1. formula against breadth-first distances
done = 0; big_c = 0
while done < 1500:
    root = random_core(6, random.randint(2, 22))
    G = analyse(root)
    if G['m'] > 90:
        continue
    assert G['slope'] == 0 and G['special'] == 1
    for t in (G['m'], G['m'] + 1):
        d = difference(root, t)
        assert d == beta(G, t % 2), (root, t, d, beta(G, t % 2), G)
    done += 1; big_c = max(big_c, G['c'])
print('formula = breadth-first difference on %d random cores at t=m, m+1 (c up to %d)' % (done, big_c))
# 2. the inequalities of the proof
count = 0; fails = {}; maxc = 0; maxm = 0; bad_small = 0
for trial in range(60000):
    root = random_core(random.choice([4, 10, 30, 80]), random.choice([5, 20, 80, 300]))
    res, G = check_inequalities(root)
    for key, ok in res.items():
        if not ok:
            fails[key] = fails.get(key, 0) + 1
    count += 1; maxc = max(maxc, G['c']); maxm = max(maxm, G['m'])
    H = analyse(root, prefer='smallest')
    bad_small += H['U'] > (1 + log2(H['m'])) * H['L']
print('inequalities on %d random cores (c up to %d, m up to %d): failures %s' % (count, maxc, maxm, fails))
print('control: preferred child = smallest breaks the charging bound on %d cores' % bad_small)
# 3. control: unbounded degree. Bouquet of Theorem 4.2 (using Lemma 4.1) of the source.
def bouquet(c):
    a, l = (9 * c - 23) // 2, (7 * c - 19) // 2
    path = []
    for _ in range(l - 1):
        path = [('b', path)]
    cyc = [('c', 2, {})] * (c - 1)
    # first square carries the path at its antipode (vertex of the path = child)
    return [('c', 2, {2: path})] + cyc + [('b', [])] * a
for c in (3, 5, 7):
    root = bouquet(c)
    m = stats(root)[0]
    print('control: bouquet c=%d, m=%d, difference at t=m,m+1: %d %d' % (c, m, difference(root, m), difference(root, m + 1)))
for c in (41, 101, 201):
    print('control: bouquet c=%d has m=%d; 2^(7c/32-3/2)=%.3g (the bound needs maximum degree 3)' % (c, 12 * c - 21, 2 ** (7 * c / 32 - 1.5)))
# 4. control: a corrupted formula (depth term dropped) is detected
root = [('c', 2, {2: [('c', 2, {})]})]
G = analyse(root); G2 = dict(G, D=0)
print('control: difference %d, formula %g, formula without depth term %g' % (difference(root, G['m']), beta(G, G['m'] % 2), beta(G2, G['m'] % 2)))
