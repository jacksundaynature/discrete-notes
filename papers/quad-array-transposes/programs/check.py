"""Checks for AMR-2026-175. Python 3, standard library only. The proofs do not use it."""
from itertools import combinations
LIM = 400

def quad_params(r, c, v):
    """Admissible for quad arrays, from the definitions in the source (r rows, c columns, v symbols)."""
    if r * c % v: return False
    e = r * c // v
    return c*(e-1) % (r-1) == 0 and r*(e-1) % (c-1) == 0 and e*(e-1) % (r-1) == 0

one = both = triv = triv_both = 0
first = []
for r in range(2, LIM + 1):
    for c in range(2, LIM + 1):
        n = r * c
        for e in range(1, min(r, c) + 1):          # e = replication number, v = rc/e >= max(r,c)
            if n % e: continue
            v = n // e
            a, b = quad_params(r, c, v), quad_params(c, r, v)
            if 1 < e < min(r, c):                   # non-trivial: max(r,c) < v < rc
                one += a; both += a and b
                if a and len(first) < 6: first.append((r, c, v))
            else:
                triv += a; triv_both += a and b
print(f"r,c <= {LIM}: non-trivial parameter sets admissible for quad arrays: {one}; in both orientations: {both}; first: {first}")
print(f"control, trivial sets (v = rc or v = max(r,c)): admissible {triv}, in both orientations {triv_both}")
for p in [(16, 9, 24), (7, 15, 35), (4, 9, 12)]:
    print("control, quoted in the source as admissible or existing:", p, quad_params(*p), "transpose:", quad_params(p[1], p[0], p[2]))
# the condition e | rc cannot be dropped
print("control without e | rc:", [(r, c, e) for e in range(2, 8) for r in range(e+1, 60) for c in range(e+1, r+1)
      if e*(e-1) % (r-1) == 0 and e*(e-1) % (c-1) == 0][:3])

def sizes(sets_a, k, sets_b):
    return {len(set.intersection(*A) & B) for A in combinations(sets_a, k) for B in sets_b}

def props(T):
    R = [set(x) for x in T]; C = [set(x) for x in zip(*T)]
    cnt = {}
    for row in T:
        for x in row: cnt[x] = cnt.get(x, 0) + 1
    binary = all(len(a) == len(T[0]) for a in R) and all(len(a) == len(T) for a in C)
    U = set(cnt)
    return dict(binary=binary, equirep=len(set(cnt.values())) == 1,
                RC=sizes(R, 1, C), RR=sizes(R, 2, [U]), CC=sizes(C, 2, [U]), RRC=sizes(R, 2, C), RCC=sizes(C, 2, R))

fig1 = """5 7 6 8 11 9 4 12 10
3 8 7 5 2 1 12 6 11
4 3 10 2 7 5 1 9 12
6 9 1 10 4 11 8 2 3"""
A = {
 "(4x9,12), Figure 1 of the source": [list(map(int, l.split())) for l in fig1.split("\n")],
 "(3x7,7) Youden rectangle, difference set {0,1,3} mod 7": [[(d + j) % 7 for j in range(7)] for d in (0, 1, 3)],
 "(5x5,5) Latin square": [[(i + j) % 5 for j in range(5)] for i in range(5)],
 "(3x4,12), all symbols different": [[4*i + j for j in range(4)] for i in range(3)],
}
for name, T in A.items(): print(name, props(T))
