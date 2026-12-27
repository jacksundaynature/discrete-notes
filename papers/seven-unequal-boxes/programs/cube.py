"""Exhaustive cube search with a volume and surface budget."""
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product


def candidates(n, pieces, limit):
    shapes = sorted(combinations_with_replacement(range(1, n+1), 3),
                    key=lambda s: (s[0]*s[1]*s[2], s))
    values = [(a*b*c, 2*(a*b+a*c+b*c)) for a,b,c in shapes]

    # best[i][k][v] is the least cost of k types from index i on
    # with volume v, omitting entries above the global limit.
    best = [None] * (len(shapes)+1)
    best[-1] = [{0: 0}] + [{} for _ in range(pieces)]
    for i in reversed(range(len(shapes))):
        volume, cost = values[i]
        suffix = best[i+1]
        row = [table.copy() for table in suffix]
        for k in range(1, pieces+1):
            for v, t in suffix[k-1].items():
                if v+volume <= n**3 and t+cost <= limit:
                    table = row[k]
                    table[v+volume] = min(table.get(v+volume, limit+1), t+cost)
        best[i] = row

    def visit(i, k, v, budget, chosen):
        if best[i][k].get(v, limit+1) > budget:
            return
        if k == 0:
            yield limit-budget, chosen
            return
        volume, cost = values[i]
        yield from visit(i+1, k-1, v-volume, budget-cost, chosen+(shapes[i],))
        yield from visit(i+1, k, v, budget, chosen)

    yield from visit(0, pieces, n**3, limit, ())


def packing_counter(n):
    full = (1 << n**3) - 1

    @lru_cache(None)
    def options(shape, first):
        z, rem = divmod(first, n*n)
        y, x = divmod(rem, n)
        masks = []
        for a,b,c in sorted(set(permutations(shape))):
            if x+a <= n and y+b <= n and z+c <= n:
                masks.append(sum(((1 << a)-1) << (first+j*n+k*n*n)
                                 for j in range(b) for k in range(c)))
        return masks

    def fill(empty, left):
        if not left:
            return int(empty == 0)
        first = (empty & -empty).bit_length()-1
        total = 0
        for i, shape in enumerate(left):
            for mask in options(shape, first):
                if empty & mask == mask:
                    total += fill(empty ^ mask, left[:i]+left[i+1:])
        return total

    def count(shapes):
        # Disjoint boxes need disjoint intervals along at least one axis.
        if shapes[-1][0] + max(s[0] for s in shapes[:-1]) > n:
            return 0
        return fill(full, shapes)

    return count


def census(n, pieces, cap):
    pack = packing_counter(n)
    sets = Counter()
    hits = Counter()
    for area, shapes in candidates(n, pieces, cap):
        sets[area] += 1
        number = pack(shapes)
        if number:
            hits[area] += number
            print("attained", n, area, shapes, number, flush=True)
    print("n", n, "sets below / at cap", sum(sets.values())-sets[cap], sets[cap],
          "tilings below / at cap", sum(hits.values())-hits[cap], hits[cap], flush=True)
    return dict(hits)


if __name__ == "__main__":
    if census(3, 2, 72) != {72: 6}:
        raise ValueError("two-box calibration failed")
    for n, optimum, count in [(5, 228, 816), (6, 318, 960), (7, 424, 960)]:
        if census(n, 7, optimum) != {optimum: count}:
            raise ValueError("unexpected cube counts")
