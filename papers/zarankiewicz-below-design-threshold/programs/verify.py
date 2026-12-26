"""Checks of the constructions, and a control showing that 3 not dividing m is needed."""
from itertools import combinations
from math import comb

def ones(cols): return sum(len(c) for c in cols)

def worst(cols, s):
    seen = {}
    for c in cols:
        for x in combinations(sorted(c), s): seen[x] = seen.get(x, 0)+1
    return max(seen.values()), len(seen)

# Steiner quadruple systems on 2^h points: quadruples with sum zero
for m in (8, 16, 32):
    B = {frozenset((x, y, z, x ^ y ^ z)) for x, y, z in combinations(range(m), 3)}
    assert len(B) == comb(m, 3)//4 and worst(B, 3) == (1, comb(m, 3))
    print(f"3-({m},4,1) design: {len(B)} blocks; after deleting 8, {4*(len(B)-8)} ones")

# control: m = 12 (divisible by 3). Two disjoint 6-sets and 45 quadruples give 4n+4 ones
A, C = range(6), range(6, 12)
def factors(P):
    r = P[5]
    return [[(P[i], r)]+[(P[(i+d) % 5], P[(i-d) % 5]) for d in (1, 2)] for i in range(5)]
cols = [set(A), set(C)]+[set(e)|set(f) for F, G in zip(factors(list(A)), factors(list(C))) for e in F for f in G]
n = comb(12, 3)//4-8
assert len(cols) == n and worst(cols, 3)[0] == 1 and ones(cols) == 4*n+4
print(f"control m=12: {n} columns, {ones(cols)} = 4n+4 ones, no triple twice")

# z(8,6;3,2) >= 25
cols = ["abcde", "abfg", "bcgh", "cdfg", "degh", "eafh"]
assert worst(cols, 3)[0] == 1 and ones(cols) == 25
print("8 x 6: 25 ones, no triple twice")

# z(7,12;4,3) >= 60: complements of the 12 pairs between {0,1,2} and {3,4,5,6}
cols = [set(range(7))-{a, b} for a in range(3) for b in range(3, 7)]
assert worst(cols, 4)[0] == 2 and ones(cols) == 60
print("7 x 12: 60 ones, no 4-set three times")

# z(11,130;4,3) >= 650
base = ["01347", "01278", "01579", "01269", "01368", "01235"]
B = [frozenset((int(x)+d) % 11 for x in w) for w in base for d in range(11)]
assert len(set(B)) == 66 and worst(B, 4) == (1, comb(11, 4))
cols = (B+B)[2:]
assert len(cols) == 130 and worst(cols, 4)[0] == 2 and ones(cols) == 650
print("4-(11,5,1) design: 66 blocks; doubled, two deleted: 650 ones")

# the blocks of Theorem 5: images of the projective line over F_4 inside that over F_q
def check_subline(e, poly):
    q = 1 << e
    def mul(a, b):
        r = 0
        while b:
            if b & 1: r ^= a
            b >>= 1; a <<= 1
            if a & q: a ^= poly
        return r
    inv = {a: b for a in range(1, q) for b in range(1, q) if mul(a, b) == 1}
    INF = q
    def act(M, x):
        a, b, c, d = M
        num, den = (a, c) if x == INF else (mul(a, x) ^ b, mul(c, x) ^ d)
        return INF if den == 0 else mul(num, inv[den])
    sub = [x for x in range(1, q) if mul(mul(x, x), x) == 1]+[0, INF]
    blocks = set()
    for a in range(q):
        for b in range(q):
            for c, d in [(0, 1)]+[(1, d) for d in range(q)]:
                if mul(a, d) != mul(b, c): blocks.add(frozenset(act((a, b, c, d), x) for x in sub))
    assert worst(blocks, 3) == (1, comb(q+1, 3)) and len(blocks) == comb(q+1, 3)//10
    print(f"3-({q+1},5,1) design: {len(blocks)} blocks")

check_subline(2, 0b111)
check_subline(4, 0b10011)
