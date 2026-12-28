"""Second small-range search using reduced reciprocals and ordinary sumsets."""
from fractions import Fraction
from math import isqrt


def verify(a):
    limit = 2000 if a == 14 else 500
    t = isqrt(4*a-1)-2
    todo = set(range(a-t, a))
    ratios = {Fraction(1, a-1)}
    for depth in range(1, 17):
        rows = {}
        for f in ratios:
            for p in range(f.denominator, limit+1, f.denominator):
                rows.setdefault(p, []).append(p*f.numerator//f.denominator)
        for p, children in rows.items():
            reachable = {0}
            for n in range(1, a):
                need = (a-n)*p
                reachable = {v+d for v in reachable for d in children if v+d <= need}
                if not reachable:
                    break
                if n in todo and need in reachable:
                    todo.remove(n)
                    if not todo:
                        return depth
                if n < a-t:
                    for total in reachable:
                        q = need-p-total
                        if 0 < q <= limit:
                            ratios.add(Fraction(p,q))
    raise ValueError((a,todo))


if __name__ == "__main__":
    print("last rounds:", [verify(a) for a in range(4,18)])
