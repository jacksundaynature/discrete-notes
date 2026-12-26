"""Broadcast graphs without a universal vertex: build the graphs of the paper and run the
broadcast schemes from every vertex.

Binomial tree T_j: labels 0 .. 2^j - 1, the parent of x is x with its lowest set bit cleared.

usage: python3 check.py [no-hub-edge | no-shortcuts | block-too-large]    (the last three are broken versions)
"""
import sys

MODE = sys.argv[1] if len(sys.argv) > 1 else ""


def low(x):
    return (x & -x).bit_length() - 1


class Graph:
    def __init__(self):
        self.adj = []

    def vertex(self):
        self.adj.append(set())
        return len(self.adj) - 1

    def edge(self, u, v):
        assert u != v
        self.adj[u].add(v)
        self.adj[v].add(u)


def build(k, planar):
    h = k - 2
    d = (3 * k) // 4 - 1 if planar else k // 2
    if MODE == "block-too-large":
        d += 1
        if d > h - 1:
            return None
    G = Graph()
    A, B, z = G.vertex(), G.vertex(), G.vertex()
    G.edge(A, B), G.edge(A, z), G.edge(B, z)

    def tree(j, root, apex):
        """T_j on new vertices below root; every vertex joined to apex; shortcuts inside each T_d block."""
        T = [root] + [G.vertex() for _ in range(2 ** j - 1)]
        for x in range(1, 2 ** j):
            G.edge(T[x], T[x & (x - 1)])
        for x in range(2 ** j):
            G.edge(T[x], apex)
            y = x & (2 ** d - 1)          # position inside its T_d block
            if planar and y and MODE != "no-shortcuts":
                g = low(y) // 3
                G.edge(T[x], T[x - y + (y & ~(7 << (3 * g)))])   # stays in the block
        return T

    spare = tree(d, z, A)
    side = {}
    for a in (A, B):
        r = G.vertex()
        G.edge(r, a), G.edge(r, z)
        arms = [tree(d, r, a), tree(d, r, a)]
        high = {}
        for j in range(d + 1, h):
            T = tree(j, G.vertex(), a)
            G.edge(T[0], r)
            high[j] = T
        side[a] = (r, arms, high)
    if MODE == "no-hub-edge":
        G.adj[A].discard(B), G.adj[B].discard(A)
    return G, k, d, h, A, B, z, spare, side


def binomial(calls, T, root, dim, t):
    """rooted scheme: the vertex with label root, informed after round t, broadcasts its T_dim."""
    for i in range(dim - 1, -1, -1):
        r = t + dim - i
        calls.append((r, T[root], T[root + 2 ** i]))
        binomial(calls, T, root + 2 ** i, i, r)


