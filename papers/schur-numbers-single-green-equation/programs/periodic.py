"""periodic colourings: colour of n depends on n mod m, class 0 is green.
R,B sum-free in Z_m; x+y+(k-2)z not green for x,y in G, z in G\\{0}  (z=0 mod m is handled by size)."""
from functools import lru_cache

def find(m, a):              # a = (k-2) mod m
    col = [None] * m
    col[0] = 2
    cls = [set(), set(), {0}]
    def ok(r, c):
        s = cls[c] | {r}
        if c < 2:
            return all((x + r) % m not in s for x in s) and all((r - x) % m not in s for x in s)
        H = s - {0}
        sums = {(x + y) % m for x in s for y in s}
        return not any((t + a * z) % m in s for t in sums for z in H)
    order = list(range(1, m))
    def go(i):
        if i == len(order):
            return True
        r = order[i]
        for c in (2, 0, 1):
            if c == 1 and not cls[0]:
                continue
            if ok(r, c):
                cls[c].add(r); col[r] = c
                if go(i + 1):
                    return True
                cls[c].remove(r)
        return False
    return (tuple(sorted(cls[0])), tuple(sorted(cls[1])), tuple(sorted(cls[2]))) if go(0) else None
