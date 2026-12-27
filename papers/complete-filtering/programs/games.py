"""Integer masses on full prefix trees, using ranks from worst to best."""
from fractions import Fraction as F
from itertools import permutations
from math import comb, factorial


def classical(n):
    scores = [F(1, n)]
    tail = F(0)
    for j in range(n - 1, 0, -1):
        tail += F(1, j)
        scores.append(j * tail / n)
    scores[1:] = reversed(scores[1:])
    return max(scores), scores.index(max(scores))


def first_loss(n):
    r = classical(n)[1]
    m = 1 if n >= 3 and classical(n+1)[1] == r else 2
    d = n+m
    assert classical(d)[1] == r+m-1
    t = r+m
    advantage = (1-sum((F(1,j) for j in range(t,d)), F(0))) / d
    return m, advantage * (F(m,t-1) if r else 1)



def prefix_data(N, i):
    # Each leaf contributes to just one possible winning decision.
    # Store counts by length of the initial run of early values in sorted order.
    counts = [{} for _ in range(N + 1)]
    for p in permutations(range(1, N + 1)):
        h = min(p[i:]) - 1
        k = p.index(N) + 1
        history = tuple(sum(y <= x for y in p[:t+1]) for t, x in enumerate(p[:k]))
        row = counts[k].setdefault(history, [0] * (i + 1))
        row[h] += 1
    return counts


def solve(counts, weights):
    # Lexicographic order breaks ties by the second component.
    below = {}
    for level in counts[:0:-1]:
        parent = {}
        for history in below.keys() | level.keys():
            row = level.get(history, ())
            stop = tuple(sum(c*w for c, w in zip(row, col)) for col in weights)
            value = max(stop, below.get(history, (0,)*len(weights)))
            key = history[:-1]
            prev = parent.get(key, (0,)*len(weights))
            parent[key] = tuple(x+y for x,y in zip(prev,value))
        below = parent
    return below[()]


def tree(N, i, a, b, counts=None):
    if counts is None:
        counts = prefix_data(N, i)
    weights = []
    partial = 0
    for h in range(i + 1):
        partial += comb(N, h) * a**h * (b-a)**(i-h)
        weights.append(partial)
    mass, _ = solve(counts, (weights, []))
    return F(mass, factorial(N) * b**i)


def run():
    for d in range(1,101):
        p, r = classical(d)
        q, t = classical(d+1)
        assert q <= p and (q == p) == (d == 2)
        assert t in (r,r+1)
        first, gap = first_loss(d)
        assert gap > 0
        if d >= 2:
            lower = 1/sum(F(1,factorial(k)) for k in range(10)) + F(1,4*d)
            assert p > lower
    print("Classical cutoffs, first loss and value comparisons through n=100")
    games = 0
    pairs = 0
    for N in range(2, 9):
        for i in range(1, N):
            n = N-i
            p, r = classical(n)
            counts = prefix_data(N, i)
            first, gap = first_loss(n)
            for a in range(5):
                value = tree(N, i, a, 4, counts)
                bound = sum(comb(i, m)*(4-a)**m*a**(i-m)*classical(n+m)[0]
                            for m in range(i+1)) / 4**i
                assert value <= bound <= p
                assert (value == p) == (a == 4 or (N, i) == (3, 1))
                if 0 < a < 4:
                    assert (value == bound) == (i < first)
                if a == 0:
                    assert value == classical(N)[0]
                games += 1
            # Optimize at each count subject to optimality at all lower counts.
            cols = [[0]*(i-m)+[1]*(m+1) for m in range(min(i,first)+1)]
            for m, mass in enumerate(solve(counts, cols)):
                best = F(mass, factorial(i)*factorial(n+m)//factorial(m))
                q = classical(n+m)[0]
                assert best == q-(gap if m == first else 0), (N, i, m, best, q)
            pairs += 1
            if (N,i) == (3,1):
                assert tree(N,i,1,2,counts) == F(1,2)
                print("Control rejected universal strictness at N=3, I=1, x=1/2")
            if (N,i) == (4,1):
                assert best < q
                print("Control rejected equal first derivatives at N=4, I=1:", best, "<", q)
    print("Full trees: 2 <= N <= 8, every I, x = 0, 1/4, 1/2, 3/4, 1:", games)
    print("Lexicographic endpoint checks:", pairs)
    print("PASS")


def tests():
    assert classical(1) == (1, 0)
    assert classical(2) == (F(1, 2), 0)
    assert first_loss(1) == (2, F(1,6))
    assert first_loss(2) == (2, F(1,24))
    assert classical(13) == (F(28271, 72072), 5)
    assert tree(3, 1, 1, 2) == F(1, 2)
    assert tree(3, 2, 1, 2) < 1
    assert tree(4, 1, 0, 1) == F(11, 24)


if __name__ == "__main__":
    tests()
    run()
