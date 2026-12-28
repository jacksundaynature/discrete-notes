"""Two-extension check for the clique-neighborhood argument at j=2."""
from itertools import combinations

# Vertex 0 is v, 1..4 are matched, 5 is a, and 6,7 are the extras.
core = 0b11110
exposed = 1 << 5
base = core | exposed
extras = (1 << 6, 1 << 7)
vertices = list(range(1, 8))
fixed = {(1, 2), (3, 4)}
optional = sorted(set(combinations(vertices, 2)) - fixed)
bits = [1 << i for i in range(8)]


def disconnected(g, mask):
    seen = mask & -mask
    todo = seen
    while todo:
        bit = todo & -todo
        todo ^= bit
        fresh = g[bit.bit_length() - 1] & mask & ~seen
        seen |= fresh
        todo |= fresh
    return seen != mask


def check():
    candidates = multipartite = bounded = 0
    six_sets = [sum(group) for group in combinations(bits, 6)]
    for mask in range(1 << len(optional)):
        g = [0] * 8
        for u, w in fixed.union(e for i, e in enumerate(optional) if mask >> i & 1):
            g[u] |= bits[w]
            g[w] |= bits[u]

        def perfect(s):
            if not s:
                return True
            b = s & -s
            choices = g[b.bit_length() - 1] & s
            while choices:
                partner = choices & -choices
                if perfect(s ^ b ^ partner):
                    return True
                choices ^= partner
            return False

        if any(perfect(base | x) for x in extras):
            continue
        if not any(perfect(254 ^ bits[i]) for i in vertices):
            continue
        for subset in range(16):
            neighbors = exposed | (subset << 1)
            if any((neighbors ^ bits[i]) & ~g[i] for i in range(1, 6)
                   if neighbors & bits[i]):
                continue
            candidates += 1
            b = [i for i in vertices if not neighbors & bits[i]]
            multi = all(sum(bool(g[i] & bits[k]) for i, k in combinations(triple, 2)) != 1
                        for triple in combinations(b, 3))
            bound = all(sum(not (g[i] | g[k]) & bits[u]
                            for u in vertices if u != i and u != k) <= 1
                        for i, k in combinations(b, 2))
            if not (multi or bound):
                continue
            multipartite += multi
            bounded += bound
            g[0] = neighbors
            for i in range(1, 6):
                g[i] = (g[i] & ~1) | int(bool(neighbors & bits[i]))
            assert any(disconnected(g, s) and perfect(s) for s in six_sets)
    assert candidates and multipartite and bounded
    print("Clique cases admitting augmentation:", candidates)
    print("Multipartite:", multipartite, "common-neighbor bound:", bounded)
    print("All cases passing either local test violate the second screen.")


if __name__ == "__main__":
    check()
