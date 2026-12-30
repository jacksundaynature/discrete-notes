"""Bound unfinished paths and verify a sufficient tail cutoff by exact arithmetic."""
from fractions import Fraction as F
from math import ceil

neighbors = {"L": "a", "a": "LRb", "b": "aR", "R": "ab"}


def interval(start, d, steps):
    # Keep full counts. A path stops at its first positive-time terminal visit.
    states = {(start, (0, 0, 0, 0)): F(1)}
    won = lost = F(0)
    edges = sorted({tuple(sorted((x, y))) for x in neighbors for y in neighbors[x]})
    for _ in range(steps):
        future = {}
        for (x, counts), mass in states.items():
            moves = [(y, edges.index(tuple(sorted((x, y))))) for y in neighbors[x]]
            total = sum(d if counts[i] else 1 for y, i in moves)
            for y, i in moves:
                prob = mass * (d if counts[i] else 1) / total
                if y == start:
                    lost += prob
                elif y in ("L", "R"):
                    won += prob
                else:
                    updated = list(counts)
                    updated[i] += 1
                    state = (y, tuple(updated))
                    future[state] = future.get(state, F(0)) + prob
        states = future
    assert won + lost + sum(states.values()) == 1
    return (len(neighbors[start]) * won, len(neighbors[start]) * (1-lost))


def certify(forward, backward, dl, dr, d):
    a, b = forward[0], backward[1]
    if a <= b:
        raise ValueError("insufficient separation")
    w = max(1, d)
    eta = (a-b) / (2*(a+dr*w))
    c = (1-eta)*a / ((dl+dr)*w)
    theta = (b+eta*dr*w) / ((1-eta)*a)
    loss = c*(1-theta)
    assert 0 < eta < F(1, 2) and 0 < theta < 1 and 0 < loss < 1
    assert (1-eta)*a - (b+eta*dr*w) == (a-b)/2
    # For m_n=n+1, group n+1 into intervals of length K.
    # beta^H <= 1/(1+H*loss) <= 1/2 by Bernoulli's inequality.
    K, H = ceil(2/eta), ceil(1/loss)
    j = 1
    while 2*K >= (1-theta)*loss*2**j:
        j += 1
    M = K*H*j
    assert eta*(M+1) >= 2 and loss*H >= 1 and eta*K >= 2
    assert F(K, 2**j)/loss < (1-theta)/2
    return M


for d in (F(1, 2), F(2), F(3), F(5)):
    left, right = interval("L", d, 96), interval("R", d, 96)
    if d < 1:
        left, right = right, left
    dl, dr = (1, 2) if d > 1 else (2, 1)
    margin = left[0] - right[1]
    assert margin > 0
    print("delta", d, "outward from", "L" if d > 1 else "R",
          "margin >", int(margin*10**9), "/ 10^9",
          "sufficient M", certify(left, right, dl, dr, d))
    try:
        certify(interval("L", d, 1), interval("R", d, 1), 1, 2, d)
    except ValueError:
        print("one-step truncation rejected")
    else:
        raise AssertionError("a single step cannot reach the opposite terminal")


def check_voltage(widths, power):
    # Check unit mesh increments divided by the proposed power of width.
    values = {0: F(0)}
    adj = {}

    def edge(x, y):
        adj.setdefault(x, []).append(y)
        adj.setdefault(y, []).append(x)

    for n, m in enumerate(widths):
        step = F(1, m**power)
        values[n+1] = values[n] + step
        for i in range(m):
            a, b = ("a", n, i), ("b", n, i)
            values[a] = values[n] + 3*step/5
            values[b] = values[n] + 4*step/5
            for x, y in [(n, a), (a, b), (a, n+1), (b, n+1)]:
                edge(x, y)
    return all(sum(values[y]-values[x] for y in adj[x]) == 0
               for x in adj if x not in (0, len(widths)))


for widths in (list(range(1, 41)), [1, 2, 2, 5, 9], [k*k for k in range(1, 21)]):
    assert check_voltage(widths, 1)
    assert not check_voltage(widths, 0)
    print("voltage verified, constant increments rejected, layers", len(widths))
