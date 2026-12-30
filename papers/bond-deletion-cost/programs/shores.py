"""Grow each induced side by bit operations, fixing vertex zero."""
def shores(n, edges):
    neighbors = [0] * n
    for i, j in edges:
        neighbors[i] |= 1 << j
        neighbors[j] |= 1 << i

    def connected(mask):
        todo = mask & -mask
        seen = 0
        while todo:
            bit = todo & -todo
            seen |= bit
            todo ^= bit
            todo |= neighbors[bit.bit_length() - 1] & mask & ~seen
        return seen == mask

    full = (1 << n) - 1
    cuts = set()
    for side in range(1, full, 2):
        if connected(side) and connected(full ^ side):
            mask = sum(1 << k for k, (i, j) in enumerate(edges)
                       if ((side >> i) ^ (side >> j)) & 1)
            if mask:
                cuts.add(mask)
    return cuts
