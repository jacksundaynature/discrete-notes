"""Exact singleton slopes from neutral vertex weights and pair disagreements."""
from fractions import Fraction as Q
from itertools import combinations


def solve(matrix, rhs):
    rows = [list(map(Q, a)) + [Q(b)] for a, b in zip(matrix, rhs)]
    n = len(rows)
    for k in range(n):
        pivot = next(i for i in range(k, n) if rows[i][k])
        rows[k], rows[pivot] = rows[pivot], rows[k]
        for i in range(k + 1, n):
            if rows[i][k]:
                factor = rows[i][k] / rows[k][k]
                for j in range(k, n + 1):
                    rows[i][j] -= factor * rows[k][j]
    x = [Q(0)] * n
    for i in reversed(range(n)):
        x[i] = (rows[i][-1] - sum(a*b for a, b in zip(rows[i][i+1:n], x[i+1:]))) / rows[i][i]
    return x


def bipartite(m, n):
    return [list(range(m, m+n)) for _ in range(m)] + [list(range(m)) for _ in range(n)]


def slopes(graph, delta, b, c):
    """Return reproductive values and slopes. Each rate is scaled by N."""
    size = len(graph)
    verts = range(size)
    deg = list(map(len, graph))
    edges = [(i, j) for i in verts for j in graph[i]]  # parent, target
    rate = {(i, j): Q(delta, deg[j]) + Q(1-delta, deg[i]) for i, j in edges}
    balance = [[Q(0)] * size for _ in verts]
    for (i, j), r in rate.items():
        balance[j][j] += r
        balance[i][j] -= r
    balance[-1] = [1] * size
    weight = solve(balance, [0] * (size-1) + [1])

    pairs = list(combinations(verts, 2))
    index = {p: k for k, p in enumerate(pairs)}
    order = len(pairs) + size - 1
    mat = [[Q(0)] * order for _ in range(order)]
    rhs = [Q(0)] * order

    def add_pair(row, i, j, value):
        if i != j:
            row[index[min(i, j), max(i, j)]] += value

    def add_linear(row, i, value):
        if i != size-1:
            row[len(pairs)+i] += value

    for (i, j), r in rate.items():
        for k in verts:
            if k != j:
                row = mat[index[min(j, k), max(j, k)]]
                add_pair(row, j, k, r)
                add_pair(row, i, k, -r)
        for k in range(size-1):
            row = mat[len(pairs)+k]
            a = r * (int(j == k) - int(j == size-1))
            add_linear(row, j, a)
            add_linear(row, i, -a)

        # Expand the centered payoff as a linear form.
        for pool, factor in [(graph[j], Q(delta, deg[j])), (verts, Q(1-delta, deg[i]))]:
            for h in pool:
                scale = weight[j] * factor / (2*len(pool))
                for parent, sign in [(i, 1), (h, -1)]:
                    for k in graph[parent] + [parent]:
                        coeff = scale * sign * (-c*deg[parent] if k == parent else b)
                        add_pair(rhs, j, k, coeff)
                        add_pair(rhs, i, k, -coeff)
                        add_linear(rhs, i, coeff)
                        add_linear(rhs, j, -coeff)

    solution = solve(zip(*mat), rhs)
    result = solution[len(pairs):]
    result.append(-sum(result))
    for (i, j), value in zip(pairs, solution):
        result[i] += value
        result[j] += value
    return weight, result


if __name__ == "__main__":
    for d, expected in [(0, Q(-3683933,10530)), (Q(9,10), Q(10734266801,6722844480)), (1, Q(-79,81))]:
        weights, values = slopes(bipartite(2,16), d, 1000, 1)
        print("K(2,16)", d, weights[0], weights[-1], values[0], values[-1], sum(values)/18)
        assert sum(weights) == 1 and sum(values)/18 == expected
    for g in [bipartite(2,3), [[1], [0,2], [1,3], [2]], [[1,2], [0,2], [0,1]], [[1,2,3],[0,2],[0,1],[0]]]:
        print(g, *slopes(g, 1, 1, 0)[1])
