# Independent brute force on small random guillotine rectangulations (n <= 9):
# minimum number of vertex guards covering all rectangles, by subset enumeration by size,
# against the ILP of check.py (cover_min) on the same incidence data.
import random, itertools, sys
from check import cover_min, valid
from build import vertex_cover_sets

def rand_guillotine(rng, box, n):
    if n == 1: return [box]
    x0, y0, x1, y1 = box
    k = rng.randint(1, n-1)
    if rng.random() < .5 and x1-x0 >= 2:
        c = rng.randint(x0+1, x1-1)
        return rand_guillotine(rng, (x0, y0, c, y1), k) + rand_guillotine(rng, (c, y0, x1, y1), n-k)
    if y1-y0 >= 2:
        c = rng.randint(y0+1, y1-1)
        return rand_guillotine(rng, (x0, y0, x1, c), k) + rand_guillotine(rng, (x0, c, x1, y1), n-k)
    return rand_guillotine(rng, box, 1) if False else [box]

def brute(R):
    N = vertex_cover_sets(R)
    sets = list(N.values()); n = len(R)
    full = (1 << n) - 1
    masks = [sum(1 << i for i in s) for s in sets]
    for k in range(1, n+1):
        for comb in itertools.combinations(masks, k):
            m = 0
            for x in comb: m |= x
            if m == full: return k
if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1])); done = bad = 0
    while done < int(sys.argv[2]):
        n = rng.randint(2, 9)
        R = rand_guillotine(rng, (0, 0, 12, 12), n)
        if len(R) != n: continue
        N = vertex_cover_sets(R)
        if max(len(s) for s in N.values()) > 3 or len(N) != 2*n+2: continue
        a = brute(R); b = cover_min(N.values(), frozenset(range(n)))
        done += 1
        if a != b: bad += 1; print('MISMATCH', R, a, b)
    print('brute vs ILP on small guillotine rectangulations:', done, 'instances, mismatches', bad)
