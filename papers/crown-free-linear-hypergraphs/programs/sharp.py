# Sharpness example: three copies of the affine plane of order 3 sharing four apex points
# (construction of Theorem 8 of arXiv:2607.16854v3). Prints n, |E|, s and checks linearity and crown-freeness.
from itertools import combinations

def build(copies):
    edges, n = [], 4
    for _ in range(copies):
        pt = lambda x, y, b=n: b + 3*x + y
        classes = [[{pt(c, y) for y in range(3)} for c in range(3)]]
        classes += [[{pt(x, (m*x + c) % 3) for x in range(3)} for c in range(3)] for m in range(3)]
        for apex, cls in enumerate(classes):
            edges += [line | {apex} for line in cls]
        n += 9
    return n, edges

def linear(edges):
    return all(len(a & b) <= 1 for a, b in combinations(edges, 2))

def has_crown(edges):
    for base in edges:
        meet = [f for f in edges if len(f & base) == 1]
        for a, b, c in combinations(meet, 3):
            if not (a & b or a & c or b & c):
                return True
    return False

for copies in (1, 2, 3, 4):
    n, E = build(copies)
    deg = [sum(v in e for e in E) for v in range(n)]
    s = sum(d >= 8 for d in deg)
    assert all(len(e) == 4 for e in E) and linear(E) and not has_crown(E)
    print(f"copies={copies} n={n} m={len(E)} s={s} 4(n-s)-3m={4*(n-s)-3*len(E)}")

# control: a deliberately planted crown must be detected
planted = [{0, 1, 2, 3}, {0, 4, 5, 6}, {1, 7, 8, 9}, {2, 10, 11, 12}]
assert linear(planted) and has_crown(planted)
print("planted crown detected")
