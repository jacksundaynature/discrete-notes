"""Verify the examples by cell labels and interfaces, including negative controls."""
from itertools import combinations, product
from collections import Counter


def five(n):
    low, high, full = (0, 1), (1, n), (0, n)
    return [(full, low, low), (low, full, high), (high, high, full),
            (low, high, low), (high, low, high)]


def six(n, cuts):
    low, high, full = (0, 1), (1, n), (0, n)
    base, top = (0, n-1), (n-1, n)
    boxes = [(full, high, base), (high, full, top), (low, low, low),
             (high, low, base)]
    for axis in (2, 1):
        ends = [1] + sorted(p for d, p in cuts if d == axis) + [n]
        for start, end in zip(ends, ends[1:]):
            if axis == 2:
                boxes.append((low, low, (start, end)))
            else:
                boxes.append((low, (start, end), top))
    return boxes


def check(n, boxes, target):
    cells = {}
    for label, box in enumerate(boxes):
        if not all(0 <= a < b <= n for a, b in box):
            return 'bounds'
        for cell in product(*(range(a, b) for a, b in box)):
            if cell in cells:
                return 'overlap'
            cells[cell] = label
    if len(cells) != n**3:
        return 'hole'
    area = 0
    for d in range(3):
        for i in range(1, n):
            contacts = 0
            for u, v in product(range(n), repeat=2):
                left = [u, v]
                left.insert(d, i-1)
                right = left.copy()
                right[d] = i
                contacts += cells[tuple(left)] != cells[tuple(right)]
            if contacts == n*n:
                return 'fault'
            area += contacts
    return 'ok' if area == target else 'area'


def require(got, expected):
    if got != expected:
        raise ValueError((got, expected))


for n in range(3, 13):
    options = [(2, p) for p in range(2, n-1)] + [(1, p) for p in range(2, n)]
    base_area = 2*n*n+n
    require(check(n, five(n), base_area-1), 'ok')
    tested = Counter()
    for j in range(len(options)+1):
        # All subsets through side 7, then prefixes in both orders.
        choices = combinations(options, j) if n <= 7 else sorted(
            {tuple(options[:j]), tuple(options[::-1][:j])})
        for cuts in choices:
            boxes = six(n, cuts)
            require(len(boxes), 6+j)
            require(check(n, boxes, base_area+j), 'ok')
            tested[len(boxes)] += 1
    require(set(tested), set(range(6, 2*n+2)))
    print('side', n, 'k', 5, 'through', 2*n+1, 'checked', 1+sum(tested.values()))

exception = six(3, [(1, 2)])
exception[3:4] = [((a, a+1), (0, 1), (0, 2)) for a in (1, 2)]
require(check(3, exception, 24), 'ok')
print('side 3, eight boxes, area 24 verified')

# Two different cross-sections with a common corner square.
for n in range(3, 13):
    low, high = (0, 1), (1, n)
    base, top = (0, n-1), (n-1, n)
    corners = [(low, low, base), (low, low, top), (low, high, low),
               (high, base, low), (high, top, low), (high, low, high),
               (base, high, high), (top, high, high)]
    require(check(n, corners, 3*n*n), 'ok')
    require(sum(a > 0 and b < n for box in corners for a, b in box), 0)
print('sides 3 through 12, eight boxes, area 3n^2, no floating directions')

good = six(4, [])
for boxes, area, expected in [(good[:-1], 36, 'hole'), (good+good[:1], 36, 'overlap'),
                              (good, 35, 'area'), (six(4, [(2, 3)]), 37, 'fault'),
                              (exception, 23, 'area')]:
    require(check(3 if boxes is exception else 4, boxes, area), expected)
    print('rejected', expected, 'target', area)
