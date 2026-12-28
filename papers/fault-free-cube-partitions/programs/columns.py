"""Enumerate a 3-cube by filling vertical columns. Count unit contacts."""
from collections import Counter


def enumerate_cube():
    n = 3
    heights = [0] * 9
    histogram = Counter()

    def visit(k, area, crossed):
        z = min(heights)
        if z == n:
            if crossed == 63:
                histogram[k, area] += 1
            return
        if k == 8:
            return
        if k == 7:
            # A single box can finish only if all unfinished columns
            # start at the same height and form a rectangle.
            remaining = [i for i, h in enumerate(heights) if h < n]
            if any(heights[i] != z for i in remaining):
                return
            width = max(i % n for i in remaining) - min(i % n for i in remaining) + 1
            depth = remaining[-1] // n - remaining[0] // n + 1
            if width * depth != len(remaining):
                return
        anchor = heights.index(z)
        y, x = divmod(anchor, n)
        for Y in range(y + 1, n + 1):
            for X in range(x + 1, n + 1):
                patch = [3*j+i for j in range(y, Y) for i in range(x, X)]
                if any(heights[i] != z for i in patch):
                    break
                border = []
                for j in range(y, Y):
                    if x:
                        border.append(heights[3*j+x-1])
                    if X < n:
                        border.append(heights[3*j+X])
                for i in range(x, X):
                    if y:
                        border.append(heights[3*y+i-3])
                    if Y < n:
                        border.append(heights[3*Y+i])
                cost = len(patch) if z else 0
                for Z in range(z + 1, n + 1):
                    cost += sum(h >= Z for h in border)
                    mask = crossed
                    for axis, (lo, hi) in enumerate(((x, X), (y, Y), (z, Z))):
                        for cut in range(lo + 1, hi):
                            mask |= 1 << (2*axis + cut-1)
                    for i in patch:
                        heights[i] = Z
                    visit(k+1, area+cost, mask)
                for i in patch:
                    heights[i] = z

    visit(0, 0, 0)
    return histogram


if __name__ == '__main__':
    counts = enumerate_cube()
    for k, area in sorted(counts):
        print(k, area, counts[k, area])
    for k, target in enumerate((20, 21, 22, 24), start=5):
        assert min(i for j, i in counts if j == k) == target
    assert counts[1, 0] == 1
    assert not any(2 <= k < 5 for k, area in counts)
    assert counts[8, 23] == 0
