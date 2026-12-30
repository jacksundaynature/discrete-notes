"""Enumerate unordered pairs and test modular cuts on the lattice of flats."""
from collections import Counter
from itertools import combinations, combinations_with_replacement

if not __debug__:
    raise SystemExit("Run without optimization.")

class Lattice:
    def __init__(self, extra):
        names = 'A1 B1 C1 A2 B2 C2 D1 E1 F1 D2 E2 F2 R S'.split()
        self.blocks = {s: frozenset([i, i + 14]) for i, s in enumerate(names)}
        self.top = frozenset(range(28))
        rows = ['A1 A2 D1 D2', 'B1 B2 S', 'C1 C2 R', 'E1 E2 S', 'F1 F2 R']
        for group in ['A1 B1 C1', 'A2 B2 C2', 'D1 E1 F1', 'D2 E2 F2']:
            rows.extend(' '.join(pair) for pair in combinations(group.split(), 2))
        if extra:
            rows.append('A1 B2')
        big = [frozenset().union(*(self.blocks[s] for s in row.split())) for row in rows]
        triples = {frozenset(c) for c in combinations(self.top, 3)}
        for plane in big:
            for c in combinations(plane, 3):
                triples.remove(frozenset(c))  # A second occurrence raises KeyError.
        planes = set(big).union(triples)
        lines = [frozenset(c) for c in combinations(self.top, 2)]
        self.flats = [frozenset()] + [frozenset([x]) for x in self.top]
        self.flats += lines + sorted(planes, key=sorted) + [self.top]
        self.rank = {x: min(len(x), 3) for x in self.flats}
        self.rank[self.top] = 4
        self.above = {x: {x, self.top} for x in lines}
        for plane in planes:
            for c in combinations(plane, 2):
                self.above[frozenset(c)].add(plane)
            self.above[plane] = {plane, self.top}

    def join_rank(self, x, y):
        if x <= y or y <= x:
            return max(self.rank[x], self.rank[y])
        if len(x) == len(y) == 2:
            return 3 if len(self.above[x] & self.above[y]) > 1 else 4
        return 4  # Used only on incomparable flats of rank at least two.

    def cut(self, a, b):
        # Close upward and under every modular meet. A point or bottom
        # in the cut precludes the required new independent point.
        members = self.above[a] | self.above[b]
        while True:
            add = set()
            for x, y in combinations(members, 2):
                meet = x & y
                if meet in members:
                    continue
                if self.rank[x] + self.rank[y] == self.rank[meet] + self.join_rank(x, y):
                    if self.rank[meet] < 2:
                        return 0
                    add.update(self.above[meet])
            if add <= members:
                return sum(self.rank[x] == 2 for x in members)
            members.update(add)

    def check_all(self):
        counts = Counter()
        total = 0
        for x, y in combinations_with_replacement(self.flats, 2):
            total += 1
            a, b = self.rank[x], self.rank[y]
            if a < 2 or b == 4 or x <= y:
                counts['modular'] += 1
                continue
            common = x & y
            wanted = a + b - self.join_rank(x, y)
            if self.rank[common] == wanted:
                counts['modular'] += 1
            elif a == 3:
                # Only the two planes and the top belong to the first cut.
                # For disjoint planes, repeat after adjoining a shared point.
                assert b == 3 and wanted == 2 and len(common) <= 1
                for step in range(2 - len(common)):
                    point = 28 + step
                    assert len(x & y) < 2 and point not in (x | y)
                    x = x | {point}
                    y = y | {point}
                assert len(x & y) == wanted
                counts['planes adding %d' % (2 - len(common))] += 1
            else:
                assert a == 2 and not common and wanted == 1
                size = self.cut(x, y)
                assert size in (1, 2, 3)
                counts['ranks 2,%d with %d cut lines' % (b, size)] += 1
        print('Flats:', len(self.flats), 'unordered pairs including repeats:', total)
        for key in sorted(counts):
            print(key, counts[key])
        assert total == sum(counts.values()) == 6186403


def main():
    lattice = Lattice(False)
    assert len(lattice.flats) == 3517
    lattice.check_all()
    bad = Lattice(True)
    assert not bad.cut(bad.blocks['A1'], bad.blocks['B2'])
    print("Control with extra plane A1 B2: forced cut rejected")

main()
