"""Check of Lemma 1 (point vertices) on axis-parallel rectangles.
Edges are segments inside their witness rectangle (rectangles are convex).
Claim: two independent edges whose segments cross have piercing witnesses,
or an endpoint of one edge lies in the other's witness.
mode 'full' checks the claim; 'nopierce' and 'noend' drop one charge (controls must fail)."""
import random, sys
from itertools import combinations

def inside(p, R):
    return R[0] < p[0] < R[1] and R[2] < p[1] < R[3]

def pierce(A, B):
    # A minus B disconnected (closed rectangles, all coordinates distinct)
    def cross(A, B):
        return B[0] < A[0] and A[1] < B[1] and A[2] < B[2] and B[3] < A[3]
    return cross(A, B) or cross(B, A)

def orient(a, b, c):
    return (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])

def seg_cross(p, q, r, s):
    d1, d2, d3, d4 = orient(p, q, r), orient(p, q, s), orient(r, s, p), orient(r, s, q)
    assert d1 and d2 and d3 and d4, "not in general position"
    return (d1 > 0) != (d2 > 0) and (d3 > 0) != (d4 > 0)

def run(mode, trials, seed):
    rng = random.Random(seed)
    pairs = crossings = fails = 0
    for _ in range(trials):
        while True:
            xs = rng.sample(range(0, 400, 2), 8); ys = rng.sample(range(0, 400, 2), 8)
            rects = [(min(xs[2*i], xs[2*i+1]), max(xs[2*i], xs[2*i+1]),
                      min(ys[2*i], ys[2*i+1]), max(ys[2*i], ys[2*i+1])) for i in range(4)]
            pts = list({(rng.randrange(1, 400, 2), rng.randrange(1, 400, 2)) for _ in range(9)})
            if all(orient(a, b, c) for a, b, c in combinations(pts, 3)):
                break
        edges = []  # (witness index, u, v)
        for i, R in enumerate(rects):
            ins = [p for p in pts if inside(p, R)]
            for u, v in combinations(ins, 2):
                edges.append((i, u, v))
        for (i, u, v), (j, x, y) in combinations(edges, 2):
            if i == j or {u, v} & {x, y}:
                continue
            pairs += 1
            if not seg_cross(u, v, x, y):
                continue
            crossings += 1
            A, B = rects[i], rects[j]
            ok_p = pierce(A, B)
            ok_e = inside(x, A) or inside(y, A) or inside(u, B) or inside(v, B)
            ok = {'full': ok_p or ok_e, 'nopierce': ok_e, 'noend': ok_p}[mode]
            fails += not ok
    print(f"mode={mode} trials={trials} seed={seed} independent_pairs={pairs} crossing={crossings} failures={fails}")

if __name__ == "__main__":
    run(sys.argv[1], int(sys.argv[2]), int(sys.argv[3]))
