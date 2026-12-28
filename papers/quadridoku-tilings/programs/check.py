"""Exhaustive checks for marked regular chord diagrams. Standard Python 3."""
from diagrams import matchings, graph, lifts, accepted


def require(test):
    if not test:
        raise ValueError("failed check")


def controls():
    # Around a covered mark the cyclic subsequence is A P A E P E.
    # Only P meets both other chords. Test both choices of the first label.
    path = [(0, 2), (1, 4), (3, 5)]
    for root, allowed in [(0, {2, 3, 4}), (3, {5, 0, 1})]:
        openings = set()
        for labels in lifts(path, graph(path)):
            openings.add((labels[3] + root) % 6)
        require(openings == allowed)
    print("Exterior openings for initial labels 0 and 3 are {2,3,4} and {5,0,1}.")

    # A hexagon divided into three 2 by 2 blocks of lozenges.
    hexagon = [(0, 5), (1, 8), (2, 7), (3, 10), (4, 9), (6, 11)]
    labels = [0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 0]
    require(accepted(hexagon, labels, 4))
    bad = labels.copy()
    bad[1] = 0
    bad[8] = 3
    require(not accepted(hexagon, bad, 4))
    require(not accepted(hexagon, labels, 3))
    require(not accepted(hexagon, labels[:-1] + [1], 4))
    print("Hexagon accepted. Parallel crossing, wrong degree and broken opposite pair rejected.")

    # Nine short chords admit three colours, but the signs cannot close.
    short = sorted(tuple(sorted((i, (i + 5) % 18))) for i in range(0, 18, 2))
    adj = graph(short)
    require(all(len(row) == 4 for row in adj))
    colors = [next(x for x in pair if x % 2 == 0) // 2 % 3 for pair in short]
    require(all(colors[i] != colors[j] for i, row in enumerate(adj) for j in row))
    require(list(lifts(short, adj)) == [])
    print("Nine short chords pass ordinary three-colouring and fail the direction test.")


def count(k, n):
    total = connected = feasible = assignments = 0
    for pairs in matchings(k, n):
        total += 1
        adj = graph(pairs)
        require(all(len(row) == k for row in adj))
        reached = {0}
        for _ in range(n):
            reached = reached.union(*(adj[i] for i in reached))
        if len(reached) < n:
            continue
        connected += 1
        solutions = list(lifts(pairs, adj))
        require(all(accepted(pairs, labels, k) for labels in solutions))
        require(len(set(solutions)) == len(solutions))
        feasible += bool(solutions)
        assignments += len(solutions)
    return total, connected, feasible, assignments


if __name__ == "__main__":
    controls()
    print("length runs regular connected feasible assignments")
    for k, n, expected in [(3, 4, (1, 1, 0)), (3, 8, (8, 4, 0)),
                           (4, 6, (1, 1, 1)), (4, 7, (4, 4, 3)),
                           (4, 8, (2, 2, 30)), (4, 9, (8, 8, 0)),
                           (4, 10, (17, 12, 15)), (4, 11, (79, 62, 0))]:
        row = count(k, n)
        print(k, n, *row)
        require((row[0], row[1], row[3]) == expected)
    print("All checks passed.")
