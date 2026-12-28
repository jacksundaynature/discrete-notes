"""Inclusion-exclusion on fault planes, using unrestricted cuboid counts."""
from collections import Counter
from functools import lru_cache
from itertools import product


@lru_cache(None)
def tile(shape):
    a, b, c = shape
    options = [[] for _ in range(a*b*c)]

    def bit(x, y, z):
        return 1 << (x*b*c + y*c + z)

    for x, y, z in product(range(a), range(b), range(c)):
        for i, j, k in product(range(1, a-x+1), range(1, b-y+1), range(1, c-z+1)):
            box = sum(bit(u, v, w) for u in range(x, x+i)
                      for v in range(y, y+j) for w in range(z, z+k))
            options[x*b*c+y*c+z].append((box, i*j+j*k+k*i))

    @lru_cache(None)
    def fill(free):
        if not free:
            return {(0, 0): 1}
        total = Counter()
        first = (free & -free).bit_length()-1
        for box, cost in options[first]:
            if box & free == box:
                for (pieces, area), count in fill(free ^ box).items():
                    if pieces < 8:
                        total[pieces+1, area+cost] += count
        return total

    result = fill((1 << (a*b*c))-1)
    fill.cache_clear()
    return result


def count():
    # Each subset of the two cuts on an axis specifies a composition of 3.
    splits = [(3,), (1, 2), (2, 1), (1, 1, 1)]
    answer = Counter()
    for parts in product(splits, repeat=3):
        regions = list(product(*parts))
        if len(regions) > 8:
            continue
        sign = (-1)**(sum(map(len, parts))-3)
        ways = {(0, 0): sign}
        for shape in regions:
            new = Counter()
            for (k, s), v in ways.items():
                for (l, t), w in tile(tuple(sorted(shape))).items():
                    if k+l <= 8:
                        new[k+l, s+t] += v*w
            ways = new
        answer.update(ways)
    return sorted((k, s-27, v) for (k, s), v in answer.items() if v)


if __name__ == '__main__':
    for k, area, number in count():
        assert number > 0
        print(k, area, number)
