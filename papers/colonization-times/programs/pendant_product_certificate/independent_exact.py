"""Exact verification from the vertex adjacency matrix and occupied subsets.

Unlike the supplied core-state program, this keeps individual labelled leaves,
allows every vertex as the initial vertex, and advances all connected subsets.
"""
import json
from fractions import Fraction as F
from math import factorial


def check(cs):
    m = len(cs)
    adjacency = [(1 << m)-1-(1 << v) for v in range(m)]
    for v, count in enumerate(cs):
        for _ in range(count):
            leaf = len(adjacency)
            adjacency.append(1 << v)
            adjacency[v] |= 1 << leaf
    n = len(adjacency)
    full = (1 << n)-1
    degree = [bin(a).count('1') for a in adjacency]
    layer = {1 << v: (F(1),) for v in range(n)}
    for size in range(1, n):
        nxt = {}
        for mask, products in layer.items():
            frontier = 0
            rate = F(0)
            for v, adj in enumerate(adjacency):
                if mask >> v & 1:
                    outside = adj & (full ^ mask)
                    frontier |= outside
                    rate += F(bin(outside).count('1'), degree[v])
            include = [F(1)] + [min(products[j] if j < len(products) else rate*products[j-1],
                                      rate*products[j-1])
                                 for j in range(1, len(products)+1)]
            while frontier:
                bit = frontier & -frontier
                frontier -= bit
                after = mask | bit
                if after in nxt:
                    nxt[after] = tuple(map(min, nxt[after], include))
                else:
                    nxt[after] = tuple(include)
        layer = nxt
    P = layer[full]
    N = n-1
    D = m-1+max(cs)
    assert all(P[j]*N**j >= factorial(j) for j in range(1, N+1))
    assert all(P[j]*D**j >= factorial(j) for j in range(1, m))
    q, j = min((P[j]*N**j/factorial(j), j) for j in range(1, N+1))
    return dict(shape=cs, vertices=n, minimum=str(q), j=j)


if __name__ == '__main__':
    with open('certified_witnesses.json') as f:
        todo = json.load(f)['todo']
    results = []
    for cs in todo:
        row = check(cs)
        results.append(row)
        print(json.dumps(row), flush=True)
    print('SHAPES', len(results), 'LOWEST',
          min(F(r['minimum']) for r in results), flush=True)
