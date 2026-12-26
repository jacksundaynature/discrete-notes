"""Checks for paper.md: the cycle bounds (Lemmas 4 and 7), the correction of Lemma 5, and the
construction of Sections 2 to 6 for concrete lengths.  Run: python3 -B check.py"""
import random, sys, time
from itertools import product
sys.setrecursionlimit(100000)
T0 = time.time()


def H(v):
    while v % 2 == 0:
        v //= 2
    return (v + 1) // 2


def std(L):
    order = sorted(range(len(L)), key=lambda i: (L[i], i))
    p = [0] * len(L)
    for r, i in enumerate(order):
        p[i] = r
    return p


def cycles(p):
    col, n = [-1] * len(p), 0
    for s in range(len(p)):
        if col[s] < 0:
            x = s
            while col[x] < 0:
                col[x] = n
                x = p[x]
            n += 1
    return col, n


def sharp(L):
    n = len(L)
    return (all(L[i] != L[i + 1] for i in range(n - 1)) and cycles(std(L))[1] == 1
            and sum(a != b for a, b in zip(L, sorted(L))) == (n + 1) // 2)


def bigF(A):
    """F(x) = H(2t+1-rho(x)), positions 1..t; returned as a dict"""
    t, rho, F = len(A), 1, {}
    for x in range(1, t + 1):
        F[x] = H(2 * t + 1 - rho)
        rho += A[x - 1] == 2
    return F


def cycle_list(F):
    state, out = {}, []
    for s in F:
        path, x = [], s
        while x not in state:
            state[x] = 1
            path.append(x)
            x = F[x]
        if state[x] == 1:
            out.append(path[path.index(x):])
        for y in path:
            state[y] = 2
    return out


def acyclic(A):
    """f = F restricted to the positions of the twos has no cycle"""
    return not any(all(A[x - 1] == 2 for x in c) for c in cycle_list(bigF(A)))


def correct(A):
    """Lemma 5.  Returns (output, number of events), or None if no unread 1 is left at an event."""
    t, rest, out, twos, events, j = len(A), list(A), [], {}, 0, 1
    for x in range(1, t + 1):
        letter = rest[0]
        if letter == 2:
            y = H(2 * t + 1 - j)
            while y in twos:
                y = twos[y]
            if y == x:
                if 1 not in rest:
                    return None
                events += 1
                letter = 1
                rest.remove(1)
                out.append(letter)
                continue
            twos[x] = H(2 * t + 1 - j)
            j += 1
        rest.pop(0)
        out.append(letter)
    return out, events


# 1. Lemmas 4 and 5 on all words A with t <= 15
ran = failed = worst = 0
for t in range(1, 16):
    for A in product((1, 2), repeat=t):
        F = bigF(A)
        w, q = 1 + (2 * t).bit_length() - 1, list(range(t + 1))
        for l in range(1, 7):
            q = [F[x] if x else 0 for x in q]
            assert sum(q[x] == x for x in range(1, t + 1)) <= w ** l
        res = correct(A)
        if res is None:
            failed += 1
            continue
        B, ev = res
        ran += 1
        assert sorted(B) == sorted(A) and acyclic(B) and ev <= len(cycle_list(bigF(B)))
        worst = max(worst, ev)
print(f"Lemma 5, all words with t<=15: {ran} corrected ({failed} without enough ones), most events {worst} ({time.time()-T0:.0f}s)", flush=True)

# 2. Lemma 7 on all words without equal neighbours, n <= 16
checked, most = 0, {}
for n in range(1, 17):
    for first in range(3):
        for steps in product((1, 2), repeat=n - 1):
            L = [first]
            for s in steps:
                L.append((L[-1] + s) % 3)
            p = std(L)
            q = list(range(n))
            for l in range(1, 9):
                q = [p[x] for x in q]
                assert sum(i == x for i, x in enumerate(q)) <= 3 ** l
            c = cycles(p)[1]
            for M in range(1, 9):
                assert c <= 1.5 * 3 ** M + n / (M + 1)
            most[n] = max(most.get(n, 0), c)
            checked += 1
print(f"Lemma 7, all {checked} words with n<=16; largest cycle numbers {[most[n] for n in sorted(most)]} ({time.time()-T0:.0f}s)", flush=True)
p = std([0] * 50)
assert sum(i == x for i, x in enumerate(p)) == 50 > 3
print("control: the constant word of length 50 has 50 fixed points")


# 3. The construction (Sections 2 to 6).  The mirrored family and the single-cycle shuffle of [1]
#    are taken from check_family.py.
fam = {}
exec(open("check_family.py").read().split("P = [1, 0, 1]")[0], fam)


def run(m, K, rng):
    b = max(1, round(m * (1 - 5 ** -0.5) / 2))
    t, N = m - b, m - 2 * b
    first = [2, 1] if H(2 * t) != 1 else [1, 2]
    reserve = max(4, t // 8)
    while True:
        mid = [2] * (N - 1) + [1] * (t - 2 - (N - 1) - reserve)
        rng.shuffle(mid)
        raw = first + mid + [1] * reserve
        res = correct(raw)
        if res is not None:
            break
        reserve *= 2
    A, events = res
    assert A[:2] == first and acyclic(A)
    L = fam["image"](A, b)
    n = len(L)
    assert n == 4 * m and sharp(L)
    cpos = [n - 2 * t + 2 * i + 1 for i in range(t)]
    target, schedule = L[:], []
    for s in range(0, t, K):
        B = cpos[s:s + K]
        goal = [L[p] for p in B]
        rng.shuffle(goal)
        cur, moves = [L[p] for p in B], []
        for i, g in enumerate(goal):
            for x in range(cur.index(g, i), i, -1):
                cur[x - 1], cur[x] = cur[x], cur[x - 1]
                moves.append((B[x - 1], B[x]))
        assert cur == goal and len(moves) <= K * K
        for p, v in zip(B, goal):
            target[p] = v
        schedule.append(moves)
    W, T, undone, most = L[:], L[:], 0, 0
    for r in range(max(map(len, schedule))):
        done = []
        for p, q in (mv[r] for mv in schedule if r < len(mv)):
            assert q == p + 2
            T[p], T[q] = T[q], T[p]
            if W[p] != W[q]:
                assert len({W[p], W[p + 1], W[q]}) == 3
                W[p], W[q] = W[q], W[p]
                done.append((p, q))
        col, c = cycles(std(W))
        most = max(most, c)
        while c > 1:
            p, q = next((p, q) for p, q in done if col[p] != col[q])
            W[p], W[q] = W[q], W[p]
            done.remove((p, q))
            col, c2 = cycles(std(W))
            assert c2 == c - 1
            c, undone = c2, undone + 1
        assert sharp(W)
    assert T == target and W[0:2 * t:2] == A
    dist = sum(u != v for u, v in zip(W, T))
    assert dist <= 2 * undone
    assert sharp(W[:1] + W[2:])
    rawL = fam["word"](raw, [0] * b + [2] * b)
    print(f"m={m:6d} n={n:6d} K={K}: events in Lemma 5: {events}, cycles of f before correction: "
          f"{sum(all(raw[x-1] == 2 for x in c) for c in cycle_list(bigF(raw)))}; rounds {max(map(len, schedule))}, "
          f"most cycles before a repair {most}, exchanges undone {undone}, distance to target {dist}; "
          f"cycles of the unrepaired target {cycles(std(T))[1]} ({time.time()-T0:.0f}s)", flush=True)


rng = random.Random(1)
for m, K in [(20, 3), (60, 4), (250, 4), (1000, 5), (4000, 5), (10000, 6)]:
    run(m, K, rng)

# 4. control for Lemma 5: without the correction a random A has a cycle of f in most cases
bad = 0
for _ in range(200):
    A = [2] * 447 + [1] * 277
    rng.shuffle(A)
    bad += not acyclic(A)
print(f"control: {bad} of 200 random words with t=724, N=447 have a cycle of f before correction")
