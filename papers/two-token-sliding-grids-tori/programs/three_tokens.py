"""Is the grid P_m x P_n equal to TS_3(G) for some graph G?  States are the triangles of
F = complement of G; two are adjacent iff they share two vertices and the other two vertices are
not adjacent in F.  Exhaustive backtracking over F.  Standard library only.
Not used in any proof."""
import itertools, random

def grid(m, n):
    V = [(i, j) for i in range(m) for j in range(n)]
    return [{b for b, (k, l) in enumerate(V) if abs(i - k) + abs(j - l) == 1} for i, j in V]

def connected(H):
    seen = {0}; st = [0]
    while st:
        for u in H[st.pop()]:
            if u not in seen:
                seen.add(u); st.append(u)
    return len(seen) == len(H)

def realise3(H):
    N = len(H); order = [0]
    for v in order:                                  # breadth-first order
        order += [u for u in sorted(H[v]) if u not in order]
    state = {}; used = {}; F = {}; nbr = {}
    tri = set()                                      # triangles of F forced so far

    def setpair(p, val, trail, new):
        if p in F:
            return F[p] == val
        F[p] = val; trail.append(p)
        if val:
            a, b = p
            for c in nbr.get(a, set()) & nbr.get(b, set()):
                new.append(frozenset((a, b, c)))
            nbr.setdefault(a, set()).add(b); nbr.setdefault(b, set()).add(a)
        return True

    def place(v, p, trail, new):
        if p in used:
            return False
        for e in itertools.combinations(sorted(p), 2):
            if not setpair(frozenset(e), True, trail, new):
                return False
        for u, q in state.items():
            if len(p & q) == 2:
                if not setpair(p ^ q, u not in H[v], trail, new):
                    return False
            elif u in H[v]:
                return False
        return True

    def undo(trail):
        for q in reversed(trail):
            if F[q]:
                a, b = q; nbr[a].discard(b); nbr[b].discard(a)
            del F[q]

    def go(i, labels):
        if sum(1 for t in tri if t not in used) > N - i:
            return False                             # every triangle of F must be a state
        if i == N:
            return True
        v = order[i]
        anchor = state[next(u for u in order[:i] if u in H[v])]
        for keep in itertools.combinations(sorted(anchor), 2):
            for b in range(labels + 1):              # old labels or one new label
                if b in anchor:
                    continue
                p = frozenset(keep + (b,)); trail = []; new = []
                if place(v, p, trail, new):
                    added = [t for t in new if t not in tri]; tri.update(added)
                    state[v] = p; used[p] = v
                    if go(i + 1, labels + (b == labels)):
                        return True
                    del state[v]; del used[p]; tri.difference_update(added)
                undo(trail)
        return False

    p = frozenset((0, 1, 2)); trail = []; new = []
    place(order[0], p, trail, new); tri.update(new); state[order[0]] = p; used[p] = order[0]
    return dict(state) if go(1, 3) else None

def gallai3(T):
    edges = {frozenset(e) for t in T for e in itertools.combinations(t, 2)}
    return [{j for j, q in enumerate(T) if len(p & q) == 2 and (p ^ q) not in edges} for p in T]

random.seed(1); done = 0
while done < 500:                                    # positive control
    n = random.randint(5, 8); pr = random.uniform(.35, .8)
    E = {frozenset(e) for e in itertools.combinations(range(n), 2) if random.random() < pr}
    T = [frozenset(t) for t in itertools.combinations(range(n), 3)
         if all(frozenset(e) in E for e in itertools.combinations(t, 2))]
    if not 2 <= len(T) <= 16:
        continue
    H = gallai3(T)
    if not connected(H):
        continue
    assert realise3(H) is not None; done += 1
print("control: 500 random examples of the form TS_3(G), all found", flush=True)
assert realise3(grid(2, 3)) is not None
print("control: P2xP3 is realised", flush=True)
for m, n in [(3,3),(3,4),(3,5),(3,6),(3,7),(4,4),(4,5),(4,6),(4,7),(5,5),(5,6),(6,6)]:
    assert realise3(grid(m, n)) is None
    print("P%dxP%d: no realisation" % (m, n), flush=True)
