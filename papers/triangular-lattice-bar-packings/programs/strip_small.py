"""Section 6 for small heights, from the definition (integers and fractions only). usage: strip_small.py STRIP STRIP_CHECK FOLDER
A state is the set of uncovered cells in the last k-1 columns and the set of cells of the next columns that are already covered. In each column the windows
with their first cell there are chosen in all ways; every window inside the strip that ends in the column must meet a chosen window. This does not use the
runs, digits and layers of strip.cpp and strip_check.cpp. The least mean weight per column is enclosed by lo <= value <= hi. Then strip.cpp and
strip_check.cpp must accept mu = floor(lo)-1, and strip.cpp must refuse mu = floor(hi)+1."""
import random, subprocess, sys
from fractions import Fraction as F
S = 10**6

def graph(k, H, A, B):
    cells = {}                                                         # windows by first cell in the strip: (cells, weight)
    for y in range(H): cells.setdefault(y, []).append((frozenset((j, y) for j in range(k)), A[y]))
    for s in range(1-k, H):
        up = [j for j in range(k) if 0 <= s+j < H]
        cells.setdefault(s+up[0], []).append((frozenset((0, s+j) for j in up), B[s+k-1]))
        cells.setdefault(s+up[0], []).append((frozenset((j-up[0], s+j) for j in up), B[s+k-1]))
    W = [frozenset((-j, y) for j in range(k)) for y in range(H)]        # windows of the strip that end in column 0
    for s in range(H-k+1): W += [frozenset((0, s+j) for j in range(k)), frozenset((j-k+1, s+j) for j in range(k))]
    def columns(empty, taken):
        def rec(y, new, c):
            if y == H:
                e = empty | {(0, z) for z in range(H) if (0, z) not in new}
                if not any(w <= e for w in W):
                    yield (frozenset((x-1, z) for x, z in e if x > 1-k), frozenset((x-1, z) for x, z in new if x > 0)), c
                return
            yield from rec(y+1, new, c)
            for w, cw in cells[y]:
                if not w & new: yield from rec(y+1, new | w, c+cw)
        return rec(0, taken, 0)
    start = (frozenset(), frozenset()); num = {start: 0}; E = []; todo = [start]
    for s in todo:
        best = {}
        for t, c in columns(*s):
            if t not in num: num[t] = len(num); todo.append(t)
            best[num[t]] = min(c, best.get(num[t], c))
        E.append(list(best.items()))
    return E

def mean(E, P):
    INF = 1 << 60; f = [0]*len(E); g = None
    for n in range(2*P):
        if n == P: g = f
        f = [min([f[t]+c for t, c in e], default=INF) for e in E]; f = [min(x, INF) for x in f]
    d = [a-b for a, b in zip(f, g) if a < INF//2]
    return F(min(d), P), F(max(d), P)

if __name__ == '__main__':
    strip, check, folder = sys.argv[1:]; rng = random.Random(7); n = ok = 0
    for k, H, P, R in ((3, 3, 840, 3), (3, 4, 840, 3), (4, 4, 210, 1)):
        g = folder+'/small'; subprocess.run([strip, str(k), str(H), '5', 'build', g], check=True, stdout=subprocess.DEVNULL)
        for _ in range(R):
            w = []
            for l in (H, H+k-1):
                z = sorted(rng.randint(0, S) for _ in range(l-1)); w += [b-a for a, b in zip([0]+z, z+[S])]
            E = graph(k, H, w[:H], w[H:]); lo, hi = mean(E, P); w = ' '.join(map(str, w))
            def cert(mu):
                a = subprocess.run([strip, str(k), str(H), '5', 'dump', g], input='%d %d %d %s' % (P, P, mu, w), text=True, capture_output=True).returncode
                return a, subprocess.run([check, str(k), str(H), str(mu), str(S), g+'.pot'], input=w, text=True, capture_output=True).returncode
            x, y = cert(int(lo)-1), cert(int(hi)+1); n += 1; ok += x == (0, 0) and y == (1, 1)
            print('small k %d H %d: states %d, value %.3f to %.3f, accepted at %d: %s, refused at %d: %s' % (k, H, len(E), lo, hi, int(lo)-1, x == (0, 0), int(hi)+1, y == (1, 1)), flush=True)
    print('strips from the definition: %d of %d as expected' % (ok, n))
