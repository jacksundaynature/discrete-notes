"""Compare every landmark subset with gap criteria and every budget with capacity."""
from itertools import combinations


def readings(n, cycle, r):
    edges = [(i, (i + 1) % n) for i in range(n if cycle else n - 1)]
    rows = []
    for z in range(n):
        d = [abs(z - x) for x in range(n)]
        if cycle:
            d = [min(v, n - v) for v in d]
        rows.append([min(v, r + 1) for v in d + [min(d[i], d[j]) for i, j in edges]])
    return rows


def unresolved(rows, indices):
    # A bit stands for a pair that still has identical reports.
    pairs = list(combinations(indices, 2))
    equal = [sum(1 << i for i, (x, y) in enumerate(pairs) if row[x] == row[y])
             for row in rows]
    masks = [(1 << len(pairs)) - 1]
    for same in equal:
        masks += [old & same for old in masks]
    return masks


def local(n, cycle, r, marks, kind):
    m = len(marks)
    if not m:
        return not cycle and n <= (2 if kind == 'E' else 1)
    if cycle and m < 2:
        return False
    gaps = [b - a for a, b in zip(marks, marks[1:])]
    if cycle:
        gaps.append(n + marks[0] - marks[-1])
        if m == 2 and gaps[0] == gaps[1]:
            return False
    tails = [] if cycle else [marks[0], n - 1 - marks[-1]]
    if kind == 'M':
        return (not any(tails) and max(gaps, default=0) <= r + 1
                and (not cycle or (m >= 3 and 2 * max(gaps) <= n)))
    reach = r + int(kind == 'E')
    unseen = sum(max(0, t - reach) for t in tails)
    unseen += sum(max(0, g - r - 1 - reach) for g in gaps)
    long = [g > r + 1 for g in gaps]
    if cycle:
        long.append(long[0])
    else:
        long = [tails[0] > 0] + long + [tails[1] > 0]
    return unseen <= 1 and not any(a and b for a, b in zip(long, long[1:]))


def feasible(n, cycle, r, m, kind):
    if kind == 'M':
        if n == 1:
            return True
        if cycle:
            return m >= 3 and m * (r + 1) >= n
        return (m - 1) * (r + 1) >= n - 1
    count = n - int(kind == 'E' and not cycle)
    return (not cycle or m >= 2) and count <= 1 + m * (r + 1) + m // 2 * (r + int(kind == 'E'))


def check():
    subsets = budgets = 0
    for cycle in (False, True):
        for n in range(3 if cycle else 1, 13):
            choices = [tuple(z for z in range(n) if mask >> z & 1) for mask in range(1 << n)]
            total = 2 * n - int(not cycle)
            for r in range(n + 1):
                rows = readings(n, cycle, r)
                for kind, objects in [('V', range(n)), ('E', range(n, total)), ('M', range(total))]:
                    failures = unresolved(rows, objects)
                    minimum = n + 1
                    for mask, marks in enumerate(choices):
                        resolves = failures[mask] == 0
                        if resolves != local(n, cycle, r, marks, kind):
                            raise ValueError((cycle, n, r, kind, marks, resolves))
                        if resolves:
                            minimum = min(minimum, len(marks))
                        subsets += 1
                    for m in range(n + 2):
                        if (minimum <= m) != feasible(n, cycle, r, m, kind):
                            raise ValueError((cycle, n, r, kind, m, minimum))
                        budgets += 1
    print('P1..P12, C3..C12, r=0..n, V/E/M')
    print('Subset decisions:', subsets)
    print('Budget decisions (0..n+1):', budgets)


def controls():
    # Each false prediction must produce an actual collision.
    cases = [
        ('antipodes', 4, True, 1, (0, 2), 'V'),
        ('two invisible edges', 14, True, 1, (0, 5, 7, 12), 'E'),
        ('adjacent long gaps', 7, False, 1, (0, 3, 6), 'E'),
        ('mixed long gap', 5, True, 1, (0, 1, 2), 'M'),
        ('missing endpoint', 4, False, 3, (1, 3), 'M'),
    ]
    for label, n, cycle, r, marks, kind in cases:
        rows = readings(n, cycle, r)
        seen = {}
        for i in range(n if kind == 'E' else 0, n if kind == 'V' else len(rows[0])):
            code = tuple(rows[z][i] for z in marks)
            name = ('v' + str(i)) if i < n else ('e' + str(i - n))
            if code in seen:
                print('Rejected', label, seen[code], name, code)
                break
            seen[code] = name
        else:
            raise ValueError('false witness accepted: ' + label)


if __name__ == '__main__':
    check()
    controls()
