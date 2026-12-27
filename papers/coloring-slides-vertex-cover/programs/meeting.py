"""Independent layer search with sorted words and matching, no A* heuristic."""
from itertools import combinations


def instance(m):
    hubs = "2012"
    leaves = 4*m + 2
    bags = ["2"*m, "0"*m, "1"*m]
    bags += ["".join(c*leaves for c in "012" if c != h) for h in hubs]
    start = (hubs, *bags)
    sides = [(0,1), (1,2), (2,3), (0,), (1,), (2,), (3,)]
    # At most two private slides under the witness cap. Endpoints with
    # two changed leaves exchange their colors, since bulk and hubs are fixed.
    base = (hubs, "1"*m, "2"*m, "0"*m, *bags[3:])
    targets = {base}
    for i, j in combinations(range(4), 2):
        for a in set(base[4+i]):
            for b in set(base[4+j]):
                if a == b or a == hubs[j] or b == hubs[i]:
                    continue
                end = list(base)
                end[4+i] = "".join(sorted(end[4+i].replace(a, b, 1)))
                end[4+j] = "".join(sorted(end[4+j].replace(b, a, 1)))
                targets.add(tuple(end))

    def ball(origins, radius):
        seen = dict.fromkeys(origins, 0)
        layer = set(origins)
        for depth in range(1, radius + 1):
            nxt = set()
            for x in layer:
                for i, side in enumerate(sides, 1):
                    for h in side:
                        for c in set(x[i]):
                            if c == x[0][h]:
                                continue
                            y = list(x)
                            y[0] = x[0][:h] + c + x[0][h+1:]
                            y[i] = "".join(sorted(x[i].replace(c, x[0][h], 1)))
                            z = tuple(y)
                            if z not in seen:
                                seen[z] = depth
                                nxt.add(z)
            layer = nxt
        return seen

    left = ball([start], 2*m)
    right = ball(targets, 2*m+1)
    meeting = left.keys() & right.keys()
    cost = min(left[x]+right[x] for x in meeting)
    assert cost == 4*m+1
    print("m", m, "targets", len(targets), "ball sizes", len(left), len(right),
          "minimum via intersection", cost, "budget", 4*m, "fails")


for size in (1, 2):
    instance(size)
