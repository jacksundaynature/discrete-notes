"""Builds the ANS-927 reduction from Multicolored Clique and checks it.

For an instance with r colours and n vertices per colour (edge list between colours):
  1. selection claim: colourful clique exists  <=>  max compatible set >= Q   (exact, by type enumeration)
  2. metric claim on the built graph: d(tip z, tip z') <= 16n  <=>  z, z' compatible   (BFS, all item pairs)
  3. robustness: every root has >= K+1 edge-disjoint paths to h0   (unit max-flow, capped at K+1)
  4. forward: if a clique exists, the explicit deletion set has K edges and every component has diameter <= s
  5. adversarial reverse test: random deletion sets of K edges never give a solution when no clique exists
Controls (option --control): 'h0short' (h0 links 2n), 'single' (one h0 path), 'rshort' (R_i link n+u),
'msmall' (M = 1 copies).
"""
import itertools, random, subprocess, sys, os

HERE = os.path.dirname(os.path.abspath(__file__))

def build(r, n, edges, control=None, graph=True):
    # edges: list of ((i,a),(j,b)) with colours i<j in 0..r-1, vertices a,b in 0..n-1
    m, p = len(edges), r * (r - 1) // 2
    M = 1 if control == 'msmall' else m + p + 1
    groups = [('L', i) for i in range(r)] + [('R', i) for i in range(r)] + [('E',)]
    items = []  # (group, level or edge index)
    for i in range(r):
        for t in range(n):
            items += [(('L', i), t)] * M
    for i in range(r):
        for u in range(n):
            items += [(('R', i), u)] * M
    for k in range(m):
        items.append((('E',), k))
    N = len(items)
    Q = r * (n + 1) * M + p
    K = N - Q
    s = 16 * n

    def endpoint(k, i):  # endpoint of edge k in colour i, or None
        for (c, a) in edges[k]:
            if c == i:
                return a
        return None

    def compatible(z, w):
        (g1, x1), (g2, x2) = z, w
        if g1 == g2:
            return True
        pair = {g1[0], g2[0]}
        if pair == {'L', 'R'} and g1[1] == g2[1]:
            t = x1 if g1[0] == 'L' else x2
            u = x2 if g1[0] == 'L' else x1
            return t + u <= n - 1
        if 'E' in pair:
            (gt, lev), k = (z, x2) if g1[0] != 'E' else (w, x1)
            a = endpoint(k, gt[1])
            if a is None:
                return True
            return lev <= a if gt[0] == 'L' else lev <= n - 1 - a
        return True

    def link_len(z, hub):
        g, x = z
        A, B = hub
        if g not in (A, B):
            return 3 * n
        if A == B:
            return 2 * n
        other = B if g == A else A
        if g[0] in 'LR' and other[0] in 'LR':
            if g[1] == other[1]:  # L_i R_i hub
                if g[0] == 'L':
                    return 2 * n + x
                return (n + x) if control == 'rshort' else (n + 1 + x)
            return 2 * n
        if g[0] == 'E':
            a = endpoint(x, other[1])
            if other[0] == 'L':
                a = n - 1 if a is None else a
                return 2 * n - a
            a = 0 if a is None else a
            return 2 * n - (n - 1 - a)
        # threshold root at a hub shared with E
        return 2 * n + x

    if not graph:
        return dict(items=items, N=N, Q=Q, K=K, s=s, M=M, m=m, p=p, compatible=compatible)
    hubs = [(groups[a], groups[b]) for a in range(len(groups)) for b in range(a, len(groups))]
    V = 0
    E = []
    def newv():
        nonlocal V
        V += 1
        return V - 1
    def path(u, v, length):
        prev = u
        for _ in range(length - 1):
            w = newv(); E.append((prev, w)); prev = w
        E.append((prev, v))
    roots = [newv() for _ in range(N)]
    hubv = {h: newv() for h in hubs}
    h0 = newv()
    for zi, z in enumerate(items):
        for h in hubs:
            path(roots[zi], hubv[h], link_len(z, h))
    h0len = 2 * n if control == 'h0short' else 3 * n
    copies = 1 if control == 'single' else K + 1
    for zi in range(N):
        for _ in range(copies):
            path(roots[zi], h0, h0len)
    tips, tailfirst = [], []
    for zi in range(N):
        tailfirst.append(len(E))
        prev = roots[zi]
        for _ in range(6 * n):
            w = newv(); E.append((prev, w)); prev = w
        tips.append(prev)
    return dict(items=items, N=N, Q=Q, K=K, s=s, M=M, m=m, p=p, V=V, E=E, roots=roots,
                h0=h0, tips=tips, tailfirst=tailfirst, compatible=compatible)

