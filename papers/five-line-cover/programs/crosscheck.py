"""Second enumeration. Use labelled matchings and collinear triples as bit masks."""
from itertools import combinations, product
from collections import Counter


def mask(seq):
    return sum(1 << v for v in seq)


def triples(group):
    return {mask(t) for t in combinations(group, 3)}


vertices = set(range(5))
pairs = list(combinations(range(5), 2))
systems = [(e,) for e in pairs] + [(e, f) for e, f in combinations(pairs, 2) if not set(e) & set(f)]
anchor = ((0, 1), (2, 3))
x, y = 10, 11


def extensions(rows, lines, tests):
    color = {e: 5+i for i, row in enumerate(rows) for e in row}
    for trace in systems:
        attached = [color[e] for e in trace if e in color]
        if len(attached) != len(set(attached)):
            continue
        blocks = [set(e) | ({color[e]} if e in color else set()) for e in trace]
        unused = sorted(vertices - set().union(*blocks))
        for labels in product([None] + [p for p in range(5, 5+len(rows)) if p not in attached],
                              repeat=len(unused)):
            occupied = [p for p in labels if p is not None]
            if len(set(occupied)) < len(occupied):
                continue
            extra = [{v, p} for v, p in zip(unused, labels) if p is not None]
            if any(any(pair <= line for line in lines) for pair in extra):
                continue
            profile = blocks + extra
            forbidden = set().union(*(triples(block | {x}) for block in profile))
            if all(any(t & group == t for t in forbidden) for group in tests):
                yield profile


def check_core(rows):
    size = len(rows)
    marks = set(range(5, 5+size))
    base = vertices | marks
    lines = [marks] + [set(e) | {5+i} for i, row in enumerate(rows) for e in row]
    bad = set().union(*(triples(line) for line in lines))

    def survivors(k):
        return [mask(g) for g in combinations(sorted(base), k) if all(mask(g) & t != t for t in bad)]

    if survivors(6):
        return None
    tests = [m | (1 << x) for m in survivors(5)]
    nodes = list(extensions(rows, lines, tests))
    tests2 = [m | (1 << x) | (1 << y) for m in survivors(4)]

    def join(B, C):
        same = [b for b in B if b in C]
        if len(same) > 1 or (size == 4 and any(len(b) >= 3 for b in same)):
            return False
        options = [None] if same else [None] + list(base - set().union(*B, *C))
        blocked = set().union(*(triples(b | {x}) for b in B), *(triples(c | {y}) for c in C))
        if same:
            blocked.update(triples(same[0] | {x, y}))
        left = [m for m in tests2 if not any(t & m == t for t in blocked)]
        return not left or any(p is not None and all(m & (1 << p) for m in left) for p in options)

    # Two blocks preclude repetition. A single triple has room for only one extra point.
    if any(len(b) < 2 and (size != 4 or len(b[0]) != 3) for b in nodes):
        raise ValueError("possible repetition")
    adj = [0]*len(nodes)
    for i, j in combinations(range(len(nodes)), 2):
        if join(nodes[i], nodes[j]):
            adj[i] |= 1 << j

    def clique(bits):
        if not bits:
            return 0
        u = bits & -bits
        return max(clique(bits-u), 1+clique(bits & adj[u.bit_length()-1]))

    return clique((1 << len(nodes))-1)


def main():
    for size in (4, 5):
        hist = Counter()
        eligible = [r for r in systems if set(r).isdisjoint(anchor)]
        for more in combinations(eligible, size-1):
            if len(set().union(*more)) != sum(map(len, more)):
                continue
            value = check_core((anchor,) + more)
            if value is not None:
                hist[value] += 1
        if not hist or max(hist) >= 6:
            raise ValueError("failed exterior bound")
        print("Marks", size, "anchored cores", sum(hist.values()), "histogram", sorted(hist.items()))


if __name__ == "__main__":
    main()
