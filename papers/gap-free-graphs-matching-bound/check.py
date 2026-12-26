"""SAT checks of the two graph lemmas (needs pycosat). F is the complement of G.
F has no induced 4-cycle  <=> G is gap-free.
v is exceptional in G     <=> F[N_F(v)] is not chordal <=> some nonempty S in N_F(v) has no simplicial vertex.
For Lemma 2 the condition mu(G) <= k is encoded by a Tutte-Berge partition U, T, D of the vertices."""
import itertools, sys, time, pycosat

def solve(n, sc4=True, exceptional=True, barrier=None):
    classes = barrier if barrier else (range(n),)
    cnt = [0]; cl = []
    def new():
        cnt[0] += 1; return cnt[0]
    E = {p: new() for p in itertools.combinations(range(n), 2)}
    e = lambda a, b: E[(a, b) if a < b else (b, a)]
    if sc4:
        for q in itertools.combinations(range(n), 4):
            a, b, c, d = q
            for w, x, y, z in ((a, b, c, d), (a, b, d, c), (a, c, b, d)):
                cl.append([-e(w, x), -e(x, y), -e(y, z), -e(z, w), e(w, y), e(x, z)])
    if exceptional:
        for v in range(n):
            S = {u: new() for u in range(n) if u != v}
            cl.append(list(S.values()))
            for u in S:
                cl.append([-S[u], e(v, u)])
                opts = []
                for a, b in itertools.combinations([w for w in S if w != u], 2):
                    p = new(); opts.append(p)
                    cl += [[-p, S[a]], [-p, S[b]], [-p, e(u, a)], [-p, e(u, b)], [-p, -e(a, b)]]
                cl.append([-S[u]] + opts)
    if barrier:
        U, T, D = barrier
        # G has no edge inside T and none between T and D, so these are edges of F
        for a, b in itertools.combinations(T, 2): cl.append([e(a, b)])
        for a in T:
            for b in D: cl.append([e(a, b)])
    # symmetry breaking: vertices of one class are interchangeable, so their rows may be taken in lex order
    for cls in classes:
        cls = list(cls)
        for u, v in zip(cls, cls[1:]):
            eq = new(); cl.append([eq])
            for w in range(n):
                if w in (u, v): continue
                a, b, nxt = e(u, w), e(v, w), new()
                cl += [[-eq, -a, b], [-eq, a, b, nxt], [-eq, -a, -b, nxt]]
                eq = nxt
    r = pycosat.solve(cl)
    if r == "UNSAT": return None
    val = set(x for x in r if x > 0)
    return {p for p, x in E.items() if x in val}

def barriers(n, k):
    """All sizes (s, c, t) with o(G-U) - |U| >= n - 2k for the partition, hence mu(G) <= k."""
    for s in range(n + 1):
        for c in range(n - s + 1):
            t = n - s - c
            if t + c % 2 - s >= n - 2 * k: yield s, c, t

def mu(n, edges):
    from functools import lru_cache
    @lru_cache(None)
    def f(S):
        if not S: return 0
        v = min(S); R = S - {v}
        return max([f(R)] + [1 + f(R - {u}) for u in R if (v, u) in edges])
    return f(frozenset(range(n)))

if __name__ == "__main__":
    t0 = time.time()
    print("Lemma 1 (F without induced C4, every link non-chordal)")
    for n in range(6, int(sys.argv[1]) + 1):
        F = solve(n)
        line = f"  n={n}: {'exists' if F is not None else 'none'}"
        if F is not None:
            G = set(itertools.combinations(range(n), 2)) - F
            line += f"; mu(G)={mu(n, G)}, degrees in F {sorted(sum(v in p for p in F) for v in range(n))}"
        print(line, f"[{time.time()-t0:.0f}s]", flush=True)
    print("control: without the induced-C4 condition, n=7:", "exists" if solve(7, sc4=False) is not None else "none")
    print("Lemma 2 (additionally mu(G) <= 5)")
    for n in range(12, int(sys.argv[2]) + 1):
        res = [(b, solve(n, barrier=(range(b[0]), range(b[0] + b[1], n), range(b[0], b[0] + b[1])))) for b in barriers(n, 5)]
        print(f"  n={n}: {len(res)} barrier types, {sum(F is not None for _, F in res)} satisfiable [{time.time()-t0:.0f}s]", flush=True)
    for n in (12,):
        hit = [b for b in barriers(n, 6) if solve(n, barrier=(range(b[0]), range(b[0] + b[1], n), range(b[0], b[0] + b[1]))) is not None]
        print("control: mu(G) <= 6 instead, n=12: satisfiable types (s,c,t)", hit)
