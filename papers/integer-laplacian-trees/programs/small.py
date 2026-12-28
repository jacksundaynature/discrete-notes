"""Exact branch search. A row p contains possible child labels under p."""
from math import gcd, isqrt


def check(a):
    B = a - 1
    t = isqrt(4*a - 1) - 2
    limit = 2000 if a == 14 else 500
    todo = set(range(a-t, a))
    rows = {}

    def add(p, d):
        factor = gcd(p, d)
        p, d = p // factor, d // factor
        for k in range(1, limit // p + 1):
            rows.setdefault(k*p, set()).add(k*d)

    add(B, 1)
    for step in range(1, 17):
        new = set()
        for p, labels in sorted(rows.items()):
            # Subtract the minimum to keep bit positions small.
            base = min(labels)
            shifts = [d-base for d in labels]
            bits = 1
            for s in range(1, B+1):
                if (a-s)*p < s*base:
                    break
                following = 0
                for delta in shifts:
                    following |= bits << delta
                bits = following
                need = (a-s)*p - s*base
                if s in todo and (bits >> need) & 1:
                    todo.remove(s)
                    if not todo:
                        return step
                if s <= B-t:
                    top = need-p
                    # Every child is congruent to -p modulo a.
                    assert all((p+d) % a == 0 for d in labels)
                    for parent in range(a-p%a, min(top, limit)+1, a):
                        if (bits >> (top-parent)) & 1:
                            new.add((parent, p))
        for parent, p in new:
            add(parent, p)
    raise ValueError((a, todo))


if __name__ == "__main__":
    count = 0
    for a in range(4, 18):
        t = isqrt(4*a-1)-2
        print(a, t, check(a))
        count += t
    print("pairs checked:", count)
