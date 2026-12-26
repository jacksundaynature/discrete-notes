"""Exact checks for the report.  Python 3, standard library only.
A star: I = label sets of the arcs p_i -> c,  O = label sets of the arcs c -> q_j."""
import itertools, random
from functools import lru_cache

# ---------- covers straight from the definitions ----------
def all_paths(I, O):
    """(vertices covered, occupancy) ; occupancy = dict vertex -> set of times, for both conventions"""
    P = [(frozenset([('p', i)]), {}, {}) for i in range(len(I))]
    P += [(frozenset([('q', j)]), {}, {}) for j in range(len(O))] + [(frozenset(['c']), {}, {})]
    for i, A in enumerate(I):
        for a in A:
            P.append((frozenset([('p', i), 'c']), {('p', i): {a}, 'c': {a+1}}, {('p', i): {a}, 'c': {a}}))
    for j, B in enumerate(O):
        for b in B:
            P.append((frozenset(['c', ('q', j)]), {'c': {b}, ('q', j): {b+1}}, {'c': {b}, ('q', j): {b}}))
    for i, A in enumerate(I):
        for j, B in enumerate(O):
            for a in A:
                for b in B:
                    if a < b:
                        V = frozenset([('p', i), 'c', ('q', j)])
                        P.append((V, {('p', i): {a}, 'c': set(range(a+1, b+1)), ('q', j): {b+1}},
                                     {('p', i): {a}, 'c': set(range(a, b+1)), ('q', j): {b}}))
    return P

def min_cover(I, O, conv):
    P = all_paths(I, O)
    allv = frozenset([('p', i) for i in range(len(I))] + [('q', j) for j in range(len(O))] + ['c'])
    occ = [p[conv] for p in P]
    def ok(x, y):
        return all(not (occ[x][v] & occ[y][v]) for v in occ[x] if v in occ[y])
    comp = [[ok(x, y) for y in range(len(P))] for x in range(len(P))]
    order = sorted(allv, key=str)
    def rec(cov, chosen, left):
        miss = [v for v in order if v not in cov]
        if not miss: return True
        if left == 0 or len(miss) > 3*left: return False
        for x in range(len(P)):
            if miss[0] in P[x][0] and all(comp[x][y] for y in chosen):
                if rec(cov | P[x][0], chosen+[x], left-1): return True
        return False
    k = 1
    while not rec(frozenset(), [], k): k += 1
    return k

# ---------- maximum number of merges by exhaustive recursion ----------
def merges(I, O, conv):
    gap = 0 if conv == 1 else 1          # next a >= b (half-open) or a > b (closed)
    @lru_cache(None)
    def f(t, ui, uo):
        best = 0
        for i, A in enumerate(I):
            if ui >> i & 1: continue
            for a in A:
                if a < t: continue
                for j, B in enumerate(O):
                    if uo >> j & 1: continue
                    for b in B:
                        if b > a: best = max(best, 1 + f(b+gap, ui | 1 << i, uo | 1 << j))
        return best
    return f(0, 0, 0)

# ---------- the network, with compressed labels; min-cost flow by Bellman-Ford ----------
def network(I, O, control=False):
    """Theorem 1: one pair of nodes for every label of an outgoing arc"""
    times = sorted({b for B in O for b in B}); E = []        # [u, v, capacity, cost]
    for i, A in enumerate(I):
        E.append(['s', ('p', i), 1, 0])
        for a in A:
            n = next((b for b in times if b > a or (control and b == a)), None)
            if n is not None: E.append([('p', i), (n, 0), 1, 0])
    for j, B in enumerate(O):
        E.append([('q', j), 't', 1, 0]); E += [[(b, 1), ('q', j), 1, 0] for b in B]
    return E + [[(x, 0), (x, 1), 1, 0] for x in times] + [[(x, 1), (y, 0), 1, 0] for x, y in zip(times, times[1:])]

def network_ext(I, O, cap, wi, wo, tau):
    """Proposition 2: weights, travel times, capacities"""
    times = sorted({b for B in O for b in B} | {a+tau(i, a) for i, A in enumerate(I) for a in A}); E = []
    for i, A in enumerate(I): E += [['s', ('p', i), 1, 0]] + [[('p', i), (a+tau(i, a), 0), 1, -wi[i, a]] for a in A]
    for j, B in enumerate(O): E += [[('q', j), 't', 1, 0]] + [[(b, 1), ('q', j), 1, -wo[j, b]] for b in B]
    E += [[(x, 0), (x, 1), cap(x), 0] for x in times]
    return E + [[(x, 1), (y, 0), min([cap(t) for t in range(x+1, y)]+[len(I)]), 0] for x, y in zip(times, times[1:])]

