"""Enumerate acyclic n-2 edge sets by merging component labels."""
from itertools import combinations


def forests(n, edges):
    cuts = set()
    for chosen in combinations(edges, n - 2):
        labels = list(range(n))
        for u, v in chosen:
            a, b = labels[u], labels[v]
            if a == b:
                break
            labels = [a if t == b else t for t in labels]
        else:
            boundary = 0
            for index, (u, v) in enumerate(edges):
                if labels[u] != labels[v]:
                    boundary |= 1 << index
            if boundary:
                cuts.add(boundary)
    return cuts
