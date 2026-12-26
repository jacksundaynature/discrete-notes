"""Second method (SAT with checked proofs).

(1) no colouring of [S_k] exists;  (2) the colourings of [S_k - 1] with colour(1) != R
are covered by disjoint products of allowed-colour sets, each verified directly, and the
proof that nothing is left is checked.  (3) which of them have a green k-sum."""
import os, tempfile, time
from math import prod
from sat import *
from lrat import check

def refute(nv, cl):
    d = tempfile.mkdtemp()
    p = os.path.join(d, "proof.lrat")
    m = solve(nv, cl, proof=p)
    if m is not None:
        return m
    check(cl, p)
    return None

def supports(k, N):
    s = []
    for x in range(1, N + 1):
        for y in range(x, N + 1 - x):
            s += [(R, {x, y, x + y}), (B, {x, y, x + y})]
            z = 1
            while x + y + (k - 2) * z <= N:
                s.append((G, {x, y, z, x + y + (k - 2) * z}))
                z += 1
    return s

def count(k, N):
    nv, cl, v = base(k, N)
    sup = supports(k, N)
    at = {}
    for c, s in sup:
        for n in s:
            at.setdefault((n, c), []).append(s)
    cubes = []
    while True:
        m = refute(nv, cl)
        if m is None:
            return cubes
        w = word(m, N)
        A = [set()] + [{"RBG".index(ch)} for ch in w]
        for n in range(N, 0, -1):
            for c in range(3):
                if c in A[n] or (n == 1 and c == R):
                    continue
                if any(all(c in A[i] for i in s if i != n) for s in at.get((n, c), [])):
                    continue
                A[n].add(c)
                if any(all(A[i] & Q[i] for i in range(1, N + 1)) for Q in cubes):
                    A[n].discard(c)
        assert all(not all(c in A[n] for n in s) for c, s in sup)            # cube is valid
        assert all(any(not (A[i] & Q[i]) for i in range(1, N + 1)) for Q in cubes)  # disjoint
        cubes.append(A)
        cl.append([v(n, c) for n in range(1, N + 1) for c in range(3) if c not in A[n]])

def size(A):
    return prod(len(a) for a in A[1:])

def green_sum_possible(k, N, A):
    """is there a member of the cube with k green numbers summing to a green one?  (maximal green set)"""
    g = [n for n in range(1, N + 1) if G in A[n]]
    reach = set(g)
    for _ in range(k - 1):
        reach = {a + b for a in reach for b in g if a + b <= N}
    return bool(reach & set(g))

def extra_exists(k, N):
    nv, cl, v = base(k, N)
    nv = green_sum(k, N, nv, cl, v)
    return refute(nv, cl) is not None

if __name__ == "__main__":
    for k in (3, 4, 5, 10, 11, 12):
        t = time.time()
        N = S(k) - 1
        nv, cl, v = base(k, N + 1)
        assert refute(nv, cl) is None
        print("k=%d: no colouring of [%d] (proof checked)" % (k, N + 1), flush=True)
        cubes = count(k, N)
        print("k=%d: colourings of [%d] with colour(1)!=R: %d in %d disjoint cubes (proof checked)"
              % (k, N, sum(map(size, cubes)), len(cubes)), flush=True)
        bad = [A for A in cubes if green_sum_possible(k, N, A)]
        print("k=%d: cubes containing a colouring with a green k-sum: %d, sizes %s"
              % (k, len(bad), sorted(map(size, bad))), flush=True)
        print("k=%d: SAT query for such a colouring: %s" % (k, "found" if extra_exists(k, N) else "none (proof checked)"), flush=True)
        print("  time %.0fs" % (time.time() - t))
