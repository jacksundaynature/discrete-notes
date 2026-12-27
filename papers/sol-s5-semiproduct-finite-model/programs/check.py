"""Exhaustive finite illustrations of the frame and witness arguments."""

from itertools import permutations, product


def require(condition, message):
    if not condition:
        raise ValueError(message)


def frame_condition(rows):
    return all(rows[y] <= rows[z] or rows[z] | {z} <= rows[y]
               for successors in rows for y in successors for z in successors)


def validates_as(rows):
    """Evaluate both boxed disjuncts for every valuation of p and q."""
    worlds = range(len(rows))
    subsets = [{x for x in worlds if bits[x]} for bits in product((0, 1), repeat=len(rows))]
    boxes = {frozenset(p): {x for x in worlds if rows[x] <= p} for p in subsets}
    for p, q in product(subsets, repeat=2):
        box_p = boxes[frozenset(p)]
        box_q = boxes[frozenset(q)]
        for successors in rows:
            if successors & (box_p - box_q) and successors & (box_q - (p & box_p)):
                return False
    return True


def rooted_frames(n):
    # In a transitive irreflexive rooted frame no edge can enter the root.
    arcs = list(permutations(range(1, n), 2))
    for bits in product((0, 1), repeat=len(arcs)):
        rows = [set(range(1, n))] + [set() for _ in range(n - 1)]
        for (x, y), bit in zip(arcs, bits):
            if bit:
                rows[x].add(y)
        if all(rows[y] <= row for row in rows for y in row):
            yield rows


def signatures(rows, cells, val):
    horizontal = {(x, i): [(y, i) for y in sorted(rows[x]) if (y, i) in cells]
                  for x, i in cells}
    vertical = {c: sorted(d for d in cells if d[0] == c[0]) for c in cells}
    colours = {c: val[c] for c in cells}
    types = [colours]
    for _ in range(2):
        colours = {c: (val[c], frozenset(colours[d] for d in horizontal[c]),
                       frozenset(colours[d] for d in vertical[c])) for c in cells}
        types.append(colours)
    return types


def verify(rows, keep, val, original, depth):
    worlds = {x for x, i in keep}
    require((0, 0) in keep, "lost root")
    require(all((y, i) in keep for x, i in keep for y in rows[x] & worlds),
            "missing inherited cell")
    restricted = signatures(rows, keep, val)
    for level in range(depth + 1):
        require(all(restricted[level][c] == original[level][c] for c in keep),
                "changed modal type")


def representatives(candidates, colours):
    chosen = {}
    for c in candidates:
        chosen.setdefault(colours[c], c)
    return set(chosen.values())


def select(rows, rank, domains, colours, requests, inherited):
    if not requests:
        return set()
    alpha = max(rank[x] for x, i in requests)
    top = {(x, i) for x, i in requests if rank[x] == alpha}
    lower = requests - top
    for x in sorted({x for x, i in top}):
        require(inherited <= domains[x], "unavailable individual")
        top.update((x, i) for i in inherited)
        top.update(representatives([(x, i) for i in sorted(domains[x])], colours))
    required = {i for x, i in top}
    for x, i in top:
        candidates = [(y, i) for y in sorted(rows[x])]
        lower.update(representatives(candidates, colours))
    return top | select(rows, rank, domains, colours, lower, required)


def cut_selection(rows, rank, domains, val, cut):
    keep = set()
    floor = -1
    for x in sorted(range(len(rows)), key=rank.get, reverse=True):
        if rank[x] < cut:
            continue
        keep.update(representatives([(x, i) for i in sorted(domains[x])], val))
        keep.update({(x, i) for y, i in keep if x in rows[y]})
        for world, i in keep:
            if world != x:
                continue
            for colour in (0, 1):
                possible = [rank[y] for y in rows[x] if val[y, i] == colour]
                if possible and max(possible) < cut:
                    floor = max(floor, max(possible))
    keep.update(c for c in val if rank[c[0]] <= floor)
    return keep


def enumerate_models(n):
    frames = layered = assignments = selections = cuts = 0
    for rows in rooted_frames(n):
        frames += 1
        levels = sorted({frozenset(row) for row in rows}, key=len)
        rank = {x: levels.index(rows[x]) for x in range(n)}
        ordered = all(rows[x] == {y for y in range(n) if rank[y] < rank[x]}
                      for x in range(n))
        require(validates_as(rows) == frame_condition(rows) == ordered,
                "frame characterizations disagree")
        if not ordered:
            continue
        layered += 1
        for flags in product((0, 1), repeat=n):
            domains = [set(range(1 + bit)) for bit in flags]
            if any(not domains[x] <= domains[y] for x in range(n) for y in rows[x]):
                continue
            assignments += 1
            cells = sorted((x, i) for x in range(n) for i in domains[x])
            for bits in product((0, 1), repeat=len(cells)):
                val = dict(zip(cells, bits))
                original = signatures(rows, cells, val)
                keep = select(rows, rank, domains, original[1], {(0, 0)}, set())
                verify(rows, keep, val, original, 2)
                selections += 1
                for cut in range(1, len(levels)):
                    keep = cut_selection(rows, rank, domains, val, cut)
                    verify(rows, keep, val, original, 1)
                    cuts += 1
    return frames, layered, assignments, selections, cuts


if __name__ == "__main__":
    print("worlds rooted_GL rooted_SOL domains recursive_depth_2 cuts_depth_1")
    results = [enumerate_models(n) for n in range(1, 5)]
    for size, counts in enumerate(results, 1):
        print(size, *counts)
    print("total", *(sum(column) for column in zip(*results)))
    print("All frame, root, expansion and type checks passed.")
