"""All 256 codes C_U = {(u_j (x+2jy))_{j=0..3} : x in Z8, y in Z4}, U odd.  Written from the definition (own Gray table)."""
from itertools import product
from collections import Counter

def phi(u):                     # Carlet's map for s=3: (u2, u2+u0, u2+u1, u2+u0+u1)
    u0, u1, u2 = u & 1, u >> 1 & 1, u >> 2
    return [u2, u2 ^ u0, u2 ^ u1, u2 ^ u0 ^ u1]

def code(U):
    words = []
    for x, y in product(range(8), range(4)):
        bits = []
        for j in range(4):
            bits += phi(U[j] * (x + 2 * j * y) % 8)
        words.append(int("".join(map(str, bits)), 2))
    return words

def rank(ws):
    basis = {}
    for v in ws:
        while v:
            p = v.bit_length() - 1
            if p in basis: v ^= basis[p]
            else: basis[p] = v; break
    return len(basis)

def kernel_dim(ws):
    S = set(ws)
    return (len([u for u in S if all(u ^ v in S for v in S)])).bit_length() - 1

def constants(U):               # constant words (c,c,c,c) of the additive code
    return sorted({c for c in range(8) for x, y in product(range(8), range(4))
                   if all(U[j] * (x + 2 * j * y) % 8 == c for j in range(4))})

hist = Counter(); bad = 0; hadamard_bad = 0; const = Counter()
for U in product((1, 3, 5, 7), repeat=4):
    ws = code(U)
    assert len(set(ws)) == 32
    d = {bin(a ^ b).count("1") for a in ws for b in ws if a != b}
    hadamard_bad += d != {8, 16}
    t = [1 if u in (3, 7) else 0 for u in U]
    r = rank(ws)
    bad += r != 5 + (t[0] != t[2]) + (t[1] != t[3])
    hist[(r, kernel_dim(ws))] += 1
    const[(r, 1 in constants(U))] += 1
print("codes", 256, "distance sets different from {8,16}:", hadamard_bad)
print("rank formula 5+[t0!=t2]+[t1!=t3] fails for", bad, "codes")
print("(rank, kernel dimension): number of U", sorted(hist.items()))
print("(rank, additive code contains the constant word 1): number of U", sorted(const.items()))
