"""Check two-root exploration against all non-reversing walks in small pairings."""
from collections import Counter
from itertools import product


def pairings(free, mate):
    if not free:
        yield mate
        return
    a, *others = free
    for i, b in enumerate(others):
        mate[a] = b
        mate[b] = a
        yield from pairings(others[:i] + others[i+1:], mate)


def stubs(x):
    return range(3*x, 3*x+3)


def all_routes(mate, x):
    counts = Counter()
    for first in stubs(x):
        incoming = mate[first]
        for second in stubs(incoming//3):
            if second == incoming:
                continue
            last = mate[second]
            if last//3 == 0:
                counts[2, first] += 1
            for third in stubs(last//3):
                if third != last and mate[third]//3 == 0:
                    counts[3, first] += 1
    return counts


def hits(mate, roots):
    seen = {0, *roots}
    found = Counter()
    if len(seen) != 3:
        return found
    used = set()
    colors = {}
    for i, root in enumerate(roots):
        for stub in stubs(root):
            if stub in used:
                continue
            other = mate[stub]
            used.update((stub, other))
            colors.pop(other, None)
            x = other//3
            if x not in seen:
                seen.add(x)
                for outward in stubs(x):
                    if outward != other:
                        colors[outward] = (i, stub)
    reserved_hits = sum(s in used for s in stubs(0))
    queue = [(s, 0) for s in stubs(0)]
    exposed = [0, 0]
    for stub, depth in queue:
        if stub in used:
            continue
        exposed[depth] += 1
        other = mate[stub]
        used.update((stub, other))
        if other in colors:
            i, first = colors.pop(other)
            found[i, 2+depth, first] += 1
        x = other//3
        if x not in seen and depth == 0:
            seen.add(x)
            queue.extend((s, 1) for s in stubs(x) if s != other)
    # Each early hit removes a mark slot and its two potential children.
    assert exposed[0] <= 3 - reserved_hits
    assert exposed[1] <= 6 - 2*reserved_hits
    return found


def cycle_completions():
    # Fix the oriented 8-cycle using ports 0 and 1. Pair all remaining ports.
    mate = [None]*24
    for x in range(8):
        a, b = 3*x, 3*((x+1) % 8)+1
        mate[a] = b
        mate[b] = a
    yield from pairings(list(range(2, 24, 3)), mate)


def check(n, family, expected):
    samples = 0
    actual = Counter()
    recorded = Counter()
    for mate in family:
        assert all(mate[b] == a and a != b for a, b in enumerate(mate))
        routes = [all_routes(mate, x) for x in range(n)]
        for k in (2, 3):
            assert sum(row[k, f] for x, row in enumerate(routes)
                       for f in stubs(x)) == 3*2**(k-1)
        for roots in product(range(n), repeat=2):
            samples += 1
            for i, x in enumerate(roots):
                for (k, first), count in routes[x].items():
                    actual[i, k] += count
            for (i, k, first), count in hits(mate, roots).items():
                assert count <= routes[roots[i]][k, first]
                recorded[i, k] += count
    assert samples == expected*n*n
    print("vertices", n, "pairings", expected, "ordered cases", samples)
    for i, k in product(range(2), [2, 3]):
        assert actual[i, k]*n == samples*3*2**(k-1)
        assert recorded[i, k] < actual[i, k]
        if n == 4 and k == 3:
            assert recorded[i, k] == 0
        else:
            assert recorded[i, k] > 0
        print("root", i, "length", k, "all", actual[i, k], "recorded", recorded[i, k])


check(4, pairings(list(range(12)), [None]*12), 10395)
check(8, cycle_completions(), 105)
print("control equating recorded and total counts rejected")
