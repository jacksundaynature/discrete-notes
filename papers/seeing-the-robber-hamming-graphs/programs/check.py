#!/usr/bin/env python3
"""Checks for the report on limited-visibility cops and robbers on H(d,n). Standard library only.
   Symbols and coordinates are numbered from 0."""
import random
from itertools import product, combinations, combinations_with_replacement
from math import comb, ceil
from fractions import Fraction

def graph(d, n):
    V = list(product(range(n), repeat=d))
    dist = [[sum(a != b for a, b in zip(u, v)) for v in V] for u in V]
    closed = [sum(1 << j for j in range(len(V)) if dist[i][j] <= 1) for i in range(len(V))]
    return V, dist, closed

# ---------- 1. exact solver for c'_l, straight from the rules ----------
def cops_can_see(d, n, l, k):
    """True iff k cops can guarantee to see the robber. State: cop multiset, set of possible unseen
    robber positions just after the cops' move."""
    V, dist, closed = graph(d, n); N = len(V)
    ball = [sum(1 << j for j in range(N) if dist[i][j] <= l) for i in range(N)]
    def seen(C):
        s = 0
        for c in C: s |= ball[c]
        return s
    nbr = [[j for j in range(N) if dist[i][j] <= 1] for i in range(N)]
    visited, stack = {}, []
    def push(C, D):
        if not D: return True
        old = visited.setdefault(C, [])
        if any(o & D == o for o in old): return False      # an easier state (subset) was already expanded
        old.append(D); stack.append((C, D)); return False
    full = (1 << N) - 1
    for C in combinations_with_replacement(range(N), k):
        if push(C, full & ~seen(C)): return True
    moves = {}
    while stack:
        C, D = stack.pop()
        E, x = 0, D
        while x:
            low = x & -x; E |= closed[low.bit_length() - 1]; x ^= low
        E &= ~seen(C)
        if C not in moves:
            moves[C] = {tuple(sorted(m)) for m in product(*(nbr[c] for c in C))}
        for C2 in moves[C]:
            if push(C2, E & ~seen(C2)): return True
    return False

def cop_number_see(d, n, l):
    k = 1
    while not cops_can_see(d, n, l, k): k += 1
    return k

# ---------- 2. boundary inequality and ball size ----------
def boundary():
    for d, n in [(1, 8), (2, 2), (2, 3), (2, 4), (3, 2), (4, 2)]:
        V, dist, closed = graph(d, n); N = len(V)
        for A in range(1 << N):
            E, x = 0, A
            while x:
                low = x & -x; E |= closed[low.bit_length() - 1]; x ^= low
            a, b = bin(A).count("1"), bin(E & ~A).count("1")
            assert d * N * b >= a * (N - a)
        for l in range(d + 1):
            assert all(sum(x <= l for x in row) == sum(comb(d, i) * (n - 1) ** i for i in range(l + 1)) for row in dist)
        print(f"  d={d} n={n}: all {1 << N} subsets satisfy d*N*|boundary| >= |A|(N-|A|); ball sizes agree")

# ---------- 3. the counters ----------
def bounds_B(d, k):
    B = [0] * (d + 1)
    B[d] = d * (k - 1) + 1
    for j in range(d - 1, 0, -1): B[j] = k + j * B[j + 1] // (j + 1)
    return B

def compositions(total, d):
    if d == 1:
        yield (total,); return
    for a in range(total + 1):
        for rest in compositions(total - a, d - 1): yield (a,) + rest

def counter_game(d, k):
    """All reachable sorted counter vectors (after reset). Returns the largest pre-reset partial sums."""
    start = (0,) * d
    seen, stack, best = {start}, [start], [0] * (d + 1)
    while stack:
        s = stack.pop()
        for add in compositions(k, d):                     # all k cops move; fewer moves give smaller counters
            t = sorted((a + b for a, b in zip(s, add)), reverse=True)
            for j in range(1, d + 1): best[j] = max(best[j], sum(t[:j]))
            u = tuple(sorted(t[1:] + [0], reverse=True))
            if u not in seen: seen.add(u); stack.append(u)
    return best, len(seen)

def counters():
    for d, kmax in [(1, 9), (2, 12), (3, 12), (4, 7), (5, 5), (6, 4)]:
        H = sum(Fraction(1, i) for i in range(1, d))
        row = []
        for k in range(1, kmax + 1):
            best, states = counter_game(d, k); B = bounds_B(d, k)
            assert all(best[j] <= B[j] for j in range(1, d + 1)) and B[1] <= k * (1 + H)
            assert all(best[j] <= j * k * (1 + sum(Fraction(1, i) for i in range(j, d))) for j in range(1, d + 1))
            row.append((best[1], B[1]))
        print(f"  d={d}: k=1..{kmax}: (largest counter found, bound B_1) = {row}")

