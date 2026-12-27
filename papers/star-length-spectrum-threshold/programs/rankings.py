"""Maximize each signed Borda sum over all feasible observer rankings."""
from functools import lru_cache
from itertools import permutations


def example():
    singles = ["S" + str(i) for i in range(15)]
    blocks = ["0123456", "0123456", "4560123", "3625140"]
    runs = [["T" + i for i in block] for block in blocks]
    return (["C", "A"] + singles * 2 + ["A"] + runs[0] + ["C", "C"]
            + runs[1] + runs[2] + runs[3] + singles[::-1])


def worst(word, observer, target, deleted):
    own = [p for p, name in enumerate(word) if name == observer]
    other = [p for p, name in enumerate(word) if name == target]
    neutral = [p for p, name in enumerate(word) if name not in (observer, target)]
    size = len(word)

    @lru_cache(None)
    def best(i, subset, j):
        score = size - i - bin(subset).count("1") - j
        if not score:
            return 0
        limit = own[i] if i < len(own) else size
        choices = []
        if i < len(own):
            choices.append(best(i + 1, subset, j) - score)
        if j < len(neutral) and neutral[j] < limit:
            choices.append(best(i, subset, j + 1))
        for bit, turn in enumerate(other):
            if turn < limit and not (subset & (1 << bit)):
                value = 0 if turn == deleted else score
                choices.append(value + best(i, subset | (1 << bit), j))
        return max(choices)

    result = best(0, 0, 0)
    best.cache_clear()
    return result


def audit(word):
    defects = {}
    count = 0
    for leaf in sorted(set(word) - {"C"}):
        for i, j in (("C", leaf), (leaf, "C")):
            values = [worst(word, i, j, d) for d, name in enumerate(word) if name == j]
            defects[i, j] = max(values)
            count += len(values)
    assert len(defects) == 46 and count == 144
    return defects


def brute(word, i, j):
    # Item labels equal their positions. Simulate sincere play.
    result = -len(word) ** 2
    for ranking in permutations(range(len(word))):
        left = set(range(len(word)))
        margin = 0
        target = []
        for agent in word:
            item = next(x for x in ranking if x in left) if agent == i else min(left)
            left.remove(item)
            value = len(word) - ranking.index(item)
            if agent == i:
                margin -= value
            if agent == j:
                target.append(value)
        result = max(result, margin + sum(target) - min(target))
    return result


def main():
    for sample in ("CTTCCS", "TTTCSC", "CSTCTST", "CSSTCTC"):
        for i, j in (("C", "T"), ("T", "C")):
            exact = max(worst(sample, i, j, p) for p, name in enumerate(sample) if name == j)
            assert exact == brute(sample, i, j)
    print("Direct sincere-play comparison: 4 small words, both directions passed")
    word = example()
    assert len(word) == 78 and len(set(word)) == 24
    base = audit(word)
    expected = {"A": (-76, 0), "S": (0, 0), "T": (-5, -1)}
    for name in sorted(set(word) - {"C"}):
        assert (base["C", name], base[name, "C"]) == expected[name[0]]
    print("78 turns, 46 arcs, 144 deletions. All pass.")
    for group, pair in expected.items():
        print(group, "centre to leaf, leaf to centre:", *pair)
    for p, q, leaf, defect in [(2, 3, "A", 1), (43, 62, "T0", 18), (64, 78, "S14", 14)]:
        bad = word.copy()
        bad[p-1], bad[q-1] = bad[q-1], bad[p-1]
        failures = {arc: val for arc, val in audit(bad).items() if val > 0}
        assert failures == {(leaf, "C"): defect}
        print("Swap", p, q, "rejected only on", leaf, "to C with defect", defect)


if __name__ == "__main__":
    main()
