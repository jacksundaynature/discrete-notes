import sys, time
from collections import Counter
sys.argv = ['x']
exec(open('equiv16.py').read().split("pool = []")[0])
N = 32
pool = []
def run32(label, ex, h):
    cols = columns(ex, h)
    assert all(s == 3 for s, _ in cols) and len(cols) == 8
    G = elements([1 << x for x in ex])
    seen = set()
    for ch in product((1, 3), repeat=8):
        cc = [(s, tuple((u * a) % 8 for a in c)) for (s, c), u in zip(cols, ch)]
        B = [to_int(word(g, cc)) for g in G]
        pool.append((label, ch, B, (span_rank(B), kernel_dim(B))))
for ex, hs in [((3, 3), [(4, 0), (0, 4), (4, 4)]), ((3, 2, 1), [(4, 0, 0)]), ((3, 1, 1, 1), [(4, 0, 0, 0)])]:
    for h in hs:
        run32("G=%s h=%s" % ([1 << x for x in ex], h), ex, h)
print("codes", len(pool), Counter(p[3] for p in pool), flush=True)
classes = {}
t0 = time.time()
for label, ch, B, rk in pool:
    lst = classes.setdefault(rk, [])
    for cl in lst:
        if equivalent(cl["words"], B, N):
            cl["n"] += 1; break
    else:
        lst.append({"words": B, "n": 1, "first": (label, ch)})
    if time.time() - t0 > 1500: print("time cap"); break
for rk in sorted(classes):
    print("rank,kernel", rk, "iso classes:", len(classes[rk]), "sizes", [c["n"] for c in classes[rk]], flush=True)
print("time %.1f" % (time.time() - t0))
