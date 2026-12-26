"""For f+k: how many cheap options can a chain with few cuts offer?
A chain interior is a weight sequence w (spine vertices with pendant paths). m = least number of deletions
when both end hubs are deleted (all pieces <= c).  An option is a deletion set of size exactly m; its end
loads are (prefix before the first cut, suffix after the last cut).  We count Pareto-minimal load pairs
with consumption x+y <= c/2 and maximise this count by local search, for several m."""
import random, sys
from functools import lru_cache

def analyse(w, c):
    n = len(w); P = [0]
    for x in w: P.append(P[-1] + x)
    W = P[-1]
    seg = lambda a, b: P[b] - P[a]          # weight of w[a:b]
    INF = 10**9
    # direct DP: h[a][b] = least cuts inside open interval (a, b) (a, b in -1..n, cuts are vertices)
    from functools import lru_cache
    @lru_cache(None)
    def h(a, b):
        if seg(a+1, b) <= c: return 0
        best = INF
        for t in range(a+1, b):
            if seg(a+1, t) <= c:
                r = h(t, b)
                if r + 1 < best: best = r + 1
        return best
    m = h(-1, n)
    if m == 0: return 0, []
    pairs = set()
    for i in range(n):
        x = P[i]
        if x > c: break
        for j in range(i, n):
            y = W - P[j+1]
            if y > c: continue
            if i == j:
                if m == 1: pairs.add((x, y))
                continue
            inner = h(i, j)
            if inner <= m - 2 <= j - i - 1: pairs.add((x, y))
    par = sorted(p for p in pairs if not any(q != p and q[0] <= p[0] and q[1] <= p[1] for q in pairs))
    return m, par

def score(w, c, mt):
    m, par = analyse(w, c)
    if m != mt: return -1
    return sum(1 for p in par if 2*(p[0]+p[1]) <= c)

if __name__ == '__main__' and len(sys.argv) == 3:
    rnd = random.Random(int(sys.argv[1])); its = int(sys.argv[2])
    for c in (12, 20):
        for mt in (1, 2, 3, 4, 6):
            best = (0, None)
            for start in range(6):
                w = [rnd.randint(1, c) for _ in range(rnd.randint(mt+1, 3*mt+4))]
                s = score(w, c, mt)
                for _ in range(its):
                    v = list(w); i = rnd.randrange(len(v)); r = rnd.random()
                    if r < 0.6: v[i] = rnd.randint(1, c)
                    elif r < 0.8 and len(v) < 40: v.insert(i, rnd.randint(1, c))
                    elif len(v) > 2: v.pop(i)
                    t = score(v, c, mt)
                    if t >= s: w, s = v, t
                if s > best[0]: best = (s, w)
            print(f'c={c} m={mt}: most cheap Pareto options found {best[0]}  w={best[1]}', flush=True)

# block search: chains made of d blocks of total weight c+1 each (so m >= d); maximise cheap options
def block_chain(rows):
    w = []
    for row in rows: w += [row[t+1]-row[t] for t in range(len(row)-1)]
    return w
def rand_row(rnd, c, r):
    b = sorted(rnd.sample(range(1, c+1), r-1)); return [0] + b + [c+1]
if len(sys.argv) > 3 and sys.argv[3] == 'blocks':
    rnd = random.Random(int(sys.argv[1])); its = int(sys.argv[2]); c = int(sys.argv[4])
    for d in range(1, 9):
        best = (0, None)
        for start in range(4):
            rows = [rand_row(rnd, c, rnd.randint(2, 4)) for _ in range(d)]
            m, par = analyse(block_chain(rows), c)
            s = sum(1 for p in par if 2*(p[0]+p[1]) <= c) if m == d else -1
            for _ in range(its):
                nr = [list(r) for r in rows]; k = rnd.randrange(d); nr[k] = rand_row(rnd, c, rnd.randint(2, 5))
                m2, par2 = analyse(block_chain(nr), c)
                t = sum(1 for p in par2 if 2*(p[0]+p[1]) <= c) if m2 == d else -1
                if t >= s: rows, s = nr, t
            if s > best[0]: best = (s, rows)
        print(f'c={c} blocks d={d}: most cheap Pareto options {best[0]}  rows={best[1]}', flush=True)

# exhaustive over block chains with d blocks, rows with at most 3 interior boundaries
if len(sys.argv) > 3 and sys.argv[3] == 'exh':
    import itertools
    c = int(sys.argv[4]); d = int(sys.argv[5])
    rows = [[0] + list(b) + [c+1] for r in (1, 2, 3) for b in itertools.combinations(range(1, c+1), r)]
    best = (0, None); hist = {}
    for combo in itertools.product(rows, repeat=d):
        m, par = analyse(block_chain(combo), c)
        if m != d: continue
        s = sum(1 for p in par if 2*(p[0]+p[1]) <= c)
        hist[s] = hist.get(s, 0) + 1
        if s > best[0]: best = (s, combo, [p for p in par if 2*(p[0]+p[1]) <= c])
    print(f'c={c} d={d} exhaustive (rows with <=3 interior boundaries): max cheap options {best[0]}; histogram {sorted(hist.items())}; example {best[1:]}', flush=True)
