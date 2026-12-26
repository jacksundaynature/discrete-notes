"""Checks of the two constructions for uniform safety of two-stage pipelines.

A stage is a dict (state, letter) -> (state, letter).  Source schedule: f over the whole
word, then g over the whole output, the state being threaded through.  Fused schedule:
f then g on each letter.  shortest() gives the exact length of a shortest uniform
counterexample (or None if the pipeline is uniformly safe) by breadth-first search.

usage: python3 verify.py            (all tests; exit status 1 on a failure)
"""
import itertools, math, random, sys

BITS = (0, 1)


def traverse(st, s, w):
    out = []
    for a in w:
        s, b = st[s, a]
        out.append(b)
    return s, tuple(out)


def differ(f, g, s, w):
    t, v = traverse(f, s, w)
    source = traverse(g, t, v)
    h, out = s, []
    for a in w:
        h, b = f[h, a]
        h, c = g[h, b]
        out.append(c)
    return source != (h, tuple(out))


def shortest(f, g, states):
    # node: (guessed boundary, state of f, state of g, fused state, outputs differed)
    layer = [(b, s, b, s, False) for s in states for b in states]
    seen, n = set(layer), 0
    while layer:
        if any(u == b and (d or v != h) for b, u, v, h, d in layer):
            return n
        nxt = []
        for b, u, v, h, d in layer:
            for a in BITS:
                u2, y = f[u, a]
                v2, c = g[v, y]
                k, z = f[h, a]
                h2, e = g[k, z]
                node = (b, u2, v2, h2, d or c != e)
                if node not in seen:
                    seen.add(node)
                    nxt.append(node)
        layer, n = nxt, n + 1
    return None


def brute(f, g, states, limit):
    for n in range(limit + 1):
        for w in itertools.product(BITS, repeat=n):
            if any(differ(f, g, s, w) for s in states):
                return n
    return None


def marker(delta, Q, s, t, variant=""):
    """delta: dict (state, bit) -> state on Q = range(Q)."""
    b, i = Q, Q + 1
    if variant == "no-fresh-b":
        b, i = s, Q
    states = sorted(set(range(Q)) | {b, i})
    f, g = {}, {}
    for a in BITS:
        for u in range(Q):
            f[u, a] = (delta[u, a], 0)
        if variant != "no-fresh-b":
            f[b, a] = (s, 0)
        f[i, a] = (b, 1)
    for u in states:
        for c in BITS:
            g[u, c] = (b, c if (u == t or variant == "no-test") else 0)
    return f, g, states


def dist(delta, s, t):
    layer, seen, n = [s], {s}, 0
    while layer:
        if t in layer:
            return n
        nxt = []
        for u in layer:
            for a in BITS:
                v = delta[u, a]
                if v not in seen:
                    seen.add(v)
                    nxt.append(v)
        layer, n = nxt, n + 1
    return None


def test_dfas():
    bad = total = 0
    fails = {"no-fresh-b": 0, "no-test": 0}
    for Q in (1, 2, 3):
        for table in itertools.product(range(Q), repeat=2 * Q):
            delta = {(u, a): table[2 * u + a] for u in range(Q) for a in BITS}
            for s in range(Q):
                for t in range(Q):
                    d = dist(delta, s, t)
                    want = None if d is None else d + 2
                    total += 1
                    bad += shortest(*marker(delta, Q, s, t)) != want
                    for v in fails:
                        fails[v] += shortest(*marker(delta, Q, s, t, v)) != want
    print(f"marker construction, all binary DFAs on 1-3 states: {total} instances, {bad} failures")
    for v, n in fails.items():
        print(f"  control {v}: {n} instances disagree (must be > 0)")
    return bad == 0 and all(fails.values())


def graph_dfa(n, E):
    idx = lambda u, j: u * n + j
    delta = {}
    for u in range(n):
        for j in range(n):
            delta[idx(u, j), 0] = idx(u, (j + 1) % n)
            delta[idx(u, j), 1] = idx(j, 0) if (u, j) in E else idx(u, j)
    return delta, idx


def reachable(E, s, t):
    seen, todo = {s}, [s]
    while todo:
        u = todo.pop()
        for a, b in E:
            if a == u and b not in seen:
                seen.add(b)
                todo.append(b)
    return t in seen


