# Exhaustive check on every subgraph H of the w x h grid with degrees in {2,3}, every
# component with a branch vertex and simple after suppression:
# the maximal-trace graph G of the target set is an odd subdivision of suppress(H),
# with the branch nodes located at the branch vertices of H (strict identification).
import sys, itertools, time
from check import *

def node_cell(R, N, s, Wset):
    """cell (X, Y) of some partition vertex whose trace on the targets equals s."""
    for (x, y), t in N.items():
        if (t & Wset) == s:
            return (x//10//6, y//20//H0)
    raise AssertionError('no vertex')

def admissible(H):
    """every component has a vertex of degree 3 and suppression gives a simple graph."""
    adj = defaultdict(list)
    for a, b in H: adj[a].append(b); adj[b].append(a)
    seen = set()
    for v in adj:
        if v in seen: continue
        comp = {v}; todo = [v]
        while todo:
            for u in adj[todo.pop()]:
                if u not in comp: comp.add(u); todo.append(u)
        seen |= comp
        if not any(len(adj[u]) == 3 for u in comp): return False
    return suppress(H) is not None

def strict(H):
    par = parity_choice(H)
    ncol, cols, top = columns(H, par)
    R, W = rects_of(ncol, cols); N = vertex_cover_sets(R); valid(R, N)
    Ws = frozenset(W)
    mx = maximal_sets(N, W)
    ends = ends_of(mx, W, N)
    deg = defaultdict(int)
    for a, b in ends: deg[a] += 1; deg[b] += 1
    assert all(d <= 3 for d in deg.values())
    adj = defaultdict(list)
    for a, b in ends: adj[a].append(b); adj[b].append(a)
    dH = defaultdict(int)
    for a, b in H: dH[a] += 1; dH[b] += 1
    branchH = {v for v in dH if dH[v] == 3}
    branchG = [v for v in adj if len(adj[v]) == 3]
    where = {}
    for g in branchG:
        X, Y = node_cell(R, N, mx[g], Ws)
        assert X % 2 == 0 and Y % 2 == 0 and (X//2, Y//2) in branchH, 'branch node misplaced'
        where[g] = (X//2, Y//2)
    assert set(where.values()) == branchH and len(where) == len(branchH), 'branch set differs'
    # every maximal path between branch nodes: odd, and the pairs must be those of suppress(H)
    pairs = []
    for v in branchG:
        for u in adj[v]:
            prev, cur, L = v, u, 1
            while len(adj[cur]) == 2:
                a, b = adj[cur]; prev, cur = cur, (b if a == prev else a); L += 1
            assert len(adj[cur]) == 3, 'path ends at a non-branch node'
            assert L % 2 == 1, 'even path'
            pairs.append((frozenset((where[v], where[cur])), L))
    assert sum(L for _, L in pairs) == 2*len(W), 'some target lies on no branch path'
    from collections import Counter
    GP = Counter(p for p, L in pairs)
    # H side: walk the paths
    aH = defaultdict(list)
    for a, b in H: aH[a].append(b); aH[b].append(a)
    HP = Counter()
    for v in branchH:
        for u in aH[v]:
            prev, cur = v, u
            while len(aH[cur]) == 2:
                a, b = aH[cur]; prev, cur = cur, (b if a == prev else a)
            HP[frozenset((v, cur))] += 1
    assert GP == HP, 'path multiset differs'
    return len(W), len(R)

if __name__ == '__main__':
    w, h = int(sys.argv[1]), int(sys.argv[2])
    E = [((x, y), (x+1, y)) for x in range(w-1) for y in range(h)] + \
        [((x, y), (x, y+1)) for x in range(w) for y in range(h-1)]
    cnt = skip = 0; t0 = time.time(); fails = 0
    for mask in range(1, 1 << len(E)):
        H = [E[i] for i in range(len(E)) if mask >> i & 1]
        d = defaultdict(int)
        for a, b in H: d[a] += 1; d[b] += 1
        if max(d.values()) > 3 or min(d.values()) < 2: skip += 1; continue
        if not admissible(H): skip += 1; continue
        try:
            cnt += 1; strict(H)
        except AssertionError as ex:
            fails += 1; print('FAIL', H, ex)
    print('grid %dx%d: checked %d subgraphs, skipped %d, failures %d, %.0f s' % (w, h, cnt, skip, fails, time.time()-t0))
