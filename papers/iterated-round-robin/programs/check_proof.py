"""Tests of the main steps of the proof of AMR-2026-144 (standard library only); Section 7 of the paper says what is tested.
usage: python3 check_proof.py m [samples]   (samples=0: all orders a, b and all picking sequences)"""
import sys, itertools, random

def play(a, b, letters, removed=()):
    """bundle of player 0 when the items outside `removed` are picked in turn order `letters`"""
    gone = set(removed); got = set()
    for k in letters:
        x = next(y for y in (a, b)[k] if y not in gone)
        gone.add(x)
        if k == 0: got.add(x)
    return frozenset(got)

def other(k): return 1 - k
def share(k, a, b, letters, removed=()):
    S = play(a, b, letters, removed)
    return S if k == 0 else frozenset(a) - frozenset(removed) - S

def family(a, b, N):
    """sets A_i u B_k of size N, ordered by decreasing part taken from b (= increasing part from a)"""
    m = len(a); F = {frozenset(a[:i]) | frozenset(b[:k]) for i in range(m + 1) for k in range(m + 1)}
    F = [Y for Y in F if len(Y) == N]
    pre = lambda Y, c: next((i for i in range(m) if c[i] not in Y), m)
    F.sort(key=lambda Y: pre(Y, a))
    assert all(pre(Y, b) > pre(Z, b) and pre(Y, a) < pre(Z, a) for Y, Z in zip(F, F[1:]))
    return F

def word(P, bids, s, N, v):
    """labels Psi(Y) = v(Y) + v(what P gets from the rest under letters s_{N+1..}), P's own part last in the order"""
    a, b = bids; F = family(a, b, N)
    if P == 1: F = F[::-1]
    return [(Y, sum(v[x] for x in Y | share(P, a, b, s[N:], Y))) for Y in F]

def swap(z, j): z = list(z); z[j], z[j+1] = z[j+1], z[j]; return tuple(z)

def key(bids, s, v):
    """the order of Section 5: the words W_{m-1}, ..., W_0, each read from the end (Python compares lists lexicographically)"""
    return [[c for _, c in word(other(s[N]), bids, s, N, v[other(s[N])])][::-1] for N in range(len(s) - 1, -1, -1)]

def check(bids, s, v):
    m = len(s); n_changes = 0
    for P in (0, 1):
        for j in range(m - 1):
            own, opp = bids[P], bids[other(P)]
            new = list(bids); new[P] = swap(own, j); new = tuple(new)
            g, h = own[j], own[j+1]
            x, z = (g, h) if opp.index(g) < opp.index(h) else (h, g)
            X = frozenset(own[:j]) | frozenset(opp[:opp.index(x)]); n = len(X)
            S0, S1 = share(P, *bids, s), share(P, *new, s)
            # Lemma 3(a): families of size N >= n+2 and all their labels do not change, for both players
            for N in range(n + 2, m):
                for Q in (0, 1):
                    assert word(Q, bids, s, N, v[Q]) == word(Q, new, s, N, v[Q])
            if S0 == S1: continue
            n_changes += 1
            assert len(S0 - S1) == len(S1 - S0) == 1                     # exactly one item exchanged
            assert n + 2 <= m and s[n + 1] == other(P)                  # Lemma 2: letter number n+2
            W0, W1 = word(P, bids, s, n + 1, v[P]), word(P, new, s, n + 1, v[P])
            gain = sum(v[P][y] for y in S1) - sum(v[P][y] for y in S0)
            small, big, sign = (W0, W1, 1) if len(W0) < len(W1) else (W1, W0, -1)
            assert len(big) == len(small) + 1
            i = next(i for i, (Y, _) in enumerate(big) if Y == X | {z})
            assert i >= 1 and big[:i] + big[i+1:] == small and big[i-1][0] == X | {x}
            assert gain == sign * (big[i][1] - big[i-1][1])              # gain = +-(label - label of predecessor)
            y = next(iter((S1 - S0) if sign == 1 else (S0 - S1)))
            assert (S0 ^ S1) == {x, y}
            if gain > 0: assert key(bids, s, v) < key(new, s, v)         # Theorem 1, last sentence
    return n_changes

if __name__ == '__main__':
    m, T = int(sys.argv[1]), int(sys.argv[2]) if len(sys.argv) > 2 else 0
    R = random.Random(144); c = t = 0
    val = lambda: [R.randint(-50, 50) for _ in range(m)]                 # arbitrary additive values, ties allowed
    if T == 0:
        P = list(itertools.permutations(range(m)))
        it = ((a, b, s) for a in P for b in P for s in itertools.product((0, 1), repeat=m))
    else:
        it = ((tuple(R.sample(range(m), m)), tuple(R.sample(range(m), m)), tuple(R.randint(0, 1) for _ in range(m))) for _ in range(T))
    for a, b, s in it:
        c += check((a, b), s, (val(), val())); t += 1
    print(f"m={m}: {t} (bids, sequence) states, {c} bundle-changing swaps, no violation")
