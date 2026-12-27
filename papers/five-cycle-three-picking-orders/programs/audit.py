"""Exact single-edge maxima for 13 turns. Run with Python 3.9 or later."""
from functools import lru_cache
from itertools import permutations

cycle = "12345"
arcs = [(v, cycle[(k + step) % 5]) for k, v in enumerate(cycle)
        for step in (1, -1)]
menu = ("1532432511424", "1243524511533", "1243514322535")


def walk(word, i, j):
    last = word.rindex(j)
    height = 0
    heights = []
    for turn, picker in enumerate(word):
        height += int(picker == j and turn != last) - int(picker == i)
        heights.append(height)
    return sum(h if word[t] in (i, j) else max(heights[t:])
               for t, h in enumerate(heights))


def subset(word, i, j):
    # Rank goods from best to worst. The state is the set already ranked.
    size = len(word)
    required = []
    earlier = 0
    for t, picker in enumerate(word):
        required.append(earlier)
        if picker == i:
            earlier |= 1 << t

    def best(deleted):
        @lru_cache(None)
        def visit(mask):
            score = size - bin(mask).count("1")
            if not score:
                return 0
            values = []
            for t, picker in enumerate(word):
                if mask & (1 << t) or required[t] & ~mask:
                    continue
                weight = int(picker == j and t != deleted) - int(picker == i)
                values.append(weight * score + visit(mask | (1 << t)))
            return max(values)
        result = visit(0)
        visit.cache_clear()
        return result

    return max(best(t) for t, picker in enumerate(word) if picker == j)


def normalized():
    survivors = []
    tested = 0
    for prefix in sorted(set(permutations("12233455"))):
        if prefix.index("2") < prefix.index("1"):
            continue
        for tail in ("244", "424", "442"):
            word = "".join(prefix) + "11" + tail
            tested += 1
            if walk(word, "1", "2") == 1 and all(
                    walk(word, i, j) <= 0 for i, j in arcs[1:]):
                survivors.append(word)
    assert tested == 5040
    return survivors


if __name__ == "__main__":
    print("Arcs", *(i + j for i, j in arcs))
    for w in menu + ("3541235211244", "1552433211424", "1254332511424"):
        row = [walk(w, i, j) for i, j in arcs]
        assert row == [subset(w, i, j) for i, j in arcs]
        print(w, *row)
    assert walk("1552433211424", "3", "4") == 4
    assert walk("1254332511424", "3", "4") == 3
    strict = normalized()
    assert len(strict) == 30
    print("Normalized survivors among 5040 candidates:", len(strict))
    for w in strict:
        assert sorted(w[:5]) == list(cycle)
        assert sorted(w[5:8]) == list("235") and w[5:8].index("3") < w[5:8].index("2")
        assert w.index("5") < w.index("2")
        assert subset(w, "1", "2") == 1
        assert all(subset(w, i, j) <= 0 for i, j in arcs[1:])
        print(w)
    for w, order in zip(menu, ("12345", "15432", "23451")):
        assert w.translate(str.maketrans(order, cycle)) in strict
