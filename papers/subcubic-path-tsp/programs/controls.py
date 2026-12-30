"""Recompute the four small examples by inclusion-exclusion and edge masks."""
from itertools import product


def distances_by_length(labels, edges):
    # Sum counts of walks avoiding each forbidden subset with alternating signs.
    size = len(labels)
    total = [0] * (2 * size)
    for mask in range(1 << (size - 2)):
        allowed = {a for i, a in enumerate(labels[2:]) if mask >> i & 1 == 0}
        allowed.update("st")
        arcs = [(i, j) for i, j in edges if i in allowed and j in allowed]
        counts = dict.fromkeys(allowed, 0)
        counts["s"] = 1
        sign = (-1) ** (size - len(allowed))
        for length in range(len(total)):
            total[length] += sign * counts["t"]
            nxt = dict.fromkeys(allowed, 0)
            for i, j in arcs:
                nxt[i] += counts[j]
                nxt[j] += counts[i]
            counts = nxt
    return next(i for i, number in enumerate(total) if number)


def covers(labels, edges, left, right):
    # Project off the gadgets. An odd edge set at s,t and even elsewhere
    # determines the gadget edges uniquely for each pair of singleton choices.
    incident = {v: 0 for v in labels}
    for i, (a, b) in enumerate(edges):
        incident[a] |= 1 << i
        incident[b] |= 1 << i
    choices = list(product(left, right))
    best = dict.fromkeys(choices, 2*len(labels))
    for mask in range(1 << len(edges)):
        if any(bin(mask & incident[v]).count("1") % 2 != (v in "st")
               for v in labels):
            continue
        for a, b in choices:
            # Contract the two subdivision paths when used. Otherwise
            # each omitted path leaves one extra isolate.
            parent = {z: z for z in labels + "uv"}

            def root(i):
                while i != parent[i]:
                    i = parent[i]
                return i

            def join(i, j):
                parent[root(i)] = root(j)

            join("u", "v")
            extra = 0
            for i, (x, y) in enumerate(edges):
                if mask >> i & 1:
                    if {x,y} == {"s",a}:
                        join("u", a)
                    elif {x,y} == {"t",b}:
                        join("v", b)
                    else:
                        join(x, y)
            for i, j, z in [("s",a,"u"), ("t",b,"v")]:
                if mask & incident[i] & incident[j]:
                    extra += 1
                else:
                    join(i, z)
            groups = [root(i) for i in parent]
            value = extra - 2 + sum(min(2, groups.count(i)) for i in set(groups))
            best[a,b] = min(best[a,b], value)
    return list(best.values())


def test(name, labels, encoded, left, right, expected_length, expected_r):
    edges = encoded.split()
    assert set("".join(edges)) == set(labels)
    assert len(edges) == len({frozenset(edge) for edge in edges})
    length = distances_by_length(labels, edges)
    values = covers(labels, edges, left, right)
    assert length == expected_length and values == expected_r
    print(name, length, values)


if __name__ == "__main__":
    test("K2,3", "stabc", "sa sb sc ta tb tc", "abc", "abc", 6, [2]*9)
    test("K3,3", "stwabc", "sa sb sc ta tb tc wa wb wc", "abc", "abc", 6, [1]*9)
    test("Appendix A", "stxyzZabcABC", "sa sb sc ax bx xz zZ zy yA yB At Bt tC CZ cZ",
         "abc", "ABC", 14, [3]*8+[5])
    test("Mixed", "stabcdefghi", "sa ta sb tc bc cd db se tf eg eh fg fh gi ih",
         "abe", "acf", 12, [3,2,2,2,3,2,2,2,4])
