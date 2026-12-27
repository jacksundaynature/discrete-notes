"""Sincere drafts and all single-item deletions, with explicit common profiles."""
from itertools import combinations_with_replacement
from audit import arcs, cycle, menu, normalized

# Prefixes in agent order, followed by unused goods in a fixed order.
priorities = {
    "12": "12a 2a 3bc 4bc 5bc",
    "15": "125 c2a5 3a 4b c2b5",
    "23": "12a 23ba 3b 4ca 5ca",
    "21": "12a 21a 3bc 4bc 5bc",
    "34": "12ac 2ac 34bc 4bc 5c",
    "32": "12a 2ab 32b 4c 5c",
    "45": "12ac 2ac 3c 45bc 5bc",
    "43": "12ac 2ac 3bc 43bc 5c",
    "51": "12ab 2a 3cb 4cb 51b",
    "54": "12ac 2ac 3c 4bc 54bc",
}
goods = "12345abcdefgh"


def run(word, profile):
    available = set(profile[0])
    taken = ""
    for picker in word:
        choice = next(g for g in profile[int(picker) - 1] if g in available)
        available.remove(choice)
        taken += choice
    return taken


def defect(word, profile, i, j):
    ranking = profile[int(i) - 1]
    scores = [13 - ranking.index(g) for g in run(word, profile)]
    own = sum(s for k, s in zip(word, scores) if k == i)
    theirs = [s for k, s in zip(word, scores) if k == j]
    return max(sum(theirs) - removed - own for removed in theirs)


def labels(i, j):
    start = cycle.index(i)
    step = 1 if cycle[(start + 1) % 5] == j else -1
    return "".join(cycle[(start + step * t) % 5] for t in range(5))


def covered():
    words = normalized()
    groups = {}
    pairs = set()
    for i, j in arcs:
        mapping = str.maketrans(cycle, labels(i, j))
        groups[i + j] = [w.translate(mapping) for w in words]
    for arc, lists in priorities.items():
        profile = [s + "".join(g for g in goods if g not in s) for s in lists.split()]
        assert len(profile) == 5 and all(sorted(row) == sorted(goods) for row in profile)
        for edge in ("12", arc):
            for w in groups[edge]:
                assert defect(w, profile, *edge) == 1, (arc, w, profile)
        print("12 and", arc, "verified on both groups")
        for w in words:
            for v in groups[arc]:
                for i, j in arcs:
                    perm = str.maketrans(cycle, labels(i, j))
                    pairs.add(tuple(sorted((w.translate(perm), v.translate(perm)))))
    all_words = set().union(*groups.values())
    assert len(all_words) == 300
    assert pairs == set(combinations_with_replacement(sorted(all_words), 2))
    return pairs


if __name__ == "__main__":
    # Item names here are their chronological positions in goods.
    boundary = "1534322511244"
    for ranking, expected in [(goods, 0), ("12345abdcefgh", 1)]:
        profile = [goods, ranking, goods, goods, goods]
        assert run(boundary, profile) == goods
        assert defect(boundary, profile, "2", "1") == expected
        print("Boundary", boundary, "ranking of 2", ranking, "defect 21", expected)

    print("Unordered pairs including repetitions:", len(covered()))
    for (a, first), (b, second) in combinations_with_replacement(
            list(zip(menu, ("12", "15", "23"))), 2):
        if a == b:
            continue
        # These three controls must all give a pair of failures.
        order = labels(*first)
        relative = "".join(cycle[order.index(v)] for v in second)
        rows = priorities[relative].split()
        profile = [rows[order.index(v)] for v in cycle]
        profile = [s + "".join(g for g in goods if g not in s) for s in profile]
        assert defect(a, profile, *first) == defect(b, profile, *second) == 1
        print("Defeated", a, b, *profile, run(a, profile), run(b, profile))

    # Two representatives for triples of rotations of the published order.
    for shifts, high in [("012", "dehabcfg cegabdhf aefbcdgh abcdefgh bacdegfh"),
                         ("013", "dehabcfg ecfabdgh abcdefgh bcgadefh abcdefgh")]:
        profile = [row + "ijklm" for row in high.split()]
        assert all(sorted(r) == list("abcdefghijklm") for r in profile)
        for s in map(int, shifts):
            order = cycle[s:] + cycle[:s]
            word = "3541235211244".translate(str.maketrans(cycle, order))
            assert defect(word, profile, *order[:2]) == 1
            print("Rotations", shifts, word, run(word, profile))