def block(calls, T, x, d, planar):
    """from round 2 on, inform the T_d block of T that contains label x, starting at x."""
    base = x >> d << d
    y = x - base
    t = 1
    if planar:
        while y:                                  # along shortcuts to the root of the block
            z = y & ~(7 << (3 * (low(y) // 3)))
            t += 1
            calls.append((t, T[base + y], T[base + z]))
            y = z
        binomial(calls, T, base, d, t)
    else:
        half = y & 2 ** (d - 1)
        while y != half:                          # up to the root of its own half
            z = y & (y - 1)
            t += 1
            calls.append((t, T[base + y], T[base + z]))
            y = z
        t += 1
        other = half ^ 2 ** (d - 1)
        calls.append((t, T[base + half], T[base + other]))
        binomial(calls, T, base + half, d - 1, t)
        binomial(calls, T, base + other, d - 1, t)


def scheme(S, v, planar):
    G, k, d, h, A, B, z, spare, side = S
    calls = []
    slot = lambda i: k - i                        # the call made in this round leaves i rounds

    def child(caller, T, i, root=None, dim=None):
        """caller informs the root of a rooted T_dim (here dim = i) in slot i."""
        root = 2 ** i if root is None else root
        calls.append((slot(i), caller, T[root]))
        binomial(calls, T, root, i, slot(i))

    def ordinary(a):
        r, arms, high = side[a]
        for j, T in high.items():
            child(a, T, j, root=0)
        calls.append((slot(d), a, r))
        binomial(calls, arms[1], 0, d, slot(d))
        for i in range(d):
            child(a, arms[0], i)

    def spare_tree():                             # z is informed in slot d
        binomial(calls, spare, 0, d, slot(d))

    if v in (A, B):
        calls.append((1, v, B if v == A else A))
        calls.append((2, A, z))
        binomial(calls, spare, 0, d, 2)
        ordinary(A), ordinary(B)
        return calls
    if v in spare:
        calls.append((1, v, A))
        calls.append((2, A, B))
        block(calls, spare, spare.index(v), d, planar)
        ordinary(A), ordinary(B)
        return calls
    for a in (A, B):
        r, arms, high = side[a]
        other_hub = B if a == A else A
        arm = next((n for n in (0, 1) if v in arms[n]), None)
        branch = next((j for j, T in high.items() if v in T), None)
        if arm is None and branch is None:
            continue
        calls.append((1, v, a))
        calls.append((2, a, other_hub))
        ordinary(other_hub)
        if arm is not None:
            block(calls, arms[arm], arms[arm].index(v), d, planar)
            for j, T in high.items():
                child(a, T, j, root=0)
            calls.append((slot(d), a, z))
            spare_tree()
            for i in range(d):
                child(a, arms[1 - arm], i)
        else:
            j, T = branch, high[branch]
            x = T.index(v)
            block(calls, T, x, d, planar)
            for i in range(j + 1, h):
                child(a, high[i], i, root=0)
            calls.append((slot(j), a, r))
            for i in range(d, j):                 # the pieces of T_j outside the block of v
                root = (x >> (i + 1) << (i + 1)) | ((1 - (x >> i & 1)) << i)
                child(a, T, i, root=root)
            for i in range(d + 1, j):
                child(r, high[i], i, root=0)
            calls.append((slot(d), r, z))
            spare_tree()
            for i in range(d):
                child(a, arms[0], i)
                child(r, arms[1], i)
        return calls
    raise AssertionError("vertex not found")


def valid(G, v, calls, k):
    informed = {v: 0}
    busy = set()
    for t, u, w in sorted(calls):
        if w in informed and informed[w] < t:
            continue                              # redundant call, dropped
        if not (1 <= t <= k and w in G.adj[u] and u in informed and informed[u] < t
                and w not in informed and (u, t) not in busy):
            return False
        busy.add((u, t))
        informed[w] = t
    return len(informed) == len(G.adj)


def series_parallel(G):
    """reduce by deleting vertices of degree <= 1 and suppressing vertices of degree 2 (parallel edges merge)"""
    adj = [set(s) for s in G.adj]
    alive = len(adj)
    todo = [u for u in range(len(adj)) if len(adj[u]) <= 2]
    gone = set()
    while todo and alive > 2:
        u = todo.pop()
        if u in gone or len(adj[u]) > 2:
            continue
        nb = list(adj[u])
        for w in nb:
            adj[w].discard(u)
        if len(nb) == 2:
            adj[nb[0]].add(nb[1]), adj[nb[1]].add(nb[0])
        gone.add(u)
        alive -= 1
        todo += [w for w in nb if len(adj[w]) <= 2]
    return alive == 2


def blocks(adj, keep):
    """vertex sets of the 2-connected components of the graph induced on keep"""
    index, lowl, stack, out, n = {}, {}, [], [], 0
    for s in keep:
        if s in index:
            continue
        work = [(s, None, iter([w for w in adj[s] if w in keep]))]
        index[s] = lowl[s] = n
        n += 1
        while work:
            u, p, it = work[-1]
            w = next(it, None)
            if w is None:
                work.pop()
                if p is not None:
                    lowl[p] = min(lowl[p], lowl[u])
                    if lowl[u] >= index[p]:
                        comp = {p}
                        while True:
                            a, b = stack.pop()
                            comp |= {a, b}
                            if (a, b) == (p, u):
                                break
                        out.append(comp)
            elif w not in index:
                stack.append((u, w))
                index[w] = lowl[w] = n
                n += 1
                work.append((w, u, iter([x for x in adj[w] if x in keep])))
            elif w != p and index[w] < index[u]:
                stack.append((u, w))
                lowl[u] = min(lowl[u], index[w])
    return out


def fan_over_paths(adj, comp):
    """some vertex joined to all others, the others inducing disjoint paths (such a graph is outerplanar)"""
    for c in comp:
        rest = comp - {c}
        if rest <= adj[c]:
            degs = [len(adj[u] & rest) for u in rest]
            edges = sum(degs) // 2
            comps, seen = 0, set()
            for u in rest:
                if u not in seen:
                    comps += 1
                    st = [u]
                    seen.add(u)
                    while st:
                        x = st.pop()
                        for w in adj[x] & rest:
                            if w not in seen:
                                seen.add(w)
                                st.append(w)
            if max(degs, default=0) <= 2 and edges == len(rest) - comps:
                return True
    return False


def run(k, planar):
    S = build(k, planar)
    if S is None:
        return True
    G, _, d, h, A, B, z, spare, side = S
    n = len(G.adj)
    bad = sum(not valid(G, v, scheme(S, v, planar), k) for v in range(n))
    maxdeg = max(map(len, G.adj))
    structure = ""
    if not MODE:
        if not planar:
            structure = f"series_parallel={series_parallel(G)}"
        else:
            ok = True
            for a in (A, B):
                r, arms, high = side[a]
                keep = set(arms[0]) | set(arms[1]) | {x for T in high.values() for x in T}
                ok &= all(fan_over_paths(G.adj, c) for c in blocks(G.adj, keep))
            ok &= all(fan_over_paths(G.adj, c) for c in blocks(G.adj, set(spare)))
            structure = f"blocks_without_apex_are_fans={ok}"
        ok = bad == 0 and maxdeg < n - 1 and "False" not in structure and (MODE or n == 2 ** (k - 1) + 2 ** d)
    else:
        ok = bad == 0
    print(f"{'planar' if planar else 'SP    '} k={k:2d} d={d} vertices={n} max_degree={maxdeg} "
          f"sources_failed={bad} {structure} {'OK' if ok else 'FAIL'}", flush=True)
    return ok


def small():
    """k = 2, 3, 4: C4, C6 and the 12-vertex graph; exact search over informed sets, dominated choices pruned."""
    def b(adj, v):
        layer, t, full = {frozenset([v])}, 0, len(adj)
        while not any(len(S) == full for S in layer):
            new = set()
            for S in layer:
                def ext(senders, got):
                    if not senders:
                        new.add(frozenset(got))
                        return
                    u, rest = senders[0], senders[1:]
                    free = [w for w in adj[u] if w not in got]
                    if not free:
                        ext(rest, got)
                    for w in free:
                        ext(rest, got | {w})
                ext(sorted(S), set(S))
            top = max(len(S) for S in new)
            layer, t = new, t + 1
        return t

    def graph(n, edges):
        adj = [set() for _ in range(n)]
        for u, w in edges:
            adj[u].add(w), adj[w].add(u)
        G = Graph()
        G.adj = adj
        return G

    cases = [(2, graph(4, [(i, (i + 1) % 4) for i in range(4)])), (3, graph(6, [(i, (i + 1) % 6) for i in range(6)]))]
    edges = [(0, 1)]
    for new, (u, w) in enumerate([(0, 1), (0, 2), (0, 2), (0, 2), (0, 3), (1, 2), (0, 5), (0, 5), (0, 9), (0, 6)], 2):
        assert (u, w) in edges
        edges += [(u, new), (w, new)]
    cases.append((4, graph(12, edges)))
    ok = True
    for k, G in cases:
        times = [b(G.adj, v) for v in range(len(G.adj))]
        good = max(times) == k and max(map(len, G.adj)) < len(G.adj) - 1 and series_parallel(G)
        print(f"small  k={k} vertices={len(G.adj)} broadcast_time={max(times)} {'OK' if good else 'FAIL'}")
        ok &= good
    return ok


if __name__ == "__main__":
    print("mode:", MODE or "none")
    res = [small()] if not MODE else []
    top = 8 if MODE else 13
    res += [run(k, planar) for planar in (False, True) for k in range(5, top + 1)]
    print("ALL OK" if all(res) else "FAILURE")
