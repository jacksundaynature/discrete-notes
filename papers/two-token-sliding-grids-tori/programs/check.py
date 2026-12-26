"""Is H = TS_2(G) for some graph G?  Equivalently H = Gallai graph of F (F = complement of G):
vertices of H are the edges of F, two adjacent iff they share an end and the other two ends are
not adjacent in F.  Exhaustive backtracking over F, for a connected H.  Standard library only."""
import itertools, random, sys, time

def product(X, Y):
    (n1, E1), (n2, E2) = X, Y
    V = [(i, j) for i in range(n1) for j in range(n2)]
    E1 = {frozenset(e) for e in E1}; E2 = {frozenset(e) for e in E2}
    adj = [set() for _ in V]
    for a, (i, j) in enumerate(V):
        for b, (k, l) in enumerate(V):
            if (i == k and frozenset((j, l)) in E2) or (j == l and frozenset((i, k)) in E1):
                adj[a].add(b)
    return adj
P = lambda n: (n, [(i, i + 1) for i in range(n - 1)])
C = lambda n: (n, [(i, (i + 1) % n) for i in range(n)])

def realise(H):
    N = len(H)
    order = [0]
    for v in order:                                   # breadth-first order
        order += [u for u in sorted(H[v]) if u not in order]
    assert len(order) == N
    state = {}                                        # H-vertex -> root edge
    used = {}                                         # root edge -> H-vertex
    F = {}                                            # pair -> True (edge) / False (non-edge)
    nodes = 0

    def setpair(p, val, trail):
        if p in F:
            return F[p] == val
        F[p] = val; trail.append(p)
        return True

    def place(v, p, trail):
        if p in used or not setpair(p, True, trail):
            return False
        for u, q in state.items():
            common = p & q
            if u in H[v]:
                if not common or not setpair(p ^ q, False, trail):
                    return False
            elif common and not setpair(p ^ q, True, trail):
                return False
        return True

    def go(i, labels):
        nonlocal nodes
        nodes += 1
        if sum(1 for p, val in F.items() if val and p not in used) > N - i:
            return False                              # every edge of F must be a state
        for u, p in state.items():                    # a state with all neighbours placed
            if all(w in state for w in H[u]):         # gets no further neighbour
                for q, val in list(F.items()):
                    if val and q not in used and p & q:
                        x = p ^ q
                        if F.get(x) is False:
                            return False
        if i == N:
            return True
        v = order[i]
        anchor = state[next(u for u in order[:i] if u in H[v])]
        for a in sorted(anchor):
            for b in range(labels + 1):               # old labels or one new label
                if b in anchor:
                    continue
                p = frozenset((a, b)); trail = []
                if place(v, p, trail):
                    state[v] = p; used[p] = v
                    if go(i + 1, labels + (b == labels)):
                        return True
                    del state[v]; del used[p]
                for q in trail:
                    del F[q]
        return False

    first = frozenset((0, 1))
    state[order[0]] = first; used[first] = order[0]; F[first] = True
    if not go(1, 2):
        return None
    # verify the witness from the definition
    edges = [p for p, val in F.items() if val]
    assert sorted(map(sorted, edges)) == sorted(map(sorted, state.values()))
    for u in range(N):
        for v in range(N):
            if u != v:
                p, q = state[u], state[v]
                assert (v in H[u]) == (bool(p & q) and (p ^ q) not in edges)
    return state, nodes

def gallai(E):
    E = [frozenset(e) for e in E]; S = set(E)
    return [{j for j, q in enumerate(E) if i != j and p & q and (p ^ q) not in S}
            for i, p in enumerate(E)]

def connected(H):
    seen = {0}; st = [0]
    while st:
        for u in H[st.pop()]:
            if u not in seen:
                seen.add(u); st.append(u)
    return len(seen) == len(H)

def controls():
    for name, H in [("P2xP2", product(P(2), P(2))), ("C3xP2", product(C(3), P(2))),
                    ("C3xC3", product(C(3), C(3)))]:
        r = realise(H); print("control", name, "realisable" if r else "NOT FOUND"); assert r
    random.seed(1); done = 0
    while done < 1000:                                # Gallai graphs of random F must be found
        n = random.randint(4, 8); pr = random.uniform(.25, .75)
        E = [e for e in itertools.combinations(range(n), 2) if random.random() < pr]
        if not 2 <= len(E) <= 20:
            continue
        H = gallai(E)
        if not connected(H):
            continue
        assert realise(H); done += 1
    print("control: 1000 connected Gallai graphs of random graphs, all found")

def products():
    total = 0
    def run(name, H):
        nonlocal total
        t = time.time()
        assert realise(H) is None, name
        print("  ", name, "%.1fs" % (time.time() - t), file=sys.stderr, flush=True)
        total += 1
    M, G = 8, 7                                       # G: largest side of the grids
    for m in range(3, G + 1):
        for n in range(m, G + 1):
            run("P%dxP%d" % (m, n), product(P(m), P(n)))
    print("grids P_m x P_n, 3<=m<=n<=%d: none realisable" % G)
    for m in range(5, M + 1):
        for n in range(3, M + 1):
            run("C%dxP%d" % (m, n), product(C(m), P(n)))
    print("cylinders C_m x P_n, 5<=m<=%d, 3<=n<=%d: none realisable" % (M, M))
    for m in range(5, M + 1):
        for n in range(m, M + 1):
            run("C%dxC%d" % (m, n), product(C(m), C(n)))
    print("tori C_m x C_n, 5<=m<=n<=%d: none realisable" % M)
    for n in range(3, M + 1):
        run("C3xP%d" % n, product(C(3), P(n))); run("C4xP%d" % n, product(C(4), P(n)))
    for n in range(4, M + 1):
        run("C3xC%d" % n, product(C(3), C(n))); run("C4xC%d" % n, product(C(4), C(n)))
    print("cases credited to earlier work, C3 and C4 factors up to %d: none realisable" % M)
    print("targets rejected:", total)

def local_lemmas():
    """degree formula and the two square types, on all labelled graphs F with at most 6 vertices"""
    deg = sq1 = sq2 = 0
    for n in range(2, 7):
        pairs = list(itertools.combinations(range(n), 2))
        for g in range(1, 1 << len(pairs)):
            E = [frozenset(pairs[i]) for i in range(len(pairs)) if g >> i & 1]
            H = gallai(E)
            D = [{v} | {u for e in E if v in e for u in e} for v in range(n)]
            for i, e in enumerate(E):
                a, b = sorted(e)
                assert len(H[i]) == len(D[a] ^ D[b]); deg += 1
                for j, k in itertools.combinations(H[i], 2):
                    if k in H[j]:
                        continue
                    for l in H[j] & H[k]:
                        if l == i or l in H[i]:
                            continue
                        c = e & E[j] & E[k] & E[l]
                        if c:
                            sq1 += 1
                        else:                          # ab, ax, xy, by
                            assert E[l] == (E[j] | E[k]) - e and len(E[l]) == 2
                            sq2 += 1
    print("degree formula checked %d times; induced squares: common end %d, commuting %d" % (deg, sq1, sq2))

controls(); local_lemmas(); products()
