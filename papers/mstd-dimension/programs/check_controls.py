"""Compares the control outputs in data/controls with the classes of 9 and 10 integers (classes.txt, from brute.c).
File names: flat6_P_E_C.txt is the output of `flat6 P E 1 C 0 1`: |P|, |E|, target dimension 1, C further centres."""
import glob, os, re
from collections import Counter

Q = 16381
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data", "controls")


def key(v):
    """normal form of a set modulo Q under affine maps"""
    best = None
    for a in v:
        for b in v:
            if a != b:
                u = pow(b - a, Q - 2, Q)
                t = tuple(sorted((x - a) * u % Q for x in v))
                best = t if best is None or t < best else best
    return best


def configs(f):
    for line in open(f):
        if line.startswith("FOUND"):
            yield [tuple(map(int, s.split(","))) for s in re.findall(r"\(([\d,]+)\)", line)]


classes = {}
for line in open(os.path.join(D, "classes.txt")):
    C = tuple(map(int, line.split(":")[0].split()))
    r = Counter(a + b for a in C for b in C)
    assert len(r) > len({a - b for a in C for b in C})
    classes[key(C)] = (len(C), max(r.values()), sum(x >= 6 for x in r.values()) - 1)
print("classes:", Counter(n for n, _, _ in classes.values()))
settings = 0
for f in sorted(glob.glob(os.path.join(D, "flat[67]_*.txt"))):
    p, e, c = map(int, re.search(r"_(\d+)_(\d+)_(\d+)\.txt$", f).groups())
    got = {key([x for (x,) in A]) for A in configs(f)}
    same_p = {k for k, (n, q, _) in classes.items() if (n, q) == (p + e, p)}
    want = {k for k in same_p if classes[k][2] >= c}
    assert got == want, f
    settings += 1
    print("%-16s classes with this p: %2d, with enough centres: %2d, found: %2d" % (os.path.basename(f), len(same_p), len(want), len(got)))
print("settings:", settings)


def profile(A):
    add = Counter(tuple((x + y) % Q for x, y in zip(a, b)) for a in A for b in A)
    return len(add), len({tuple((x - y) % Q for x, y in zip(a, b)) for a in A for b in A}), sum(v >= 6 for v in add.values()) - 1


for f in ("planar_flat5.txt", "planar_flat6.txt", "fifteen_points_flat6.txt"):
    print(f, "(sums, differences, further centres): recorded configurations", dict(Counter(profile(A) for A in configs(os.path.join(D, f)))))
