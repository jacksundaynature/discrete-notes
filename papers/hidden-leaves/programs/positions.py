"""Enumerate hidden placements and check the local defense on rank profiles."""
from fractions import Fraction as F
from itertools import product


def posterior():
    # G is good, L is a leaf. Positions in a triple have ordered weights.
    triples = []
    for row in product("GL", repeat=3):
        if row.count("G") >= 2:
            triples.append((row, 27**row.count("G") * 4**row.count("L")))
    tests = 0
    for actions in product("CO-", repeat=3):
        if "-" not in actions:
            continue
        possible = [(row, w) for row, w in triples
                    if all(a != "O" or t == "G" for a, t in zip(actions, row))]
        for i, action in enumerate(actions):
            if action != "-":
                continue
            prob = F(sum(w for row, w in possible if row[i] == "L"),
                     sum(w for row, w in possible))
            assert prob == F(4, 27 + 4*(3-actions.count("O")))
            tests += 1
    print("unseen cuts C, good openings O, available slots -:", tests, "tests")


def defense():
    # Each profile is a triple of child ranks. In this law zero means leaf.
    infinity = float("inf")
    ranks = [0, 1, 2, 3, 4, 5, infinity]
    tests = 0
    for row in product(ranks, repeat=3):
        height = 1 + sorted(row)[1]
        if height == infinity:
            continue
        # A star without grandchildren is known to be a leaf here.
        seen = ["star" if x in (0, infinity) else x for x in row]
        degrees = [3 if x else 0 for x in row]
        inferred = [infinity if t == "star" and k else 0 if t == "star" else t
                    for t, k in zip(seen, degrees)]
        cut = inferred.index(max(inferred))
        assert all(x < height for i, x in enumerate(row) if i != cut)
        tests += 1
    print("ordinary profiles with finite child ranks through 5 or infinity:", tests)
    # A rank-only non-star signal cannot distinguish these permutations.
    examples = [(infinity, 0, 0), (0, infinity, 0), (0, 0, infinity)]
    assert all(1 + sorted(row)[1] == 1 for row in examples)
    assert all(any(row[i] == infinity for i, x in enumerate(row) if i != cut)
               for cut in range(3) for row in [examples[(cut + 1) % 3]])
    print("control: each fixed cut misses a good child in some rank-one profile")


posterior()
defense()
