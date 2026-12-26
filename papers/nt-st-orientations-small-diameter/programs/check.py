"""Checks for paper.md (non-transitive st-orientations of graphs of small diameter).  Python 3.9+, standard library only.
Graphs: vertices 0..N-1, adjacency as bit masks.  Exit status 0 only if every assertion holds."""
import itertools, sys
if not __debug__: raise SystemExit("Assertions required: do not run with python -O or PYTHONOPTIMIZE")

def bits(m):
    while m:
        b = m & -m; yield b.bit_length() - 1; m ^= b

def edges_of(adj):
    return [(u, v) for u in range(len(adj)) for v in bits(adj[u]) if u < v]

def good(N, arcs, s=None, t=None):
    """acyclic, no transitive arc; if s, t given: s is the only source and t the only sink"""
    out = [0] * N; inn = [0] * N
    for a, b in arcs: out[a] |= 1 << b; inn[b] |= 1 << a
    order, done = [], 0
    while len(order) < N:
        src = [v for v in range(N) if not done >> v & 1 and not inn[v] & ~done]
        if not src: return False
        order.append(src[0]); done |= 1 << src[0]
    if s is not None and any((v != s and not inn[v]) or (v != t and not out[v]) for v in range(N)): return False
    reach = [0] * N
    for v in reversed(order):
        for w in bits(out[v]): reach[v] |= 1 << w | reach[w]
    return all(not (reach[x] >> b & 1) for a, b in arcs for x in bits(out[a]) if x != b)

def brute(adj, s=None, t=None):
    E = edges_of(adj); N = len(adj)
    return any(good(N, [(u, v) if not o >> i & 1 else (v, u) for i, (u, v) in enumerate(E)], s, t) for o in range(1 << len(E)))

def dfs_st(adj, s, t):
    """non-transitive st-orientation, built along a topological order (s first, t last)"""
    N = len(adj); full = (1 << N) - 1
    reach = [0] * N; outd = [0] * N; failed = set()
    def rec(placed, k):
        if k == N: return True
        key = (placed, tuple(reach), tuple(o > 0 for o in outd))   # the whole state of the search
        if key in failed: return False
        for v in range(N):
            if placed >> v & 1 or (v == t) != (k == N - 1): continue
            I = adj[v] & placed
            if not I or any(reach[u] & I for u in bits(I)): continue
            np_ = placed | 1 << v
            if v != t and not adj[v] & ~np_: continue
            if any(u != t and not outd[u] and not adj[u] & ~np_ for u in bits(placed & ~I)): continue
            anc = [u for u in bits(placed) if (reach[u] | 1 << u) & I]
            for u in bits(I): outd[u] += 1
            for u in anc: reach[u] |= 1 << v
            ok = rec(np_, k + 1)
            for u in anc: reach[u] &= ~(1 << v)
            for u in bits(I): outd[u] -= 1
            if ok: return True
        failed.add(key)
        return False
    return rec(1 << s, 1)

def diameter(adj):
    N = len(adj); D = 0
    for v in range(N):
        seen = fr = 1 << v; d = 0
        while seen != (1 << N) - 1:
            nf = 0
            for x in bits(fr): nf |= adj[x]
            nf &= ~seen
            if not nf: return float('inf')
            seen |= nf; fr = nf; d += 1
        D = max(D, d)
    return D

def construct(adj0, extended=False, leaf=False, drop=None):
    """H(G0) of Section 2; extended: H+(G0) of Section 3 (with h and x); leaf: new source s1 joined to s (Corollary 2 for d = 5).
    drop = 'p' or 'q': controls without the p-vertices (s joined to G0) or without the q-vertices."""
    n = len(adj0); adj = list(adj0) + [0] * (2 * n + 2)
    s, t = n, n + 1
    def E(a, b):
        while max(a, b) >= len(adj): adj.append(0)
        adj[a] |= 1 << b; adj[b] |= 1 << a
    for v in range(n):
        p, q = n + 2 + v, 2 * n + 2 + v
        if drop == 'p': E(s, v)
        else: E(s, p); E(p, v)
        if drop == 'q': E(v, t)
        else: E(v, q); E(q, t)
    if extended:
        h, x = 3 * n + 2, 3 * n + 3
        E(s, h); E(h, t)
        for v in range(n): E(x, n + 2 + v); E(x, 2 * n + 2 + v)
    adj = [a for a in adj]
    # remove unused slots (isolated vertices created by drop) by relabelling
    used = [v for v in range(len(adj)) if adj[v] or v < n]
    idx = {v: i for i, v in enumerate(used)}
    new = [sum(1 << idx[w] for w in bits(adj[v])) for v in used]
    s, t = idx[s], idx[t]
    if leaf:
        new.append(1 << s); new[s] |= 1 << (len(new) - 1); s = len(new) - 1
    return new, s, t

def all_graphs(n):
    P = list(itertools.combinations(range(n), 2))
    for g in range(1 << len(P)):
        adj = [0] * n
        for i, (u, v) in enumerate(P):
            if g >> i & 1: adj[u] |= 1 << v; adj[v] |= 1 << u
        yield adj

def compress(adj1):
    """G0' of Section 4: gadgets a(u,w), b(u,w) for ordered pairs, hubs yA, yB"""
    n = len(adj1); G = [(u, w) for u in range(n) for w in range(n) if u != w]; m = len(G)
    N = n + 2 * m + 2; adj = list(adj1) + [0] * (N - n); yA, yB = N - 2, N - 1
    def E(a, b): adj[a] |= 1 << b; adj[b] |= 1 << a
    for i, (u, w) in enumerate(G):
        a, b = n + i, n + m + i
        E(u, a); E(w, b); E(a, b); E(yA, a); E(yB, b)
    return adj, G, yA, yB

