"""Check cube witnesses by voxel ownership and exposed unit faces."""
from collections import defaultdict
from itertools import product
from math import prod

layers = {
    5: "AAABB AAABB AAABB DDDEE FCCEE",
    6: "AAAABB AAAABB AAAACC AAAACC AAAACC FFFDEE",
    7: "AAAAAAA AAAAAAA AAAAAAA AAAAAAA AAAAAAA BBCDDDD BBEEFFF",
}


def audit(n, rows, cap):
    if len(rows) != n or any(len(row) != n for row in rows):
        return "grid"
    owner = {}
    groups = defaultdict(list)
    for x, y, z in product(range(n), repeat=3):
        label = rows[y][x] if z == 0 else "G"
        owner[x, y, z] = label
        groups[label].append((x, y, z))
    if set(groups) != set("ABCDEFG"):
        return "labels"
    types = set()
    for cells in groups.values():
        shape = tuple(sorted(max(axis)-min(axis)+1 for axis in zip(*cells)))
        if prod(shape) != len(cells):
            return "shape"
        if shape in types:
            return "duplicate"
        types.add(shape)
    area = 0
    for pos, label in owner.items():
        for axis in range(3):
            for step in (-1, 1):
                neighbor = list(pos)
                neighbor[axis] += step
                if owner.get(tuple(neighbor)) != label:
                    area += 1
    return area if area <= cap else "budget"


for n, target in [(5, 228), (6, 318), (7, 424)]:
    rows = layers[n].split()
    repeated = ["ABCD" + "E"*(n-4)] + ["F"*n]*(n-1)
    broken = ["B"+rows[0][1:]] + rows[1:]
    tests = [(rows, target, target), (rows, target-2, "budget"),
             (repeated, 6*7*n*n, "duplicate"), (broken, target, "shape"),
             ([r.replace("F", "E") for r in rows], target, "labels")]
    results = [audit(n, data, cap) for data, cap, expected in tests]
    if results != [expected for data, cap, expected in tests]:
        raise ValueError((n, results))
    print(n, *results)
