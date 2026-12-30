"""Independent ten-vertex test from literal prices and active cut equations."""
from fractions import Fraction
from itertools import combinations, combinations_with_replacement


def check(ok, why):
    if not ok:
        raise ArithmeticError(why)


def solve(rows, size):
    rows = [list(map(Fraction, row)) for row in rows]
    for j in range(size):
        pivot = next(i for i in range(j, len(rows)) if rows[i][j])
        rows[pivot], rows[j] = rows[j], rows[pivot]
        a = rows[j][j]
        rows[j] = [x/a for x in rows[j]]
        for i, row in enumerate(rows):
            if i != j:
                rows[i] = [x-row[j]*y for x, y in zip(row, rows[j])]
    check(all(not any(row) for row in rows[size:]), "inconsistent")
    return [row[-1] for row in rows[:size]]


def run():
    vertices = 'ABCabcDEGF'
    prices = {frozenset(e): 48 for e in combinations(vertices, 2)}
    groups = {25: 'CF', 26: 'AG BD DC', 27: 'AC BC DE', 28: 'AB Fc', 29: 'Ga',
              32: 'cE Eb', 33: 'ac bc', 34: 'ab'}
    for value, names in groups.items():
        for name in names.split():
            prices[frozenset(name)] = value
    support = [e for e in prices if prices[e] < 48 and e not in (set('DC'), set('Ec'))]
    incidence = [[int(v in e) for e in support] for v in vertices]
    weights = solve([[row[j] for row in incidence]+[prices[e]] for j, e in enumerate(support)], 10)
    check(min(weights) == 12 and 2*sum(weights) == 284, "potentials")
    for e, c in prices.items():
        check(c >= sum(weights[vertices.index(v)] for v in e), "edge bound")
    # At optimum every internal path vertex needs both incident edges at capacity.
    equations = [row + [2] for row in incidence]
    for j, e in enumerate(support):
        if e & set('DEGF'):
            equations.append([int(i == j) for i in range(len(support))] + [1])
    x = solve(equations, len(support))
    check(sorted(x) == [Fraction(1, 2)]*6 + [1]*7, "primal")
    check(sum(a*prices[e] for a, e in zip(x, support)) == 284, "objective")
    cuts = [set(s) for i in range(1, 10) for s in combinations(vertices[1:], i)]
    check(all(sum(a for a, e in zip(x, support) if len(e & s) == 1) >= 2 for s in cuts), "cut")
    print("Rank 13, primal = dual = 284, all 511 cuts feasible")
    # One excess degree costs at least 12. Enumerate even disconnected
    # degree-two multigraphs within budget before imposing any other cuts.
    budget = 286
    check(2*sum(weights)+min(weights) > budget, "excess degree")
    slack = {e: c-sum(weights[vertices.index(v)] for v in e) for e, c in prices.items()}
    candidates = []

    def visit(remaining, degrees, chosen, room):
        if not remaining:
            candidates.append(chosen)
            return
        v, tail = remaining[0], remaining[1:]
        options = [u for u in tail if degrees[u] and slack[frozenset((u,v))] <= room]
        for ends in combinations_with_replacement(options, degrees[v]):
            if any(ends.count(u) > degrees[u] for u in ends):
                continue
            extra = [frozenset((v,u)) for u in ends]
            cost = sum(slack[e] for e in extra)
            if cost <= room:
                rest = {u: degrees[u]-ends.count(u) for u in tail}
                visit(tail, rest, chosen+extra, room-cost)

    visit(vertices, dict.fromkeys(vertices, 2), [], budget-2*sum(weights))
    valid = [z for z in candidates if all(sum(len(e & s) == 1 for e in z) >= 2 for s in cuts)]
    target = 'AB BD DC CF Fc cE Eb ba aG GA'.split()
    check(len(valid) == 1 and set(valid[0]) == set(map(frozenset, target)), "IP")
    check(sum(prices[e] for e in valid[0]) == 286, "IP cost")
    print("Cost <= 286: degree-two multigraphs", len(candidates), "feasible", len(valid))
    check(any(len(set(z)) < len(z) for z in candidates), "parallel-edge control")
    print("Disconnected candidates with parallel edges rejected by cuts")


if __name__ == '__main__':
    run()
