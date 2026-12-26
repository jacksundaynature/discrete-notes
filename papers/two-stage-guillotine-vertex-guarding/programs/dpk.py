# Sweep from left to right for two-stage rectangulations with at most k rectangles per strip.
# State: the set of covered rectangles of the current strip.  O(m * 2^(3k) * k).
import random, sys
from dp import rects_of
from check import cover_min
from build import vertex_cover_sets

def dpk_opt(cols, top):
    m = len(cols); INF = 10**9
    ys = [[0] + list(c) + [top] for c in cols]
    def rect_mask(c, y):                       # rectangles of strip c that contain the height y (closed)
        return sum(1 << i for i in range(len(ys[c]) - 1) if ys[c][i] <= y <= ys[c][i+1])
    cur = {0: 0}                                # covered rectangles of strip b (before line b)
    for b in range(m + 1):
        H = set([0, top])
        if b > 0: H |= set(cols[b-1])
        if b < m: H |= set(cols[b])
        V = [(rect_mask(b-1, y) if b > 0 else 0, rect_mask(b, y) if b < m else 0) for y in sorted(H)]
        sub = {(0, 0): 0}                       # (mask left strip, mask right strip) -> fewest vertices of this line
        for l, r in V:
            for (a, c), k in list(sub.items()):
                key = (a | l, c | r)
                if k + 1 < sub.get(key, INF): sub[key] = k + 1
        full = (1 << (len(ys[b-1]) - 1)) - 1 if b > 0 else 0
        nxt = {}
        for s, cost in cur.items():
            for (a, c), k in sub.items():
                if (s | a) != full: continue
                if cost + k < nxt.get(c, INF): nxt[c] = cost + k
        cur = nxt
    return cur[0]

if __name__ == '__main__':
    rng = random.Random(int(sys.argv[1])); n = int(sys.argv[2]); done = 0
    while done < n:
        m = rng.randint(1, 8); top = 60
        cols = [sorted(rng.sample(range(1, top), rng.randint(0, 4))) for _ in range(m)]
        R = [(x0, y0, x1, y1) for x0, x1, y0, y1 in rects_of(cols, top)]
        N = vertex_cover_sets(R)
        if max(len(s) for s in N.values()) > 3: continue
        done += 1
        a = dpk_opt(cols, top); b = cover_min(N.values(), frozenset(range(len(R))))
        if a != b: print('MISMATCH', cols, a, b); break
    else: print('column sweep == ILP on', done, 'random two-stage partitions with up to 8 strips and 5 rectangles per strip')
