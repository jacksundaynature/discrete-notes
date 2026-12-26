"""Proposition 11: the coloring with 6 colors and the start of an order with color 7, for coronas of cycles with 12 to 300 vertices."""
from verify import greedy, valid
W = {6: "121415", 7: "1214156", 9: "121415126", 11: "12141512146"}
START = {12: (6, 6), 13: (6, 7), 14: (7, 7), 15: (6, 9), 16: (7, 9), 17: (6, 11)}
class Corona:
    """distances in the corona of the cycle; vertex v and leaf n + v"""
    def __init__(self, n): self.n = n
    def __getitem__(self, u):
        n = self.n
        class Row:
            def __getitem__(_, v): k = abs(u % n - v % n); return 0 if u == v else min(k, n - k) + (u >= n) + (v >= n)
        return Row()
for n in range(12, 301):
    m = 12 + (n - 12) % 6; w = "".join(W[a] for a in START[m]) + W[6] * ((n - m) // 6); assert len(w) == n
    D = Corona(n); c = {v: int(w[v]) for v in range(n)}; c.update({n + v: 3 if c[v] == 1 else 1 for v in range(n)})
    assert valid(D, c) and max(c.values()) <= 6
    g = greedy(D, [n + v for v in range(n)] + [1, 5, 3, 2, 4, 0, 6]); assert [g[v] for v in (1, 5, 3, 2, 4, 0, 6)] == [2, 2, 3, 4, 5, 6, 7]
print("cycles with 12 to 300 vertices: 6 colors suffice for the corona and the greedy algorithm reaches 7")
bad = dict(c); bad[1] = 5; print("control, a changed color is rejected:", not valid(D, bad))