def closed_by_guessing(I, O):
    """Proposition 4: every common label is reserved for one side"""
    C = sorted({a for A in I for a in A} & {b for B in O for b in B}); best = 0
    for k in range(len(C)+1):
        for X in itertools.combinations(C, k):
            Y = set(C)-set(X)
            best = max(best, len(flow_values(network([[a for a in A if a not in Y] for A in I], [[b for b in B if b not in X] for B in O])))-1)
    return best

def flow_values(E):
    """list of minimum costs of flows of value 0,1,2,... (successive shortest paths)"""
    arcs = []
    for u, v, c, w in E: arcs += [[u, v, c, w], [v, u, 0, -w]]
    nodes = {x for e in arcs for x in e[:2]} | {'s', 't'}; out = [0]
    while True:
        d = {v: None for v in nodes}; d['s'] = 0; par = {}
        for _ in nodes:
            ch = False
            for k, (u, v, c, w) in enumerate(arcs):
                if c > 0 and d[u] is not None and (d[v] is None or d[u]+w < d[v]): d[v] = d[u]+w; par[v] = k; ch = True
            if not ch: break
        if d['t'] is None: return out
        v = 't'
        while v != 's': k = par[v]; arcs[k][2] -= 1; arcs[k ^ 1][2] += 1; v = arcs[k][0]
        out.append(out[-1]+d['t'])

def star(rng, r, s, T, L):
    f = lambda: tuple(sorted(rng.sample(range(1, T+1), rng.randint(1, min(L, T)))))
    return tuple(f() for _ in range(r)), tuple(f() for _ in range(s))

# ---------- extension: weights, travel times, capacities, by enumeration ----------
def brute_ext(I, O, cap, wi, wo, tau):
    M = [(i, j, a, b) for i, A in enumerate(I) for a in A for j, B in enumerate(O) for b in B if b >= a+tau(i, a)]
    best = {0: 0}
    def rec(k, ui, uo, use, n, w):
        if n not in best or w > best[n]: best[n] = w
        for x in range(k, len(M)):
            i, j, a, b = M[x]
            if i in ui or j in uo: continue
            u = dict(use); good = True
            for t in range(a+tau(i, a), b+1):
                u[t] = u.get(t, 0)+1
                if u[t] > cap(t): good = False; break
            if good: rec(x+1, ui | {i}, uo | {j}, u, n+1, w+wi[i, a]+wo[j, b])
    rec(0, frozenset(), frozenset(), {}, 0, 0)
    return [best[n] for n in range(len(best))]

# ---------- the reduction for closed intervals ----------
def reduction(cl):
    """cl: list of 3-tuples of nonzero integers.  Block of literal l of clause k has times 4z+1,4z+2,4z+3."""
    occ = {}; blocks = [(k, l) for k in range(len(cl)) for l in range(3)]
    for z, (k, l) in enumerate(blocks): occ.setdefault(abs(cl[k][l]), []).append((4*z, cl[k][l] > 0))
    I = []; O = []
    for x, bl in sorted(occ.items()):
        m = len(bl)
        for h in range(m):               # leaf h: block h if x is true, block h+1 if x is false
            (z, pos), (y, qos) = bl[h], bl[(h+1) % m]
            I.append(tuple(sorted({z+(1 if pos else 2), y+(2 if qos else 1)})))
    for k in range(len(cl)):
        z = [4*(3*k+l) for l in range(3)]
        O += [(z[0]+3, z[1]+3), (z[1]+3, z[2]+3)] + [(w+2,) for w in z]
    return I, O

def reduction_one_sided(cl):
    """Theorem 5: every outgoing arc has one label.  The segment of an occurrence is z+1,...,z+4."""
    occ = {}; I = []; G = [[] for _ in cl]; z = 0
    for k, c in enumerate(cl):
        for x in c: occ.setdefault(abs(x), []).append((k, x > 0))
    for x, o in sorted(occ.items()):
        F = [z+6*h+2 for h in range(len(o))]; T = [F[h-1]+1 for h in range(len(o))]; z += 6*len(o)
        for h, (k, pos) in enumerate(o):
            I.append(tuple(sorted((F[h], T[h])))); G[k].append(F[h]-1 if pos else T[h]+1)
    I += [tuple(sorted(g)) for g in G]
    return I, [(a+1,) for a in sorted({a for A in I for a in A})]