def main():
    # 1. the search agrees with brute force on random small instances (control for the search itself)
    import random; rnd = random.Random(1); agree = 0
    for _ in range(400):
        n = rnd.randint(3, 7); adj = [0] * n
        for u, v in itertools.combinations(range(n), 2):
            if rnd.random() < 0.45: adj[u] |= 1 << v; adj[v] |= 1 << u
        s, t = rnd.sample(range(n), 2)
        assert dfs_st(adj, s, t) == brute(adj, s, t); agree += 1
    print(f'search for non-transitive st-orientations agrees with brute force on {agree} random instances', flush=True)
    # 2. Lemma 5 and Corollary 2: H(G0) and H(G0) with a new source s1 joined to s
    for n in range(1, 5):
        cnt = yes = 0
        for adj0 in all_graphs(n):
            A = brute(adj0)
            H, s, t = construct(adj0); assert diameter(H) == 4 and dfs_st(H, s, t) == A
            H5, s5, t5 = construct(adj0, leaf=True); assert diameter(H5) == 5 and dfs_st(H5, s5, t5) == A
            cnt += 1; yes += A
        print(f'Lemma 5, Corollary 2 (d = 5): all {cnt} graphs G0 on {n} labelled vertices ({yes} cover graphs): answers agree, diameters exactly 4 and 5', flush=True)
    for drop in ('p', 'q'):
        dis = 0
        for n in range(2, 4):
            for adj0 in all_graphs(n):
                H, s, t = construct(adj0, drop=drop); dis += dfs_st(H, s, t) != brute(adj0)
        print(f'control: without the {drop}-vertices the answers differ for {dis} graphs on 2 or 3 vertices'); assert dis > 0
    # 3. Lemma 6: H+(G0)
    for n in range(1, 5):
        cnt = 0
        for adj0 in all_graphs(n):
            Hp, s, t = construct(adj0, extended=True); d0 = diameter(adj0)
            assert diameter(Hp) == max(3, min(d0, 4)) and dfs_st(Hp, s, t) == brute(adj0); cnt += 1
        print(f'Lemma 6: all {cnt} graphs on {n} labelled vertices: answers agree, diameter of H+ = max(3, min(diam G0, 4))', flush=True)
    # 4. Lemma 7: the orientation of G0' built from each non-transitive acyclic orientation of G1
    for n in range(2, 6):
        tested = 0
        for adj1 in all_graphs(n):
            adj, G, yA, yB = compress(adj1); N = len(adj); m = len(G); assert diameter(adj) == 3
            E1 = edges_of(adj1)
            for o in range(1 << len(E1)):
                A1 = [(u, v) if not o >> i & 1 else (v, u) for i, (u, v) in enumerate(E1)]
                if not good(n, A1): continue
                out = [0] * n
                for a, b in A1: out[a] |= 1 << b
                reach = [0] * n
                for _ in range(n):
                    for v in range(n):
                        for w in bits(out[v]): reach[v] |= 1 << w | reach[w]
                arcs = list(A1); wrong = list(A1)
                for i, (u, w) in enumerate(G):
                    a, b = n + i, n + m + i
                    arcs += [(u, a), (w, b), (yA, a), (yB, b)]; wrong += [(u, a), (w, b), (yA, a), (yB, b), (a, b)]
                    if not reach[w] >> u & 1: arcs.append((a, b))
                    else: assert not reach[u] >> w & 1; arcs.append((b, a))
                assert good(N, arcs); tested += 1
                if n == 3: assert not good(N, wrong) or not any(reach[v] for v in range(n))
        print(f'Lemma 7: graphs G1 on {n} vertices: {tested} non-transitive acyclic orientations extended, all acyclic and non-transitive; diameter of G0\' is 3', flush=True)
    print('control: with every middle edge oriented a -> b the extension fails whenever G1 has a directed path (checked for 3 vertices)')
    # 5. the composition of Theorem 3: the orientations of the proofs of Lemmas 7 and 6, applied one after the other
    for n in range(2, 5):
        tested = 0
        for adj1 in all_graphs(n):
            adj0, G, yA, yB = compress(adj1); n0 = len(adj0); m = len(G)
            Hp, s, t = construct(adj0, extended=True); assert diameter(Hp) == 3 and (s, t) == (n0, n0 + 1)
            E1 = edges_of(adj1)
            for o in range(1 << len(E1)):
                A1 = [(u, v) if not o >> i & 1 else (v, u) for i, (u, v) in enumerate(E1)]
                if not good(n, A1): continue
                out = [0] * n
                for a, b in A1: out[a] |= 1 << b
                reach = [0] * n
                for _ in range(n):
                    for v in range(n):
                        for w in bits(out[v]): reach[v] |= 1 << w | reach[w]
                arcs = list(A1)
                for i, (u, w) in enumerate(G):
                    a, b = n + i, n + m + i
                    arcs += [(u, a), (w, b), (yA, a), (yB, b), (a, b) if not reach[w] >> u & 1 else (b, a)]
                h, x = 3 * n0 + 2, 3 * n0 + 3
                arcs += [(s, h), (h, t)]
                for v in range(n0):
                    p_, q_ = n0 + 2 + v, 2 * n0 + 2 + v
                    arcs += [(s, p_), (p_, v), (v, q_), (q_, t), (p_, x), (x, q_)]
                assert sorted(tuple(sorted(e)) for e in arcs) == sorted(edges_of(Hp))   # every edge oriented once
                assert good(len(Hp), arcs, s, t); tested += 1
        print(f'Theorem 3, composed: graphs G1 on {n} vertices: {tested} orientations carried through C and H+ (diameter 3), all non-transitive st-orientations', flush=True)
    print('ALL ASSERTIONS HOLD')

if __name__ == '__main__': main()
