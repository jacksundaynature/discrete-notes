"""Use forward maps with core indices 0 through 5, with c = 4."""
from itertools import permutations, product

def connected(a, b):
    for reverse in (False, True):
        seen = {0}
        while True:
            if reverse:
                extra = {i for i in range(len(a)) if a[i] in seen or b[i] in seen}
            else:
                extra = {m[i] for i in seen for m in (a, b)}
            if extra <= seen:
                break
            seen.update(extra)
        if len(seen) < len(a):
            return False
    return True

def stuck(a, b):
    images = {tuple(range(len(a)))}
    seen = set(images)
    for _ in range(len(a)-1):
        following = set()
        for w in images:
            for m in (a, b):
                u = tuple(m[i] for i in w)
                if sum(i in (0, 1, 2, 5) for i in u) > 4:
                    return False
                if u not in seen:
                    following.add(u)
        if not following:
            break
        images = following
        seen.update(images)
    return True

def distinct_word(a, b, h):
    """Construct inverse steps to the nearest violation of the count bound."""
    outside = range(6, len(a))
    # Core indices 2 and 3 denote states 3 and 5. Entry c has index 6.
    f = {a[i]: i for i in outside}
    incoming = {x: [] for x in outside}
    for i in outside:
        if i != h:
            incoming[b[i]].append(i)
    q = f[f[h]]
    paths = {q: "babaa"}
    queue = [q]
    for x in queue:
        prefix = paths[x]
        if len(incoming[x]) + (x == 6) > 1:
            steps = prefix + "b"
            # After a b edge from V the core is P with h, so test again.
            # After an a edge the core is already U or V.
            break
        for y, letter in [(f[x], "a")] + [(v, "b") for v in incoming[x]]:
            if y not in paths:
                paths[y] = prefix + letter
                queue.append(y)
    else:
        raise AssertionError("no reachable count violation")

    # Stop at the first extension. A reverse b edge from V can require
    # two more a steps if the path has further edges.
    target = {0, 1, 2, 5}
    for depth, letter in enumerate(steps, 1):
        m = a if letter == "a" else b
        target = {i for i, j in enumerate(m) if j in target}
        if len(target) > 4:
            return steps[:depth][::-1]
        if depth == 5:
            assert target == {2, 3, 5, q}
        if depth > 5 and letter == "b" and {3, 5, h} <= target:
            suffix = "b" if depth == len(steps)-1 else "aa"
            return (steps[:depth] + suffix)[::-1]
    raise AssertionError("path ended without an extension")

def verify_word(a, b, word):
    assert len(word) <= len(a)-1
    image = list(range(len(a)))
    for letter in word:
        m = a if letter == "a" else b
        image = [m[i] for i in image]
    assert sum(i in (0, 1, 2, 5) for i in image) > 4

def census(z):
    states = [4, 2, 6, 9, 10][:z]
    # Relabel the core onto an initial interval.
    names = [0, 1, 3, 5, 7, 8] + states
    index = {x:i for i,x in enumerate(names)}
    total = strong = 0
    survivors = []
    distinct = long_cycle = deadline = 0
    for alpha in permutations(states):
        a = tuple(index[x] for x in (8, 3, 0, 7, 5, 0) + alpha)
        for beta in product([5] + states, repeat=z):
            total += 1
            b = tuple(index[x] for x in (0, 0, 4, 5, 1, 5) + beta)
            if not connected(a,b):
                continue
            strong += 1
            if b[6] != 3 and b[6:].count(3) == 1:
                h = b.index(3, 6)
                if h not in b[6:]:
                    word = distinct_word(a, b, h)
                    verify_word(a, b, word)
                    distinct += 1
                    long_cycle += a[a[h]] != h
                    deadline += len(word) == len(a)-1
            if stuck(a,b):
                survivors.append((alpha,beta))
    print(z, total, strong, len(survivors), survivors, flush=True)
    print("distinct certificates", z, distinct, "cycle_above_two", long_cycle,
          "at_deadline", deadline, flush=True)
    if z >= 4:
        assert not survivors
    if z == 3:
        assert survivors == [((2,4,6),(5,6,2)), ((6,2,4),(5,6,2))]

print("z total strong strong_stuck (alpha,beta) in order [4,2,6,9,10][:z]")
for z in range(1,6):
    census(z)
