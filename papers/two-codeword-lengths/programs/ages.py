"""Exact search for one short leaf a^m. Ages track clean and spoiled prefixes."""
from collections import deque
from math import gcd


def require(test):
    if not test:
        raise ValueError("age check failed")


def step(states, letter, m, k):
    after = set()
    for length, clean in states:
        clean = clean and letter == "a"
        length += 1
        if length == k or (length == m and clean):
            after.add((0, True))
        else:
            after.add((length, clean))
    return frozenset(after)


def start(m, k):
    return frozenset([(i, True) for i in range(m)] +
                     [(i, False) for i in range(1, k)])


def shortest(m, k):
    initial = start(m, k)
    queue = deque([(initial, 0)])
    seen = {initial}
    while queue:
        states, cost = queue.popleft()
        if states == {(0, True)}:
            return cost
        for letter in "ab":
            new = step(states, letter, m, k)
            if new not in seen:
                seen.add(new)
                queue.append((new, cost+1))
    return -1


def simulate(word, m, k):
    states = start(m, k)
    for letter in word:
        states = step(states, letter, m, k)
    return states


def witness(m, k):
    # For each multiple of k strictly between 0 and mk, insert a long gap
    # before the block in which that multiple is passed (backward scan).
    blocks = ["a"*m for _ in range(k-1)]
    for j in range(1, m):
        blocks[j*k//m] = "b"*k + "a"*m
    return "".join(blocks)[::-1]


if __name__ == "__main__":
    yes = no = 0
    for k in range(2, 16):
        for m in range(1, k):
            d = shortest(m, k)
            if gcd(m, k) != 1:
                require(d == -1)
                no += 1
                continue
            w = witness(m, k)
            require(len(w) == d == 2*m*k-k-m)
            require(simulate(w, m, k) == {(0, True)})
            require(len(simulate(w[:-1], m, k)) > 1)
            require(len(simulate("b"*d, m, k)) > 1)
            yes += 1
    print("1 <= m < k <= 15:", yes, "exact thresholds,", no, "nonsynchronizing")
    print("Rejected truncated witnesses and constant b inputs for every coprime pair.")
