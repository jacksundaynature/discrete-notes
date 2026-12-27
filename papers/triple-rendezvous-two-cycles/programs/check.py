"""Direct tests using images of sets. Run without optimization."""
from itertools import combinations, permutations
from collections import deque
import sys


def solve(a, b):
    n = len(a)
    states = range(n)
    assert len(b) == n and set(a).union(b) <= set(states)
    # Multi-source forward search from all triples, keeping pairs as well.
    frontier = set(combinations(states, 3))
    seen = set(frontier)
    depth = 0
    t = None
    while frontier:
        depth += 1
        new = set()
        for s in frontier:
            for f in (a, b):
                target = tuple(sorted({f[i] for i in s}))
                if len(target) == 1:
                    t = depth
                    break
                if target not in seen:
                    new.add(target)
            if t is not None:
                break
        if t is not None:
            break
        seen.update(new)
        frontier = new

    # Search from the entire set for any singleton.
    # At large orders use the equivalent pair criterion to avoid exponential space.
    if n <= 11:
        todo = deque([frozenset(states)])
        used = set(todo)
        while todo:
            s = todo.popleft()
            for f in (a, b):
                image = frozenset(f[i] for i in s)
                if len(image) == 1:
                    return True, t
                if image not in used:
                    used.add(image)
                    todo.append(image)
        return False, t

    parents = {(i, j): [] for i in states for j in range(i + 1)}
    for i, j in combinations(states, 2):
        for f in (a, b):
            parents[max(f[i],f[j]), min(f[i],f[j])].append((j, i))
    todo = deque((i, i) for i in states)
    good = set(todo)
    while todo:
        for p in parents[todo.popleft()]:
            if p not in good:
                good.add(p)
                todo.append(p)
    return len(good) == len(parents), t


def zhang(r):
    b = list(range(1, 2*r)) + [0] + list(range(2*r+1, 3*r)) + [2*r]
    a = b.copy()
    a[r-2] = a[3*r-2] = 0
    a[2*r-2] = r-1
    a[2*r-1], a[3*r-1] = 3*r-1, 2*r-1
    return a, b


def even(r, singular):
    a = [(i+1) % r for i in range(2*r)]
    s = r - int(singular)
    b = [0] + list(range(2, s)) + [r+1] + [r-1]*int(singular)
    b += [1] + list(range(r+2, r+s)) + [r] + [r-1]*int(singular)
    return a, b


def odd(r):
    a = [0] + list(range(2,r+1)) + [1]
    return a + a[:-1], list(range(1,2*r+1)) + [0]


def verify(a, b, expected):
    value = solve(a, b)
    if value != expected:
        raise ValueError(f"expected {expected}, obtained {value}")
    return value


if len(sys.argv) > 1:
    # Each deliberately false assertion must raise ValueError.
    cases = {
        "short": (*zhang(2), (True, 7)),
        "permutations": (list(range(6)), [1,2,3,4,5,0], (True, None)),
        "early": ([0,1,2,3,4,5,6,9,8,0,1], [1,2,3,4,5,6,7,8,0,10,9], (True, 15)),
        "odd": (*odd(3), (True, 5)),
    }
    try:
        verify(*cases[sys.argv[1]])
    except ValueError as exc:
        print(sys.argv[1], "rejected", exc)
        sys.exit(1)
    sys.exit(0)

if not __debug__:
    raise RuntimeError("enable assertions")
for r in range(2, 13):
    a, b = zhang(r)
    verify(a, b, (True, 4*r))
    assert set(a[:2*r]) & set(a[2*r:]) == {0}
    assert len(set(a)) == 3*r-1
    assert 2*r not in a
    s = list(range(3*r))
    for f in [a]+[b]*(2*r-2)+[a]+[b]*(2*r-1)+[a]:
        s = [f[i] for i in s]
    assert s.count(0) >= 3
    verify(*even(r, False), (True, r+2))
    verify(*odd(r), (True, r+3))
    if r >= 3:
        verify(*even(r, True), (True, r+1))
print("Zhang, even, odd: r=2..12 passed; even singular: r=3..12 passed")
for a, b, expected in [
    ([0,2,1,5,0,3], [1,2,3,0,5,4], (True,8)),
    ([0,1,2,3,4,5,0,1,2,3,4], [1,2,3,4,5,0,7,8,9,10,6], (False,None)),
    ([0,1,2,3,4,5,6,9,8,0,1], [1,2,3,4,5,6,7,8,0,10,9], (True,2)),
    ([1,9,3,4,2,8,7,9,5,10,0], [1,2,3,4,5,0,7,8,6,9,10], (True,14)),
]:
    print("control", a, b, verify(a,b,expected))

# All separately injective maps on six states with each specified permutation.
for m in (3,4,5):
    b = list(range(1,m))+[0]+list(range(m+1,6))+[m]
    count = sync = maximum = 0
    for left in permutations(range(6),m):
        for right in permutations(range(6),6-m):
            count += 1
            ok, t = solve(left+right,b)
            if ok:
                sync += 1
                maximum = max(maximum,t)
                assert t <= (7 if m == 3 else 8)
    print("cycles", m, 6-m, "maps", count, "synchronizing", sync, "maximum", maximum)
