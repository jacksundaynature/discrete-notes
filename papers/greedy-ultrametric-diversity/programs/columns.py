"""Independent row calculation by first selected exit, with a graph cross-check."""
from fractions import Fraction as F
from itertools import combinations
from math import factorial
from network import Network


def product(values):
    answer = 1
    for value in values:
        answer *= value
    return answer


def score(n, chosen):
    # A signal from a column stops at its nearest selected prefix, if any.
    a, b, s = (int(x in chosen) for x in "ABS")
    columns = [int(f"C{j}" in chosen) for j in range(1, n+1)]
    exits = [[] for _ in range(n+1)]
    for x in chosen:
        if x.startswith("L"):
            t, i = map(int, x[1:].split("."))
            exits[t].append(i)
        if x.startswith("R"):
            exits[int(x[1:])].append(n)
    count = sum(len(row) for row in exits[1:])
    h, r = F(1, n), F(1, 2*n+1)
    p = (F(1, 2)-r)/(n-1)
    mass = []
    low = F(count + sum(columns))
    for j, selected in enumerate(columns, 1):
        special = (r if j == n else p)*s
        for i in sorted(exits[0]):
            if i >= j:
                special = 2*(r if j == n else p) if i == n else F(1, i)
                break
        if j < n or not selected:
            low += special
        uncovered = (1-selected)*(1-special)
        for row in exits[1:]:
            first = min((i for i in row if i >= j), default=0)
            if first:
                uncovered *= F(first-1, first)
        mass.append(1-uncovered)
    top = 1-(1-b)*product((1-u/2)**2 for u in mass)
    return 2*a+b+s+top+(1-h)*sum(mass)+h*low


def check_all(n):
    graph = Network(n)
    count = 0
    sizes = range(len(graph.leaves)+1) if n == 3 else [n+3]
    for size in sizes:
        for group in combinations(graph.leaves, size):
            chosen = set(group)
            value = score(n, chosen)
            assert graph.scores(graph.mask(group))[0] == value*graph.unit
            count += 1
    print(f"n={n} exact recurrence comparisons={count}")


def check_choices(n):
    taxa = set("ABS")
    taxa.update(f"C{i}" for i in range(1, n+1))
    rows = {f"R{i}" for i in range(1, n+1)}
    taxa.update(rows)
    taxa.update(f"L{t}.{i}" for t in range(n+1)
                for i in range(2, n+1) if i < n or t == 0)
    orders = {frozenset(): 1}
    for step in range(n+3):
        following = {}
        for prefix, ways in orders.items():
            values = {x: score(n, prefix | {x}) for x in taxa-prefix}
            best = max(values.values())
            winners = {x for x in values if values[x] == best}
            want = (set("AB") if step < 2 else {"S"} if step == 2 else rows)
            assert winners == want-prefix
            for x in winners:
                key = prefix | {x}
                following[key] = following.get(key, 0) + ways
        orders = following
    assert orders == {frozenset(rows | set("ABS")): 2*factorial(n)}
    print(f"n={n} greedy orders={sum(orders.values())}")


def check_row_exits():
    graph = Network(3)

    def stems(exits):
        # B saturates the top unit without changing the stems. With row zero
        # empty, adding Cj then gains h + q*(1-u_j) = 1 - q*u_j.
        mask = graph.mask(["B", *exits])
        before = graph.scores(mask)[0]
        result = []
        for j in range(1, 4):
            after = graph.scores(mask | graph.bits[f"C{j}"])[0]
            gain = F(after - before, graph.unit)
            result.append((1 - gain) / F(2, 3))
        return tuple(result)

    prefix = (F(1, 2), F(1, 2), F(0))
    assert stems(["L1.2"]) == prefix
    assert stems(["R1"]) == (F(1, 3),) * 3
    assert stems(["L1.2", "R1"]) == prefix[:2] + (F(1, 3),)
    print("n=3 stem survivals: prefix=(1/2,1/2,0), full=(1/3,1/3,1/3), both=(1/2,1/2,1/3)")


if __name__ == "__main__":
    check_row_exits()
    for size in (3, 4):
        check_all(size)
    for size in range(3, 9):
        check_choices(size)
    # Removing C1 while keeping Cn disproves the putative bound of n.
    witness = {"A", "B", "S", "R1", "C2", "C3"}
    bracket = 1 + 2 + 2*F(5, 28)
    assert bracket > 3
    assert score(3, witness) == 5 + F(2, 3)*(2+F(5, 28)+F(23, 28)/3) + bracket/3
    print(f"control missing C1: bottom bracket={bracket} > 3")