def run_graph(G, deleted, cap, diam):
    inp = [f"{G['V']} {len(G['E'])}"] + [f"{u} {v}" for u, v in G['E']]
    inp += [str(len(deleted)), " ".join(map(str, deleted)) or ""]
    inp += [str(len(G['tips'])), " ".join(map(str, G['tips']))]
    inp += [str(len(G['roots'])), " ".join(map(str, G['roots']))]
    inp += [f"{G['h0']} {cap} {1 if diam else 0}"]
    out = subprocess.run([os.path.join(HERE, 'graphcheck')], input="\n".join(inp) + "\n",
                         capture_output=True, text=True, check=True).stdout.split("\n")
    T = len(G['tips'])
    dist = [list(map(int, out[1 + i].split())) for i in range(T)]
    res = {'dist': dist}
    for line in out[1 + T:]:
        if line.startswith('DIAM'):
            res['diam'] = int(line.split()[1])
        if line.startswith('MINFLOW'):
            res['minflow'] = int(line.split()[1])
    return res

def clique_exists(r, n, edges):
    es = set(frozenset(e) for e in edges)
    for choice in itertools.product(range(n), repeat=r):
        if all(frozenset({(i, choice[i]), (j, choice[j])}) in es for i in range(r) for j in range(i + 1, r)):
            return True
    return False

def max_compatible(G):
    # copies of a type are mutually compatible; enumerate sets of types (pairwise compatible), weight = multiplicity
    types, weight = [], []
    for z in G['items']:
        if types and types[-1] == z:
            weight[-1] += 1
        else:
            types.append(z); weight.append(1)
    T = len(types)
    nb = [sum(1 << j for j in range(T) if j != i and G['compatible'](types[i], types[j])) for i in range(T)]
    best = 0
    def rec(cand, w):
        nonlocal best
        if w + sum(weight[j] for j in range(T) if cand >> j & 1) <= best:
            return
        if cand == 0:
            best = max(best, w); return
        j = (cand & -cand).bit_length() - 1
        rec(cand & nb[j], w + weight[j])
        rec(cand & ~(1 << j), w)
    rec((1 << T) - 1, 0)
    return best

def check(r, n, edges, control=None, diam=True, adversarial=0, rng=None):
    G = build(r, n, edges, control)
    cl = clique_exists(r, n, edges)
    mc = max_compatible(G)
    ok_sel = (mc >= G['Q']) == cl
    res = run_graph(G, [], G['K'] + 1, False)
    items, N = G['items'], G['N']
    ok_metric = all((res['dist'][a][b] <= G['s']) == G['compatible'](items[a], items[b])
                    for a in range(N) for b in range(a + 1, N))
    ok_flow = res['minflow'] >= G['K'] + 1
    ok_fwd = None
    if cl:
        # explicit solution: keep levels <= a_i, <= n-1-a_i and the p clique edges
        es = set(frozenset(e) for e in edges)
        choice = next(c for c in itertools.product(range(n), repeat=r)
                      if all(frozenset({(i, c[i]), (j, c[j])}) in es for i in range(r) for j in range(i + 1, r)))
        keep = []
        for zi, (g, x) in enumerate(items):
            if g[0] == 'L' and x <= choice[g[1]]: keep.append(zi)
            elif g[0] == 'R' and x <= n - 1 - choice[g[1]]: keep.append(zi)
            elif g[0] == 'E' and all(choice[c] == a for (c, a) in edges[x]): keep.append(zi)
        keep = keep[:G['Q']]
        kept = set(keep)
        deleted = [G['tailfirst'][zi] for zi in range(N) if zi not in kept]
        r2 = run_graph(G, deleted, 0, diam)
        ok_fwd = len(keep) == G['Q'] and len(deleted) == G['K'] and (not diam or r2['diam'] <= G['s'])
        if not diam:  # tips of kept items within s
            ok_fwd = ok_fwd and all(r2['dist'][a][b] <= G['s'] for a in keep for b in keep)
    adv_bad = 0
    if adversarial and not cl:
        for _ in range(adversarial):
            deleted = rng.sample(range(len(G['E'])), G['K'])
            r2 = run_graph(G, deleted, 0, False)
            # solution iff all components have diameter <= s; necessary condition checked on tips:
            # intact tips in h0's component pairwise within s
            comp = {}
            for zi in range(N):
                key = min(j for j in range(N) if r2['dist'][zi][j] >= 0)
                comp.setdefault(key, []).append(zi)
            big = max(comp.values(), key=len)
            if len(big) >= G['Q'] and all(r2['dist'][a][b] <= G['s'] for a in big for b in big):
                adv_bad += 1
    return dict(clique=cl, maxcomp=mc, Q=G['Q'], N=N, K=G['K'], V=G['V'], sel=ok_sel, metric=ok_metric,
                flow=ok_flow, fwd=ok_fwd, adv_bad=adv_bad)

