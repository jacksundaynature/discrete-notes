import sys, time
from itertools import product
from common import *
from theorem import columns, involutions
from iso import equivalent

def hadamard_codes(ex, h, units3):
    """all unit choices (1 or 3) for the octary columns (s=3); quaternary ones: 3 is a permutation (checked in units.py)"""
    cols = columns(ex, h)
    G = elements([1 << x for x in ex])
    idx = [i for i, (s, _) in enumerate(cols) if s == 3]
    out = []
    for ch in product((1, 3), repeat=len(idx)):
        cc = list(cols)
        for i, u in zip(idx, ch):
            s, c = cc[i]; cc[i] = (s, tuple((u * a) % 8 for a in c))
        out.append((ch, [to_int(word(g, cc)) for g in G]))
    return out

def run(label, ex, h, pool):
    for ch, B in hadamard_codes(ex, h, None):
        assert is_hadamard(B, 16)
        pool.append((label, ch, B, (span_rank(B), kernel_dim(B))))

pool = []
run("Z8xZ4 h=(4,0)        [Z8^4]", (3, 2), (4, 0), pool)
run("Z8xZ2xZ2 h=(4,0,0)   [Z8^4]", (3, 1, 1), (4, 0, 0), pool)
run("Z8xZ4 h=(0,2)        [Z4^4 Z8^2]", (3, 2), (0, 2), pool)
run("Z8xZ4 h=(4,2)        [Z4^4 Z8^2]", (3, 2), (4, 2), pool)
run("Z8xZ2xZ2 h=(0,1,0)   [alpha1!=0]", (3, 1, 1), (0, 1, 0), pool) if False else None
reps = []                       # (rank,kernel) -> list of (label, words)
classes = {}
t0 = time.time()
for label, ch, B, rk in pool:
    lst = classes.setdefault(rk, [])
    for cl in lst:
        if equivalent(cl["words"], B, 16):
            cl["members"].append((label, ch)); break
    else:
        lst.append({"words": B, "members": [(label, ch)]})
for rk in sorted(classes):
    print("rank,kernel", rk, "classes among codes with these invariants:", len(classes[rk]))
    for i, cl in enumerate(classes[rk]):
        from collections import Counter
        print("   class", i, "size", len(cl["members"]), dict(Counter(m[0] for m in cl["members"])))
print("codes", len(pool), "time %.1fs" % (time.time() - t0))
# control: the iso test must separate codes with different (rank, kernel), and must accept a permuted+translated copy
import random
random.seed(1)
B = pool[0][2]
perm = list(range(16)); random.shuffle(perm)
def pm(w): 
    bits = [(w >> (15 - j)) & 1 for j in range(16)]
    return to_int([bits[perm[j]] for j in range(16)])
a = random.getrandbits(16)
print("control permuted+translated copy equivalent:", equivalent(B, [pm(w) ^ a for w in B], 16))
print("control: codes with different (rank,kernel) are inequivalent by invariants; the test is not run on them")
