"""Explore prefix images, independently of the rank computation."""
from itertools import combinations, permutations, product


def explore(n, binary):
    initial = frozenset(product((0, 1), repeat=n) if binary else permutations(range(n)))
    pending = [initial]
    reached = {initial}
    tests = 0
    while pending:
        states = pending.pop()
        for i, j in combinations(range(n), 2):
            outputs = set()
            has_inversion = paired = False
            for x in states:
                if x[i] > x[j]:
                    has_inversion = True
                    y = x[:i] + (x[j],) + x[i+1:j] + (x[i],) + x[j+1:]
                    if x[i] == x[j]+1 and y in states:
                        paired = True
                    outputs.add(y)
                else:
                    outputs.add(x)
            if has_inversion:
                assert paired
                tests += 1
                child = frozenset(outputs)
                if child not in reached:
                    reached.add(child)
                    pending.append(child)
    print(n, "binary" if binary else "permutation", "images", len(reached), "active edges", tests)


for size in (2, 3, 4, 5):
    explore(size, True)
    if size <= 4:
        explore(size, False)

# Directed comparison (2,1) after (1,2) violates the orientation hypothesis.
image = {tuple(sorted(p)) for p in permutations((1, 2))}
assert any(p[1] > p[0] for p in image) and not any(p[::-1] in image for p in image)
print("reversed comparator: active with no partner")

# A partner need not exist for every firing state.
states = {(min(x, y), max(x, y), z) for x, y, z in product((0, 1), repeat=3)}
assert (1, 1, 0) in states and (1, 0, 1) not in states
print("universal partner control rejected")