def test_graphs():
    def one(n, E, s, t):
        delta, idx = graph_dfa(n, E)
        got = shortest(*marker(delta, n * n, idx(s, 0), idx(t, 0)))
        d = dist(delta, idx(s, 0), idx(t, 0))
        return (got is not None) == reachable(E, s, t) and got == (None if d is None else d + 2)

    bad = total = 0
    for n in (1, 2, 3):
        pairs = list(itertools.product(range(n), repeat=2))
        for mask in range(1 << len(pairs)):
            E = {p for k, p in enumerate(pairs) if mask >> k & 1}
            for s in range(n):
                for t in range(n):
                    total += 1
                    bad += not one(n, E, s, t)
    rng = random.Random(1)
    for _ in range(100):
        n = rng.randint(4, 6)
        E = {(u, v) for u in range(n) for v in range(n) if rng.random() < 0.2}
        total += 1
        bad += not one(n, E, rng.randrange(n), rng.randrange(n))
    print(f"graph reduction (all digraphs on 1-3 vertices, 100 random on 4-6): {total} instances, {bad} failures")
    return bad == 0


def cycles(p, q, junk=0, variant=""):
    i, t, d = 0, 1, 2
    P = lambda j: 3 + j
    Q = lambda j: 3 + p + j % q
    states = list(range(3 + p + q + junk))
    f = {(x, a): (d, 0) for x in states for a in BITS}
    g = dict(f)
    for a in BITS:
        f[i, a] = (P(0), 1)
    for j in range(p - 1):
        f[P(j), 0] = (P(j + 1), 0)
    f[P(p - 1), 0] = (P(0), 0)
    f[P(p - 1), 1] = (t, 1)
    if variant != "no-second-cycle":
        g[t, 1] = (Q(0), 0)
    for j in range(q):
        g[Q(j), 0] = (Q(j + 1), 0)
        g[Q(j), 1] = (d, int(j == q - 1))
    return f, g, states


def test_cycles():
    bad = total = 0
    for p in range(1, 11):
        for q in range(1, 11):
            f, g, states = cycles(p, q)
            L = 1 + math.lcm(p, q)
            w = (0,) + (0,) * (L - 2) + (1,)
            total += 1
            bad += not (shortest(f, g, states) == L and differ(f, g, 0, w))
    print(f"cycle family, 1 <= p, q <= 10: {total} pairs, {bad} without shortest length 1+lcm(p,q)")
    full = wrong = 0
    for p in range(1, 8):
        for q in range(1, 8):
            if p + q > 8:
                continue
            f, g, states = cycles(p, q, junk=1)
            for n in range(11):
                for w in itertools.product(BITS, repeat=n):
                    for s in states:
                        predicted = (s == 0 and n >= 2 and w[-1] == 1 and not any(w[1:-1])
                                     and (n - 1) % p == 0 and (n - 1) % q == 0)
                        full += 1
                        wrong += differ(f, g, s, w) != predicted
    print(f"cycle family, set of counterexamples (p+q <= 8, one extra state, words up to length 10): "
          f"{full} pairs (state, word), {wrong} failures")
    ctl = sum(shortest(*cycles(p, q, variant="no-second-cycle")) is None
              for p in range(1, 6) for q in range(1, 6))
    print(f"  control no-second-cycle: {ctl} of 25 pipelines uniformly safe (must be 25)")
    return bad == 0 and wrong == 0 and ctl == 25


def test_search_against_direct():
    rng = random.Random(2)
    bad = 0
    for _ in range(3000):
        m = rng.choice((2, 3))
        states = list(range(m))
        f, g = ({(s, a): (rng.randrange(m), rng.randrange(2)) for s in states for a in BITS} for _ in range(2))
        L = shortest(f, g, states)
        B = brute(f, g, states, 9)
        bad += not (B == L or (B is None and (L is None or L > 9)))
    print(f"search against direct enumeration up to length 9: 3000 random pipelines, {bad} failures")
    return bad == 0


if __name__ == "__main__":
    ok = [t() for t in (test_search_against_direct, test_dfas, test_graphs, test_cycles)]
    print("ALL OK" if all(ok) else "FAILURE")
    sys.exit(0 if all(ok) else 1)
