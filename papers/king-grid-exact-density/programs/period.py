"""Direct report-word and rational arithmetic checks."""
from collections import Counter
from fractions import Fraction as F
from itertools import product


def check(ok):
    if not ok:
        raise ValueError("failed check")


def report(state, site):
    if state is None:
        return 0
    if state == site:
        return 2
    return int(max(abs(a-b) for a, b in zip(state, site)) == 1)


def distances(residues):
    tally = Counter()
    for x in range(51):
        sensors = [(x+i, j) for i, j in product(range(-3, 4), repeat=2)
                   if (x+i-16*j) % 51 in residues]
        word = [report((x, 0), s) for s in sensors]
        for a, b in product(range(-2, 3), repeat=2):
            other = (x+a, b) if a or b else None
            tally[sum(w != report(other, s) for w, s in zip(word, sensors))] += 1
    return tally


tile = {0, 1, 5, 7, 9, 11, 14, 17, 18, 21, 24, 26, 28, 30, 34, 35,
        38, 39, 41, 45, 47, 48}
tally = distances(tile)
check(len(tile) == 22 and min(tally) >= 3 and sum(tally.values()) == 1275)
print("distances", sorted(tally.items()))
bad = distances(tile - {0})
check(min(bad) < 3)
print("deleting residue zero fails at distance", min(bad))
D = 26*4*11700000
check(F(523900000, D) == F(31, 72))
old = F(31, 72) + F(1267136, D*6*17)
check(old == F(8028706, 18646875))
check(old < F(31,72)+F(67542540,17*4*D) < F(22,51))
print("previous box bound", old)
print("period density", F(len(tile),51))