def core(rng, v):
    """all 2^v sign patterns on v <= 3 variables, padded to three literals: unsatisfiable, and minimal with this property"""
    C = []
    for s in itertools.product([1, -1], repeat=v):
        c = [s[i]*(i+1) for i in range(v)]
        while len(c) < 3: c.append(rng.choice(c))
        rng.shuffle(c); C.append(tuple(c))
    rng.shuffle(C); return C

def greedy(I, O):
    last = 0; n = 0
    while True:
        c = [b for (a,) in I for (b,) in O if last < a < b]
        if not c: return n
        last = min(c); n += 1

def max_merges_dp(I, O, conv):
    """sweep over time; states (busy, used p, used q) -> number of finished merges"""
    T = sorted({t for S in I+O for t in S}); S = {(0, 0, 0): 0}
    for t in T:
        def ins(D):
            for (b, u, v), n in list(D.items()):
                if b == 0:
                    for i, A in enumerate(I):
                        if t in A and not u >> i & 1: yield (1, u | 1 << i, v), n
        def outs(D):
            for (b, u, v), n in list(D.items()):
                if b == 1:
                    for j, B in enumerate(O):
                        if t in B and not v >> j & 1: yield (0, u, v | 1 << j), n+1
        N = dict(S)
        def add(it):
            for k, n in it:
                if N.get(k, -1) < n: N[k] = n
        add(list(outs(S))); add(list(ins(N if conv == 1 else S)))
        future = [i for i, A in enumerate(I) if A[-1] > t]; mi = sum(1 << i for i in future)
        mo = sum(1 << j for j, B in enumerate(O) if B[-1] > t); S = {}
        for (b, u, v), n in N.items():
            k = (b, u & mi, v & mo)
            if S.get(k, -1) < n: S[k] = n
    return max(S.values())

def sat(cl):
    V = sorted({abs(x) for c in cl for x in c})
    return any(all(any((x > 0) == dict(zip(V, a))[abs(x)] for x in c) for c in cl) for a in itertools.product([False, True], repeat=len(V)))

