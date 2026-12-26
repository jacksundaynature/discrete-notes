"""Equivalence of binary codes (C2 = a + pi(C1)) by graph isomorphism with colour refinement + backtracking.
Graph: one vertex per codeword, two vertices (j,0),(j,1) per coordinate joined by an edge; a word is adjacent to (j, its bit j).
An isomorphism maps words to words and coordinate pairs to coordinate pairs, possibly swapping the pair = translation."""
import sys
sys.setrecursionlimit(10000)

def graph(words, n):
    W = len(words)
    adj = [set() for _ in range(W + 2 * n)]
    def add(a, b):
        adj[a].add(b); adj[b].add(a)
    for i, w in enumerate(words):
        for j in range(n):
            add(i, W + 2 * j + ((w >> (n - 1 - j)) & 1))
    for j in range(n):
        add(W + 2 * j, W + 2 * j + 1)
    return adj, W

def refine(adj, col):
    n = len(adj)
    while True:
        sig = [(col[v], tuple(sorted(col[u] for u in adj[v]))) for v in range(n)]
        names = {s: i for i, s in enumerate(sorted(set(sig)))}
        new = [names[s] for s in sig]
        if len(set(new)) == len(set(col)):
            return new
        col = new

def joint_refine(adj1, c1, adj2, c2):
    """refine both graphs with a common naming of colour signatures"""
    n = len(adj1)
    while True:
        s1 = [(c1[v], tuple(sorted(c1[u] for u in adj1[v]))) for v in range(n)]
        s2 = [(c2[v], tuple(sorted(c2[u] for u in adj2[v]))) for v in range(n)]
        names = {s: i for i, s in enumerate(sorted(set(s1) | set(s2)))}
        n1 = [names[s] for s in s1]; n2 = [names[s] for s in s2]
        from collections import Counter
        if Counter(n1) != Counter(n2):
            return None
        if len(set(n1)) == len(set(c1)):
            return n1, n2
        c1, c2 = n1, n2

def isomorphic(adj1, c1, adj2, c2):
    r = joint_refine(adj1, c1, adj2, c2)
    if r is None:
        return False
    a, b = r
    if len(set(a)) == len(a):
        return all(sorted(a[u] for u in adj1[v]) == sorted(b[u] for u in adj2[b.index(a[v])]) for v in range(len(a)))
    from collections import Counter
    cnt = Counter(a)
    cell = min((c for c in cnt if cnt[c] > 1), key=lambda c: cnt[c])
    v = next(i for i in range(len(a)) if a[i] == cell)
    mx = max(a) + 1
    a2 = list(a); a2[v] = mx
    for u in [i for i in range(len(b)) if b[i] == cell]:
        b2 = list(b); b2[u] = mx
        if isomorphic(adj1, a2, adj2, b2):
            return True
    return False

def equivalent(words1, words2, n):
    if len(words1) != len(words2):
        return False
    adj1, W = graph(words1, n); adj2, _ = graph(words2, n)
    col = [0] * W + [1] * (2 * n)
    return isomorphic(adj1, col, adj2, col)
