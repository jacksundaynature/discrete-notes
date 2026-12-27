"""Enumerate feasible projections, testing closure for each fixed last letter."""
from functools import lru_cache
from itertools import combinations_with_replacement, permutations
from math import factorial

COLORS = range(3)
CHILD = tuple((i, j) for i in COLORS for j in COLORS if i != j)
PARENT = ((0, 1), (0, 2))


@lru_cache(None)
def words(start, child, parent):
    if not child and not parent:
        return {()}
    result = set()
    for external, arcs in enumerate((child, parent)):
        for i, (a, b) in enumerate(arcs):
            if a not in start or (i and arcs[i-1] == (a, b)):
                continue
            after = list(start)
            after[after.index(a)] = b
            left = arcs[:i] + arcs[i+1:]
            args = (child, left) if external else (left, parent)
            for tail in words(tuple(sorted(after)), *args):
                result.add((b,) + tail if external else tail)
    return result


def main():
    cases = feasible = strict = 0
    for size in range(1, 4):
        for start in combinations_with_replacement(COLORS, size):
            for p in range(1, 7):
                for parent in combinations_with_replacement(PARENT, p):
                    for r in range(7-p):
                        for child in combinations_with_replacement(CHILD, r):
                            cases += 1
                            language = words(start, child, parent)
                            if not language:
                                continue
                            feasible += 1
                            for last in {w[-1] for w in language}:
                                num = sum(w[-1] == last for w in language)
                                ones = parent.count((0,1)) - int(last == 1)
                                assert num == factorial(p-1)//(factorial(ones)*factorial(p-1-ones))
                            if len(language) < len(set(permutations(parent))):
                                strict += 1
    assert words((0,), ((1,0),), ((0,1),(0,2))) == {(1,2)}
    print("Common source 0, three colors, bag sizes 1..3, one to six total arcs")
    print("cases", cases, "feasible", feasible, "strict subsets of all permutations", strict)
    print("Every feasible last letter allows every prefix permutation")
    print("Negative control: child 1->0, start 0, parent outputs 12 feasible and 21 impossible")


if __name__ == "__main__":
    main()
