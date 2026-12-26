"""colour n by n mod m.  For k>=15, x+y+(k-2)z <= 9k-4 forces z<=9, so only green z in 1..9 matter."""
from sat import solve

def find(m, a):                                  # a = (k-2) mod m
    v = lambda r, c: 3 * r + c + 1
    cl = []
    for r in range(m):
        cl.append([v(r, 0), v(r, 1), v(r, 2)])
    for x in range(m):
        for y in range(x, m):
            for c in (0, 1):
                cl.append(sorted({-v(x, c), -v(y, c), -v((x + y) % m, c)}))
            for z in range(1, 10):
                cl.append(sorted({-v(x, 2), -v(y, 2), -v(z % m, 2), -v((x + y + a * z) % m, 2)}))
    s = solve(3 * m, cl)
    if s is None:
        return None
    return "".join("RBG"[next(c for c in range(3) if v(r, c) in s)] for r in range(m))

if __name__ == "__main__":
    import math
    L = 27720 * 13
    uncovered = set(range(L))
    used = []
    for m in range(5, 61):
        good = {(a + 2) % m: w for a in range(m) if (w := find(m, a))}
        if good:
            print("m=%d k mod m:" % m, {k: w for k, w in sorted(good.items())}, flush=True)