# ---------- 4. the robber's strategy on the actual graph ----------
def robber_run(d, n, traj, rule, rng):
    """traj[t] = list of cop positions. Returns None if the robber stays unseen with legal moves,
    otherwise the first time at which the construction fails."""
    T, k = len(traj) - 1, len(traj[0])
    cnt, reset = [0] * d, [None]
    for t in range(1, T + 1):
        for a, b in zip(traj[t - 1], traj[t]):
            diff = [i for i in range(d) if a[i] != b[i]]
            assert len(diff) <= 1
            if diff: cnt[diff[0]] += 1
        i = rule(cnt, t); cnt[i] = 0; reset.append(i)
    sym = [[None] * (T + 1) for _ in range(d)]             # sym[i][t]: symbol after the robber turn t
    for i in range(d):
        times = [0] + [t for t in range(1, T + 1) if reset[t] == i]
        for s, e in zip(times, times[1:] + [None]):
            end = T if e is None else e
            bad = {c[i] for u in range(s, end + 1) for c in traj[u]}
            free = [x for x in range(n) if x not in bad]
            if not free: return end
            x = rng.choice(free)
            for t in range(s, T + 1 if e is None else e): sym[i][t] = x
    r = [tuple(sym[i][t] for i in range(d)) for t in range(T + 1)]
    for t in range(T + 1):                                  # check the walk against the rules
        assert all(all(a != b for a, b in zip(r[t], c)) for c in traj[t])
        if t:
            assert sum(a != b for a, b in zip(r[t - 1], r[t])) <= 1
            assert all(any(a == b for a, b in zip(r[t - 1], c)) is False for c in traj[t])
    return None

def cop_path(d, n, k, T, mode, rng):
    pos = [[0] * d for _ in range(k)]
    traj = [[tuple(p) for p in pos]]
    used = [[{p[i] for p in pos} for i in range(d)]][0]
    for t in range(T):
        target = rng.randrange(d) if mode != "block" else (t // rng.choice([1, 2, 3])) % d
        for p in pos:
            i = rng.randrange(d) if mode == "random" else target
            new = [x for x in range(n) if x not in used[i]] or list(range(n))
            if mode == "random" and rng.random() < 0.3: continue
            p[i] = new[0] if mode != "random" else rng.randrange(n)
            used[i].add(p[i])
        if t % (d + 1) == d: used = [{p[i] for p in pos} for i in range(d)]
        traj.append([tuple(p) for p in pos])
    return traj

def largest(cnt, t): return max(range(len(cnt)), key=lambda i: cnt[i])

def strategy():
    rng = random.Random(1)
    for d, k in [(2, 3), (3, 2), (3, 6), (4, 4), (5, 3)]:
        n = k + bounds_B(d, k)[1] + 1
        for trial in range(600):
            mode = ["random", "same", "block"][trial % 3]
            assert robber_run(d, n, cop_path(d, n, k, 60, mode, rng), largest, rng) is None
        print(f"  d={d} k={k} n={n}: 600 cop walks of length 60, robber never seen")
    # control: reset the coordinates in turn instead of the largest counter; cops load the coordinate
    # that waits longest
    d, k = 3, 6
    n = k + bounds_B(d, k)[1] + 1
    pos = [[0] * d for _ in range(k)]; traj = [[tuple(p) for p in pos]]; nxt = 1
    for t in range(1, 31):
        i = 2 if 3 <= t <= 6 else t % 2   # coordinate 2 is reset at times 3 and 6: 24 > 21 symbols
        for p in pos: p[i] = nxt; nxt = (nxt + 1) % n
        traj.append([tuple(p) for p in pos])
    fail = robber_run(d, n, traj, lambda c, t: (t - 1) % 3, rng)
    assert fail is not None and robber_run(d, n, traj, largest, rng) is None
    print(f"  control d={d} k={k} n={n}: round-robin reset fails at time {fail}; largest-counter reset succeeds")

# ---------- 5. the set of unseen positions under many cops ----------
def dirty_sets():
    rng = random.Random(2)
    for d, n, l, k in [(1, 40, 0, 4), (2, 9, 0, 5), (3, 7, 0, 14), (2, 40, 1, 1), (3, 11, 1, 1)]:
        V, dist, closed = graph(d, n); N = len(V); index = {v: i for i, v in enumerate(V)}
        B = sum(comb(d, i) * (n - 1) ** i for i in range(l + 1))
        assert 8 * d * B * k < N
        ball = {}
        def seen(C):
            s = 0
            for c in C:
                if c not in ball: ball[c] = sum(1 << j for j in range(N) if dist[c][j] <= l)
                s |= ball[c]
            return s
        smallest = N
        for walk in range(20):
            C = [rng.randrange(N) for _ in range(k)]; D = ((1 << N) - 1) & ~seen(C)
            for t in range(40):
                E, x = 0, D
                while x:
                    low = x & -x; E |= closed[low.bit_length() - 1]; x ^= low
                S = seen(C)
                C = [rng.choice([j for j in range(N) if dist[c][j] <= 1]) for c in C]
                D = E & ~S & ~seen(C)
                smallest = min(smallest, bin(D).count("1"))
        assert 2 * smallest >= N
        print(f"  d={d} n={n} l={l} k={k} < N/(8dB): unseen set stayed >= {smallest} of {N}")

def main():
    print("exact values of c'_l (solver from the rules):")
    for d, n, l, expect in [(1, 5, 0, 3), (1, 6, 0, 3), (2, 2, 1, 1), (2, 3, 1, 2), (2, 4, 1, 2), (2, 5, 1, 2), (2, 6, 1, 3),
                            (2, 3, 0, 3), (3, 2, 2, 1), (3, 3, 2, 2), (3, 4, 2, 2)]:
        v = cop_number_see(d, n, l)
        print(f"  c'_{l}(H({d},{n})) = {v}", flush=True)
        assert v == expect
    print("boundary inequality:"); boundary()
    print("counters:"); counters()
    print("robber strategy:"); strategy()
    print("unseen sets:"); dirty_sets()
    print("all checks passed")

if __name__ == "__main__":
    main()