def all_edge_sets(r, n):
    pairs = [((i, a), (j, b)) for i in range(r) for j in range(i + 1, r) for a in range(n) for b in range(n)]
    for mask in range(1 << len(pairs)):
        yield [pairs[k] for k in range(len(pairs)) if mask >> k & 1]

if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'selection':  # selection claim only, every instance with given r, n
        r, n = int(sys.argv[2]), int(sys.argv[3])
        control = None if sys.argv[4] == 'none' else sys.argv[4]
        cnt = bad = yes = 0
        example = None
        for edges in all_edge_sets(r, n):
            G = build(r, n, edges, control, graph=False)
            cl = clique_exists(r, n, edges)
            ok = (max_compatible(G) >= G['Q']) == cl
            cnt += 1; yes += cl; bad += not ok
            if not ok and example is None:
                example = edges
        print(f"selection r={r} n={n} control={control} instances={cnt} with_clique={yes} failures={bad} first_failure={example}")
    if mode == 'all22':  # every instance with r=2, n=2
        control = sys.argv[2] if len(sys.argv) > 2 else None
        rng = random.Random(7)
        tot = {}
        for edges in all_edge_sets(2, 2):
            c = check(2, 2, edges, control, diam=True, adversarial=3, rng=rng)
            for k in ('sel', 'metric', 'flow'):
                tot[k] = tot.get(k, 0) + (not c[k])
            tot['fwd_fail'] = tot.get('fwd_fail', 0) + (c['fwd'] is False)
            tot['fwd_checked'] = tot.get('fwd_checked', 0) + (c['fwd'] is not None)
            tot['adv_bad'] = tot.get('adv_bad', 0) + c['adv_bad']
            tot['n'] = tot.get('n', 0) + 1
            tot['maxV'] = max(tot.get('maxV', 0), c['V'])
        print(f"r=2 n=2 control={control} instances={tot['n']} max_vertices={tot['maxV']} "
              f"selection_failures={tot['sel']} metric_failures={tot['metric']} flow_failures={tot['flow']} "
              f"forward_checked={tot['fwd_checked']} forward_failures={tot['fwd_fail']} adversarial_solutions={tot['adv_bad']}")
    elif mode == 'sample':  # random instances for given r, n
        r, n, cnt, seed = map(int, sys.argv[2:6])
        maxm = int(sys.argv[6])
        diam = sys.argv[7] == '1'
        control = None if sys.argv[8] == 'none' else sys.argv[8]
        adv = int(sys.argv[9])
        rng = random.Random(seed)
        pairs = [((i, a), (j, b)) for i in range(r) for j in range(i + 1, r) for a in range(n) for b in range(n)]
        for _ in range(cnt):
            k = rng.randint(r * (r - 1) // 2, maxm)
            edges = rng.sample(pairs, k)
            c = check(r, n, edges, control, diam=diam, adversarial=adv, rng=rng)
            print(f"r={r} n={n} m={len(edges)} clique={c['clique']} maxcomp={c['maxcomp']} Q={c['Q']} N={c['N']} K={c['K']} "
                  f"V={c['V']} control={control} selection={c['sel']} metric={c['metric']} flow={c['flow']} forward={c['fwd']} adversarial_solutions={c['adv_bad']}")
