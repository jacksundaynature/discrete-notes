# Structural check of the three-hub lemma on larger cores (no brute force): random guesses
# (used singleton classes, thresholds theta_{x,y} with theta_{x,y}+theta_{y,x} >= doubled length of xy,
# optional hub-free chain with a common segment), filter all balls, and count disjoint pairs that lie on the
# same predicted side.  Expected: 0.
import sys, os, random, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from kappa3_check import build, bfs_all
INF = 10 ** 9

def main(seed, N):
    rnd = random.Random(seed); same = 0; pairs = 0; tri = 0
    for _ in range(N):
        Ls = [rnd.randint(1, 5) for _ in range(3)]; loop = rnd.choice([0, 3, 4, 5])
        n, edges, chains = build(Ls, loop)
        if len(set(frozenset(e) for e in edges)) < len(edges): continue
        D = bfs_all(n, edges); diam = max(max(r) for r in D)
        s = rnd.randint(max(2, diam), diam + 4)
        m2 = n; e2 = []; mid = {}
        for (u, v) in edges: e2 += [(u, m2), (m2, v)]; mid[frozenset((u, v))] = m2; m2 += 1
        D2 = bfs_all(m2, e2)
        # doubled position along chain i from its first end, for every point of the chain
        cp = []
        for pv in chains:
            seq = []
            for a2, b2 in zip(pv, pv[1:]): seq += [a2, mid[frozenset((a2, b2))]]
            seq.append(pv[-1]); cp.append(seq)
        balls = []
        for p in range(n):
            for j in range(1, s // 2 + 1):
                if j + max(D[p]) > s: continue
                balls.append(frozenset(z for z in range(m2) if D2[p][z] <= s - 2 * j))
        def typ(B):
            h = frozenset(x for x in (0, 1, 2) if x in B)
            if h: return h
            for i, seq in enumerate(cp):
                if all(z in seq[1:-1] for z in B): return ('n', i)
            raise AssertionError
        def ext(B, x, i):
            seq = cp[i] if cp[i][0] == x else cp[i][::-1]
            k = 0
            while k < len(seq) and seq[k] in B: k += 1
            return k - 1
        pc = {(0, 1): 0, (1, 0): 0, (1, 2): 1, (2, 1): 1, (2, 0): 2, (0, 2): 2}
        used = {x for x in (0, 1, 2) if rnd.random() < 0.8}
        theta = {}
        for (x, y) in [(0, 1), (1, 2), (2, 0)]:
            L2 = 2 * Ls[pc[(x, y)]]
            t1 = rnd.randint(0, L2); theta[(x, y)] = t1; theta[(y, x)] = rnd.randint(max(0, L2 - t1), L2)
        nch = None
        if rnd.random() < 0.3:
            cand = [i for i in range(len(chains)) if len(cp[i]) > 2]
            if cand:
                nch = rnd.choice(cand); inner = cp[nch][1:-1]
                l = rnd.randrange(len(inner)); r = rnd.randrange(l, len(inner)); common = frozenset(inner[l:r + 1])
        keep = []
        for B in balls:
            t = typ(B)
            if isinstance(t, tuple):
                if nch is None or t[1] != nch or not common <= B: continue
            elif nch is not None:
                if nch < 3:
                    x, y = chains[nch][0], chains[nch][-1]; z = 3 - x - y
                    if t == frozenset([z]): continue
                    if (x in t) != (y in t) and not (common & B): continue
                elif 0 not in t: continue
            if not isinstance(t, tuple) and len(t) == 1:
                (x,) = tuple(t)
                if x not in used: continue
                if any(ext(B, x, pc[(x, y)]) < theta[(x, y)] for y in (0, 1, 2) if y != x): continue
            keep.append((B, t))
        def side(t):
            if isinstance(t, tuple): return 0
            if nch is None: return 0 if len(t) == 1 else 1
            if nch == 3: return 1
            x, y = chains[nch][0], chains[nch][-1]; z = 3 - x - y
            return 0 if t in (frozenset([x]), frozenset([x, z])) else 1
        tri += nch is None and all(any(t == frozenset([x]) for _, t in keep) for x in (0, 1, 2))
        for (B1, t1), (B2, t2) in itertools.combinations(keep, 2):
            if not (B1 & B2):
                pairs += 1
                if side(t1) == side(t2): same += 1
    print('instances', N, 'disjoint pairs', pairs, 'on one predicted side', same, 'instances with all three singleton classes kept', tri)

main(int(sys.argv[1]), int(sys.argv[2]))
