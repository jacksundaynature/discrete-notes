"""Check the link model, the layer calculation and explicit witnesses."""
from functools import lru_cache
from itertools import combinations


def graph(t, m):
    n = t*m+2
    return [{(x+1+s*t) % n for s in range(1, m)} for x in range(n)]


def check_link(t, m, adj):
    n = len(adj)
    label = {1: (1, 0), n-1: (t+1, m-1)}
    for i in range(2, t+1):
        for a in range(m):
            label[a*t+i] = (i, a)
    assert set(label) == set(range(1, n)) - adj[0]
    for x, y in combinations(label, 2):
        i, a = label[x]
        j, b = label[y]
        assert (y in adj[x]) == ((j == i+1 and a < b) or (i == j+1 and b < a))
    for b in range(1, m):
        y = 1+b*t
        reach = set().union(*(adj[v] for v in adj[0] | adj[y]))
        assert len(reach) <= 4*m-6


def check_witnesses(t, m, adj):
    count = 0
    for r in range(1, t+1):
        w = set(range(r)) | set(range(t+1, t+1+r))
        for x in range(r):
            assert adj[x] & w == {x+t+1}
            assert adj[x+t+1] & w == {x}
        count += 1
        for q in range(2, m):
            for i in range(1, r+1):
                x = q*t+i
                assert x not in w and x-t in w and x+1 not in w
                w.add(x)
                assert adj[x-t] & w <= adj[x] & w
                count += 1
        assert len(w) == r*m
    return count


def check_paths(h, m):
    # Empty layers are retained as zero digits in the mask.
    adj = [0]*(h*m)
    for u, v in combinations(range(h*m), 2):
        if v//m == u//m+1 and u%m < v%m:
            adj[u] |= 1 << v
            adj[v] |= 1 << u

    @lru_cache(None)
    def euler(w):
        # Alternating sum over independent sets, including the empty one.
        if not w:
            return 1
        bit = w & -w
        rest = w ^ bit
        return euler(rest) - euler(rest & ~adj[bit.bit_length()-1])

    def peel(w):
        if not w:
            return 0
        i = ((w & -w).bit_length()-1)//m
        layer = (1 << m)-1
        a = ((w >> (i*m)) & layer).bit_length()-1
        b = ((w >> ((i+1)*m)) & layer).bit_length()-1
        if b <= a:
            return None
        removed = (layer << (i*m))
        removed |= (layer >> (a+1)) << ((i+1)*m+a+1)
        removed |= (layer >> (b+1)) << ((i+2)*m+b+1)
        r = peel(w & ~removed)
        return None if r is None else r+1

    hits = 0
    for w in range(1 << (h*m)):
        r = peel(w)
        if r is None:
            assert euler(w) == 0
        else:
            assert euler(w) == (-1)**r
            assert bin(w).count("1") <= r*m and r < h
            hits += 1
    print("layers", h, "labels", m, "masks", 1 << (h*m), "nonzero sums", hits)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    cases = witnesses = 0
    for t in range(3, 13):
        for m in range(2, 13):
            adj = graph(t, m)
            check_link(t, m, adj)
            witnesses += check_witnesses(t, m, adj)
            cases += 1
    print("parameter pairs", cases, "witnesses", witnesses)
    for h, m in [(3, 5), (4, 4), (5, 3), (8, 2)]:
        check_paths(h, m)
