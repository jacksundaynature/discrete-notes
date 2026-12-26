#!/usr/bin/env python3
"""Checks for the reset rule of dimension three (Section 3 of the report). Standard library only."""
import random
from check import robber_run, cop_path, compositions, largest

def lookahead(x, a, k):
    """Index to reset: x = counters just before the reset, a = additions of the next round."""
    big = [i for i in range(3) if x[i] + a[i] >= 2 * k]
    assert len(big) <= 1
    return big[0] if big else max(range(3), key=lambda i: x[i])

def all_states(k):
    """All counter vectors reachable under the rule; checks max <= 2k-1 and sum <= 3k-2."""
    loads = [a for s in range(k + 1) for a in compositions(s, 3)]
    start = set(loads)                                   # counters before the first reset
    seen, stack, transitions = set(start), list(start), 0
    while stack:
        x = stack.pop()
        for a in loads:
            i = lookahead(x, a, k)
            y = tuple((0 if j == i else x[j]) + a[j] for j in range(3))
            transitions += 1
            assert max(y) <= 2 * k - 1 and sum(y) <= 3 * k - 2, (k, x, a, y)
            if y not in seen:
                seen.add(y); stack.append(y)
    return len(seen), transitions

def additions(traj, t):
    a = [0, 0, 0]
    for p, q in zip(traj[t - 1], traj[t]):
        for i in range(3):
            a[i] += p[i] != q[i]
    return a

def rule_for(traj, k):
    return lambda cnt, t: lookahead(cnt, additions(traj, t + 1) if t + 1 < len(traj) else [0, 0, 0], k)

def bad_walk(k, n):
    """A cop walk that drives a counter of the largest-counter rule to its maximum: search the labelled
    counter game, then let the moving cops take the least recently used symbols."""
    B1 = k + (3 * k - 2) // 2
    queue, seen = [((0, 0, 0), [])], {(0, 0, 0)}
    for x, path in queue:
        for a in compositions(k, 3):
            y = [x[i] + a[i] for i in range(3)]
            if max(y) == B1:
                loads = path + [a]
                queue.clear()
                break
            y[max(range(3), key=lambda i: y[i])] = 0
            if tuple(y) not in seen:
                seen.add(tuple(y)); queue.append((tuple(y), path + [a]))
        else:
            continue
        break
    pos = [[c, c, c] for c in range(k)]
    last = [{v: (0 if v < k else -1) for v in range(n)} for _ in range(3)]
    traj = [[tuple(p) for p in pos]]
    for t, a in enumerate(loads, 1):
        movers, todo = list(range(k)), [i for i in range(3) for _ in range(a[i])]
        for c, i in zip(movers, todo):
            v = min((v for v in range(n) if all(p[i] != v for p in pos)), key=lambda v: (last[i][v], v))
            pos[c][i] = v
        for p in pos:
            for i in range(3):
                last[i][p[i]] = t
        traj.append([tuple(p) for p in pos])
    return traj

def main():
    for k in range(1, 13):
        states, trans = all_states(k)
        print(f"k={k}: {states} counter states, {trans} transitions, max <= {2*k-1} and sum <= {3*k-2} always")
    rng = random.Random(3)
    for k in (1, 2, 3, 5, 8):
        n = 3 * k
        for trial in range(1500):
            mode = ["random", "same", "block"][trial % 3]
            traj = cop_path(3, n, k, 60, mode, rng)
            assert robber_run(3, n, traj, rule_for(traj, k), rng) is None
        print(f"k={k} n={n}: 1500 cop walks of length 60, robber never seen")
    for k in (4, 6, 8):
        n = 3 * k
        traj = bad_walk(k, n)
        greedy = robber_run(3, n, traj, largest, rng)
        print(f"control k={k} n={n}: largest-counter rule fails at time {greedy}; rule of Section 3: "
              f"{robber_run(3, n, traj, rule_for(traj, k), rng)}")
        assert greedy is not None and robber_run(3, n, traj, rule_for(traj, k), rng) is None
    print("all checks passed")

if __name__ == "__main__":
    main()
