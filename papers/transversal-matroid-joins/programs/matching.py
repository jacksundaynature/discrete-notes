"""Check the example by matchings, with the three root costs kept separate."""
from itertools import combinations

H = 10
labels = range(1, 4)
blocks = range(1, H + 1)
X = {(0, j) for j in labels}
N = {(0, j): {(i, j) for i in blocks} for j in labels}
for i in blocks:
    for j in labels:
        N[i, j] = {(i, j)}
        N[i, j + 3] = {(i, k) for k in labels if k != j}
E = set(N)


def subsets(S):
    for n in range(len(S) + 1):
        for part in combinations(sorted(S), n):
            yield set(part)


def rank(S):
    # Breadth-first search from each new element to an unused slot.
    owner = {}
    for start in sorted(S):
        queue = [start]
        parent = {start: None}
        for e in queue:
            free = N[e] - owner.keys()
            if free:
                slot = min(free)
                while e != start:
                    owner[slot] = e
                    e, slot = parent[e]
                owner[slot] = start
                break
            for slot in sorted(N[e]):
                other = owner[slot]
                if other not in parent:
                    parent[other] = e, slot
                    queue.append(other)
    return len(owner)


def circuit(S):
    return rank(S) < len(S) and all(rank(S - {e}) == len(S) - 1 for e in S)


def ear(old, C):
    fresh = C - old
    if not circuit(C) or not fresh or (old and not C & old):
        return False
    # A smaller new part meeting old exists iff some proper subset
    # fails to increase rank fully (all proper subsets are independent).
    return all(rank(old | P) == rank(old) + len(P)
               for P in subsets(fresh) if P != fresh)


old = set()
first = {(0, 1)} | {(i, 1) for i in blocks}
assert ear(old, first)
old.update(first)
basis = first - {(0, 1)}
for i in blocks:
    C = {(i, 1), (i, 5), (i, 4), (i, 2)}
    assert ear(old, C) and len(C - old) == 3
    old.update(C)
    basis.update({(i, 2), (i, 4)})
    assert rank(old) == len(basis) == rank(basis)
    if i == 1:
        wrong = {(1, 1), (1, 6), (1, 4), (1, 3)}
        witness = {(1, 2), (1, 4), (1, 3)}
        assert circuit(wrong) and not ear(old, wrong)
        assert ear(old, witness) and witness - old < wrong - old
        print("nonminimal lobe rejected")
assert rank(E) == rank(basis) == 30
remaining = E - old
for e in sorted(remaining):
    support = {a for a in basis if rank((basis - {a}) | {e}) == 30}
    assert ear(old, support | {e})
    old.add(e)
assert old == E and len(E) == 63
print("rank, elements, singleton lobes", rank(E), len(E), len(remaining))

B = {e for e in E if e[0] == 1}
circuits = [C for C in subsets(B) if circuit(C)]
options = [J for J in subsets(B) if all(2 * len(C & J) <= len(C) for C in circuits)]
profiles = set()
for J in options:
    row = []
    for j in labels:
        # A copy of the local singleton is the root.
        root = (1, j)
        N[-1, j] = N[root]
        paths = [Q for Q in subsets(B) if circuit(Q | {(-1, j)})]
        del N[-1, j]
        row.append(min(len(Q) - 2 * len(J & Q) for Q in paths))
    profiles.add((len(J), *row))
print("local circuits, options, distinct profiles", len(circuits), len(options), len(profiles))
assert len(circuits) == 9 and len(options) == 13
assert [max(sum(p[1:]) for p in profiles if p[0] == k) for k in range(3)] == [3, 1, -3]
states = {(0, 0, 0, 0)}
for i in blocks:
    states = {tuple(a + b for a, b in zip(s, p)) for s in states for p in profiles}
bounds = []
for t in range(4):
    bounds.append(max(n + t for n, a, b, c in states
                      if min(a, b, c) >= -1 and sum(x >= 1 for x in (a, b, c)) >= t))
print("upper bounds by global count", bounds)
assert bounds == [13, 13, 14, 14]

J = X | {(1, 4), (1, 5)} | {(i, 4 + (i - 2) % 3) for i in range(2, 11)}
assert len(J) == 14
for i in blocks:
    assert {(1, k) for a, k in J if a == i} in options
gaps = {}
for S in subsets(J):
    G = tuple(sorted(j for i, j in S if i == 0))
    if G:
        value = len(set.union(*(N[e] for e in S))) - 2 * len(S)
        gaps[G] = min(gaps.get(G, 100), value)
print("selected-subset minima", sorted(gaps.items()))
assert len(gaps) == 7 and all(x == len(g) - 1 for g, x in gaps.items())
bad = J | {(2, 5)}
C = {(0, 1)}
for i in blocks:
    if i <= 2:
        C.update({(i, 4), (i, 5), (i, 6)})
    elif i in (5, 8):
        C.add((i, 1))
    elif i in (3, 6, 9):
        C.update({(i, 5), (i, 3)})
    else:
        C.update({(i, 6), (i, 2)})
assert circuit(C) and (len(C), len(C & J), len(C & bad)) == (21, 10, 11)
print("15-element candidate rejected by circuit of size 21 with 11 selected")
