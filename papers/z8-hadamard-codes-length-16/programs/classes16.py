"""All pure Z8 Hadamard codes of length 16: by Krotov's Theorem 6-3 each is a coordinate permutation of
C_U (x+2jy) or C'_U (x+4*j1*y+4*j2*z), U odd. Classify the 512 binary images under C2 = a + pi(C1).
Also: the Z2Z4-linear code of type (4,6;2,1) against C_(1,3,1,1), and the explicit permutations."""
from itertools import product, combinations
from collections import Counter
from iso import equivalent

GRAY = []                      # Carlet, s=3: coordinates y=(y0,y1) = 00,10,01,11; first coordinate = bit 0
for w in range(8):
    b0, b1, b2 = w & 1, w >> 1 & 1, w >> 2 & 1
    GRAY.append(sum(((b2 + b0 * p + b1 * q) % 2) << (p + 2 * q) for q in (0, 1) for p in (0, 1)))

def image(U, rows):
    return frozenset(sum(GRAY[U[j] * sum(m * r[j] for m, r in zip(msg, rows)) % 8] << (4 * j) for j in range(4))
                     for msg in product(*[range(8 // (1 if i == 0 else o)) for i, o in enumerate(ORD[len(rows)])]))
ORD = {2: (1, 2), 3: (1, 4, 4)}   # Z8 x Z4  and  Z8 x Z2 x Z2
ROWS_A = ((1, 1, 1, 1), (0, 2, 4, 6))
ROWS_B = ((1, 1, 1, 1), (0, 4, 0, 4), (0, 0, 4, 4))

def hadamard(S):
    return len(S) == 32 and {bin(a ^ b).count("1") for a, b in combinations(S, 2)} == {8, 16}

def invariants(S):
    span = {0}
    for w in S:
        if w not in span:
            span |= {a ^ w for a in span}
    ker = [v for v in S if all(v ^ w in S for w in S)]
    return len(span).bit_length() - 1, len(ker).bit_length() - 1

sets = {}
for name, rows in (("C_U", ROWS_A), ("C'_U", ROWS_B)):
    seen = Counter()
    for U in product((1, 3, 5, 7), repeat=4):
        S = image(U, rows)
        assert hadamard(S) and 0 in S
        seen[invariants(S)] += 1
        sets.setdefault(S, (name, U))
    print(name, "choices of U by (rank,kernel):", dict(sorted(seen.items())),
          "distinct codes:", len({image(U, rows) for U in product((1, 3, 5, 7), repeat=4)}))
reps = {}
for S, tag in sets.items():
    rk = invariants(S)
    if rk not in reps:
        reps[rk] = list(S)
    else:
        assert equivalent(reps[rk], list(S), 16), tag
print("distinct codes in total:", len(sets))
print("binary equivalence classes:", len(reps), sorted(reps))

# Z2Z4-linear code, type (4,6;2,1): 4 binary coordinates, 6 quaternary ones (Gray 00,01,11,10)
G4 = ((0, 0), (0, 1), (1, 1), (1, 0))
mixed = []
for x, y, z in product(range(4), range(4), range(2)):
    bits = [(a * x + b * y + z) % 2 for a, b in ((0, 0), (0, 1), (1, 0), (1, 1))]
    for q in [(x + b * y + 2 * z) % 4 for b in range(4)] + [(2 * a * x + y + 2 * z) % 4 for a in range(2)]:
        bits += G4[q]
    mixed.append(sum(b << i for i, b in enumerate(bits)))
mixed = frozenset(mixed)
assert hadamard(mixed)
print("Z2Z4 (4,6;2,1): (rank,kernel)", invariants(mixed))
T = image((1, 3, 1, 1), ROWS_A)
print("Z2Z4 code equivalent to Phi(C_(1,3,1,1)):", equivalent(list(T), list(mixed), 16))

def read(S, order):                 # new coordinate i = old coordinate order[i] (zero-based)
    return frozenset(sum((w >> o & 1) << i for i, o in enumerate(order)) for w in S)
P1 = (0, 1, 11, 10, 2, 9, 4, 6, 3, 8, 5, 7, 13, 12, 15, 14)
S = image((1, 1, 1, 3), ROWS_A)
print("explicit permutation, Phi(C_(1,1,1,3)) -> Z2Z4 code:", read(S, P1) == mixed)
bad = (P1[1], P1[0]) + P1[2:]
bad2 = (P1[2], P1[1], P1[0]) + P1[3:]
print("controls (two entries swapped) give the same set:", read(S, bad) == mixed, read(S, bad2) == mixed)