if __name__ == "__main__":
    allok = True
    rng = random.Random(155); bad = [0, 0]; diff = 0; n = 400; zero = 0
    for _ in range(n):
        r, s = rng.choice([(0, 1), (1, 0), (1, 1), (1, 2), (2, 1), (2, 2), (2, 3), (3, 2)]); I, O = star(rng, r, s, 5, 3)
        M = [merges(I, O, 1), merges(I, O, 2)]; diff += M[0] != M[1]; zero += M[0] == 0
        for k in (1, 2): bad[k-1] += min_cover(I, O, k) != r+s-M[k-1]
    print(f"Covers from the definitions, {n} stars: mismatches with r+s-M: half-open {bad[0]}, closed {bad[1]}"); allok &= bad == [0, 0]
    print(f"  (stars with M=0: {zero}; stars where the two conventions give different M: {diff})")
    bad = ctl = dp = 0; n = 6000
    for _ in range(n):
        I, O = star(rng, rng.randint(1, 4), rng.randint(1, 4), rng.randint(2, 9), 3); m = merges(I, O, 1)
        bad += len(flow_values(network(I, O)))-1 != m; ctl += len(flow_values(network(I, O, control=True)))-1 != m
        dp += max_merges_dp(list(I), list(O), 1) != m or max_merges_dp(list(I), list(O), 2) != merges(I, O, 2)
    print(f"Maximum flow against enumeration, {n} stars: mismatches {bad}; sweep: mismatches {dp}"); allok &= bad == dp == 0
    print(f"Control (a = b allowed): the network fails: {ctl > 0}"); allok &= ctl > 0; print(f"  (control mismatches: {ctl})")
    bad = 0; n = 1500
    for _ in range(n):
        I, O = star(rng, rng.randint(1, 3), rng.randint(1, 3), 6, 2); c = {t: rng.randint(0, 2) for t in range(20)}
        wi = {(i, a): rng.randint(-3, 5) for i, A in enumerate(I) for a in A}; wo = {(j, b): rng.randint(-3, 5) for j, B in enumerate(O) for b in B}
        ta = {(i, a): rng.randint(0, 3) for (i, a) in wi}; tau = lambda i, a: ta[i, a]
        bad += [-x for x in flow_values(network_ext(I, O, lambda t: c[t], wi, wo, tau))] != brute_ext(I, O, lambda t: c[t], wi, wo, tau)
    print(f"Weights, travel times 0..3, capacities 0..2, {n} stars: best weight for every number of merges, mismatches {bad}"); allok &= bad == 0
    A = {1: {1, 2}, 2: {1}}; B = {1: {2}, 2: {2, 3}}; cols = [(1, 1, 1, 2), (1, 2, 2, 3), (2, 2, 1, 2)]
    good = all(a in A[i] and b in B[j] and a < b for i, j, a, b in cols)
    m = [[int(i == 1) for i, j, a, b in cols], [int(j == 2) for i, j, a, b in cols], [int(a+1 <= 2 <= b) for i, j, a, b in cols]]
    det = sum(m[0][k]*(m[1][(k+1) % 3]*m[2][(k+2) % 3]-m[1][(k+2) % 3]*m[2][(k+1) % 3]) for k in range(3))
    print(f"Remark 3: the matrix {m} has determinant {det}"); allok &= good and det == 2 and m == [[1, 1, 0], [0, 1, 1], [1, 0, 1]]
    bad = 0; n = 1000
    for _ in range(n):
        I, O = star(rng, rng.randint(1, 4), rng.randint(1, 4), rng.randint(2, 7), 3); bad += closed_by_guessing(I, O) != merges(I, O, 2)
    print(f"Closed intervals, reserving the common labels, {n} stars: mismatches {bad}"); allok &= bad == 0
    F = [[(1, 1, 1), (-1, -1, -1)], [(1, 2, 2), (1, -2, -2), (-1, 2, 2), (-1, -2, -2)]]
    F += [[tuple(rng.choice([-1, 1])*rng.randint(1, v) for _ in range(3)) for _ in range(m)] for v, m, q in [(1, 2, 20), (2, 3, 40), (2, 4, 30), (3, 4, 20), (1, 3, 25), (1, 4, 25)] for _ in range(q)]
    bad = y = lab = half = 0
    for cl in F:
        I, O = reduction(cl); N = 3*len(cl); m = max_merges_dp(I, O, 2); S = sat(cl); y += S; bad += (m == N) != S or m > N
        lab = max(lab, max(map(len, I+O))); half += (max_merges_dp(I, O, 1) >= N) != S
    print(f"Reduction, {len(F)} formulas: mismatches {bad}, at most {lab} labels per arc"); allok &= bad == 0 and lab == 2 and 0 < y < len(F)
    print(f"  (satisfiable {y}, unsatisfiable {len(F)-y}; with half-open intervals the equivalence fails for {half})"); allok &= half > 0
    G = list(F)
    for v, q in [(1, 60), (2, 60), (3, 6)]:
        for _ in range(q):
            C = core(rng, v); G += [C, C[1:]]
            if v < 3: G.append(C+[tuple(rng.choice([-1, 1])*rng.randint(1, v) for _ in range(3))])
    y = b3 = n3 = u3 = b5 = half = 0; shape = True
    for cl in G:
        S = sat(cl); y += S; I, O = reduction_one_sided(cl); shape &= max(map(len, O)) == 1 and max(map(len, I)) <= 3
        b5 += (max_merges_dp(I, O, 2) == len(I)) != S; half += (max_merges_dp(I, O, 1) == len(I)) != S
        if len(cl) <= 5: I, O = reduction(cl); n3 += 1; u3 += not S; b3 += (max_merges_dp(I, O, 2) == len(I)) != S
    print(f"One-sided reduction, {len(G)} formulas, {len(G)-y} unsatisfiable: mismatches {b5}, single outgoing labels: {shape}"); allok &= b5 == 0 and shape
    print(f"  (with half-open intervals the equivalence fails for {half})"); allok &= half == len(G)-y
    print(f"Reduction of Theorem 3, {n3} formulas, {u3} unsatisfiable: mismatches {b3}"); allok &= b3 == 0
    bad = 0; n = 3000
    for _ in range(n):
        I, O = star(rng, rng.randint(1, 5), rng.randint(1, 5), 9, 1); bad += greedy(I, O) != merges(I, O, 2)
    print(f"One label on both sides, closed, {n} stars: greedy mismatches {bad}"); allok &= bad == 0
    print("ALL OK" if allok else "FAILED")
