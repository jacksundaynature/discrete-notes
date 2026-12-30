"""Exact terminal excursion weights by summing paths up to the first loop."""
from fractions import Fraction as F


# Vertices 0 and 3 are terminals. There is only one interior edge.
block = [(0, 1), (1, 3), (1, 2), (2, 3)]
square = [(0, 1), (0, 2), (1, 3), (2, 3)]


def crossing(edges, d, start, initial=0, reinforce=True):
    def choices(x, mask):
        for i, e in enumerate(edges):
            if x in e:
                bit = 1 << i
                w = d if mask & bit else F(1)
                yield sum(e) - x, mask | bit if reinforce else mask, w

    def success(x, mask):
        # From an interior vertex, sum all two-step returns to this state.
        # A two-step return with a new mask is handled recursively.
        moves = list(choices(x, mask))
        total = sum(w for _, _, w in moves)
        win = loop = F(0)
        for y, new, w in moves:
            if y in (0, 3):
                if y != start:
                    win += w / total
                continue
            back_moves = list(choices(y, new))
            denom = sum(v for _, _, v in back_moves)
            for z, after, v in back_moves:
                p = w * v / (total * denom)
                if z in (0, 3):
                    if z != start:
                        win += p
                elif z == x and after == mask:
                    loop += p
                else:
                    assert z == x and after != mask
                    win += p * success(z, after)
        assert loop < 1
        return win / (1 - loop)

    return sum(w * success(y, mask) for y, mask, w in choices(start, initial))


def weights(edges, d, initial=0, reinforce=True):
    return tuple(crossing(edges, d, x, initial, reinforce) for x in (0, 3))


def require_outward(pair):
    if pair[0] <= pair[1]:
        raise ValueError("no strict outward bias")


def reject(label, pair):
    try:
        require_outward(pair)
    except ValueError:
        print(label, "rejected, difference", pair[0] - pair[1])
    else:
        raise AssertionError(label)


params = sorted({F(i, j) for i in range(1, 26) for j in range(1, 13)})
for d in params:
    a, b = weights(block, d)
    h = 1 + 3*d + d*d
    assert a == (2 + 6*d + d*d) / ((2+d)*h)
    assert b == (1 + 4*d + d*d) / ((2+d)*h) + 2 / ((1+d)*(4+d))
    assert a-b == d*(d-1) / ((1+d)*(2+d)*(4+d)*h)
    assert (a > b) == (d > 1) and (a < b) == (d < 1)
    if d > 1:
        require_outward((a, b))
    if d in (F(1, 2), 1, 2, 5):
        print("delta", d, "forward", a, "backward", b, "difference", a-b)
print("distinct parameters", len(params))
d = F(2)
reject("neutral", weights(block, F(1)))
reject("reversed", weights(block, d)[::-1])
reject("negative reinforcement", weights(block, F(1, 2)))
reject("symmetric square", weights(square, d))
reject("frozen fresh weights", weights(block, d, reinforce=False))
reject("fully used", weights(block, d, 15))
for d in (F(1, 2), F(2), F(5)):
    pairs = [weights(block, d, mask) for mask in range(16)]
    signs = [int(a > b) - int(a < b) for a, b in pairs]
    print("delta", d, "mask 0..15 signs", *signs)
    assert min(signs) == -1 and max(signs) == 1
    assert pairs[15] == (3*d/5, 3*d/5)
