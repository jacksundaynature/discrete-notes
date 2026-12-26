"""Skating System Single (SkS): the rule of Definition 1 of arXiv:2511.22384v1, step by step, and the matching algorithm for one manipulator.
Candidates are 0..m-1; a ballot is a tuple of candidates, best first; weights are optional."""
def winners(m, ballots, weights=None):
    w = weights or [1]*len(ballots)
    maj = sum(w)//2 + 1
    pos = [{c: i+1 for i, c in enumerate(b)} for b in ballots]
    score = lambda c, i: sum(x for p, x in zip(pos, w) if p[c] <= i)
    spos = lambda c, i: sum(x*p[c] for p, x in zip(pos, w) if p[c] <= i)
    j = min(i for i in range(1, m+1) if any(score(c, i) >= maj for c in range(m)))
    C = list(range(m))                      # at the first stage all candidates enter, also those below the majority
    while True:
        top = max(score(c, j) for c in C); C = [c for c in C if score(c, j) == top]
        if len(C) == 1: return C
        low = min(spos(c, j) for c in C); C = [c for c in C if spos(c, j) == low]
        if len(C) == 1 or j == m: return C
        j += 1

def tables(m, ballots, weights=None):
    w = weights or [1]*len(ballots); s = [[0]*(m+1) for _ in range(m)]; b = [[0]*(m+1) for _ in range(m)]
    for bal, x in zip(ballots, w):
        for i, c in enumerate(bal): s[c][i+1] += x; b[c][i+1] += x*(i+1)
    for c in range(m):
        for j in range(1, m+1): s[c][j] += s[c][j-1]; b[c][j] += b[c][j-1]
    return s, b

def perfect(adj, right):
    mate = {}
    def aug(u, seen):
        for p in adj[u]:
            if p not in seen:
                seen.add(p)
                if p not in mate or aug(mate[p], seen): mate[p] = u; return True
        return False
    return {u: p for p, u in mate.items()} if all(aug(u, set()) for u in adj) else None

def manipulate(m, ballots, a, weights=None, w0=1, unique=True, targets=None):
    """A ballot of weight w0 that makes a the unique winner (unique=False: a winner), or None. targets: positions tried for a; [1] suffices."""
    s, b = tables(m, ballots, weights); Q = (sum(weights or [1]*len(ballots)) + w0)//2 + 1
    for r in targets or range(1, m+1):
        S = lambda c, p, j: s[c][j] + w0*(p <= j)
        t = min(j for j in range(1, m+1) if S(a, r, j) >= Q)
        key = lambda c, p: [x for j in range(t, m+1) for x in (S(c, p, j), -(b[c][j] + w0*p*(p <= j)))]
        ka = key(a, r)
        adj = {c: [p for p in range(1, m+1) if p != r and (S(c, p, t-1) < Q) and (key(c, p) < ka or (not unique and key(c, p) == ka))] for c in range(m) if c != a}
        M = perfect(adj, m)
        if M is not None:
            out = [None]*m; out[r-1] = a
            for c, p in M.items(): out[p-1] = c
            return tuple(out)
    return None
