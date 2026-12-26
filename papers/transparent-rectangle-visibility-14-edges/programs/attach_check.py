"""Constructive check of the reduction (core + one marked leaf per vertex with outside neighbours).
For random connected graphs with at most 14 edges we
  1. compute the 2-core, mark the core vertices that have outside neighbours, form H_S (one leaf per marked vertex),
  2. find a split of the edges of H_S into two interval graphs and interval representations (order criterion),
  3. replace each leaf by the real children and hang the trees, exactly as in the proof of the reduction,
  4. recompute the visibility graph of the resulting rectangles with exact rational coordinates and compare it with G
     (adjacent iff the open x-intervals or the open y-intervals overlap; no two rectangles may overlap in both).
Only this final comparison is trusted; the interval orders are just a way of producing coordinates."""
import random, sys
from fractions import Fraction as Fr
from itertools import combinations

def order_for(vs, adj):
    """order of vs (list) with: i<j<k, v_i v_k adjacent => v_i v_j adjacent; per component, concatenated."""
    rest = set(vs); out = []
    while rest:
        s = min(rest); comp = {s}; st = [s]
        while st:
            v = st.pop()
            for u in adj[v]:
                if u not in comp: comp.add(u); st.append(u)
        seq = []
        def go(left, used):
            if not left: return True
            can = set(left)
            for u in used:
                nb = adj[u] & left
                if nb: can &= nb
            for x in sorted(can):
                seq.append(x)
                if go(left - {x}, used + [x]): return True
                seq.pop()
            return False
        if not go(frozenset(comp), []): return None
        out += seq; rest -= comp
    return out

def intervals(vs, adj):
    o = order_for(vs, adj)
    if o is None: return None
    pos = {v: i for i, v in enumerate(o)}; I = {}
    for v in o:
        r = max([pos[v]] + [pos[u] for u in adj[v] if pos[u] > pos[v]])
        I[v] = (Fr(3 * pos[v]), Fr(3 * r + 1))
    return I

def two_core(n, E):
    deg = {v: 0 for v in range(n)}; nb = {v: set() for v in range(n)}
    for u, v in E: nb[u].add(v); nb[v].add(u)
    alive = set(range(n)); ch = True
    while ch:
        ch = False
        for v in list(alive):
            if len(nb[v] & alive) <= 1: alive.discard(v); ch = True
    return alive, nb

def split(parts, k):  # k disjoint open subintervals of (l,r)
    l, r = parts; w = (r - l) / (2 * k + 1)
    return [(l + (2 * i + 1) * w, l + (2 * i + 2) * w) for i in range(k)]

def build(n, E, rng):
    core, nb = two_core(n, E)
    X, Y = {}, {}
    far = [Fr(10 ** 6), Fr(10 ** 6)]          # next free position beyond the drawing, per axis
    def fresh(axis):
        l = far[axis]; far[axis] += 3; return (l, l + 1)
    def hang(v, free, tree_parent):          # place the children of v (tree edges), free = axis in which v overlaps no one
        kids = [u for u in nb[v] if u != tree_parent and u not in core]
        if not kids: return
        subs = split((X, Y)[free][v], len(kids))
        for u, sub in zip(kids, subs):
            if free == 0: X[u] = sub; Y[u] = fresh(1)
            else: Y[u] = sub; X[u] = fresh(0)
            hang(u, 1 - free, v)
    if not core:                                   # a tree: root alone, both axes free
        r = 0; X[r] = (Fr(0), Fr(1)); Y[r] = (Fr(0), Fr(1)); hang(r, 0, None)
        return X, Y
    S = [v for v in core if any(u not in core for u in nb[v])]
    HV = sorted(core) + [n + i for i in range(len(S))]; leaf = {v: n + i for i, v in enumerate(S)}
    HE = [(u, v) for u, v in E if u in core and v in core] + [(v, leaf[v]) for v in S]
    m = len(HE)
    for tries in range(200000):
        x = [rng.random() < 0.5 for _ in range(m)] if tries < 400 else [bool((tries >> i) & 1) for i in range(m)]
        A = {v: set() for v in HV}; B = {v: set() for v in HV}
        for (u, v), c in zip(HE, x):
            T = A if c else B; T[u].add(v); T[v].add(u)
        IA = intervals(HV, A)
        if IA is None: continue
        IB = intervals(HV, B)
        if IB is None: continue
        break
    else:
        raise RuntimeError("no split found")
    # axis of the edge (p, leaf): x if in class A
    for v in HV: X[v] = IA[v]; Y[v] = IB[v]
    axis = {}
    for (u, w), c in zip(HE, x):
        if w >= n: axis[u] = 0 if c else 1
    for p in S:
        l = leaf[p]; a = axis[p]; P, L = (X, Y)[a], (X, Y)[a]
        ov = (max(P[p][0], L[l][0]), min(P[p][1], L[l][1]))
        kids = [u for u in nb[p] if u not in core]
        sa = split(ov, len(kids)); sb = split((Y, X)[a][l], len(kids))
        del X[l]; del Y[l]
        for u, s1, s2 in zip(kids, sa, sb):
            if a == 0: X[u] = s1; Y[u] = s2
            else: Y[u] = s1; X[u] = s2
            hang(u, 1 - a, p)
    return X, Y

def overlap(I, J): return max(I[0], J[0]) < min(I[1], J[1])

def visibility(n, X, Y):
    E = set()
    for u, v in combinations(range(n), 2):
        ox, oy = overlap(X[u], X[v]), overlap(Y[u], Y[v])
        assert not (ox and oy), "rectangles overlap"
        if ox or oy: E.add((u, v))
    return E

def random_graph(rng):
    n = rng.randint(3, 15); E = set()
    for v in range(1, n): E.add((rng.randrange(v), v))
    extra = rng.randint(0, 14 - (n - 1)) if n - 1 <= 14 else 0
    nonedges = [p for p in combinations(range(n), 2) if p not in E]; rng.shuffle(nonedges)
    for p in nonedges[:extra]: E.add(p)
    return n, sorted(E)

if __name__ == "__main__":
    rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1); N = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    cnt = {"tree": 0, "cyclic": 0}; marked = 0
    for it in range(N):
        n, E = random_graph(rng)
        X, Y = build(n, E, rng)
        assert set(X) == set(range(n)) == set(Y)
        V = visibility(n, X, Y)
        assert V == set(E), ("mismatch", n, E)
        core, _ = two_core(n, E); cnt["cyclic" if core else "tree"] += 1
        marked += sum(1 for v in core if any(u not in core for u in _[v]))
    print("graphs checked", N, cnt, "marked core vertices", marked, "all visibility graphs equal G")
    # control: break the construction (drop one child's far interval onto its parent's) and make sure the comparison notices
    n, E = random_graph(random.Random(7)); X, Y = build(n, E, random.Random(7))
    v = max(range(n)); X2 = dict(X); X2[v] = X[0]
    try:
        bad = visibility(n, X2, Y) != set(E)
    except AssertionError:
        bad = True
    print("control (one rectangle moved) detected:", bad)
    if not bad: sys.exit(1)
