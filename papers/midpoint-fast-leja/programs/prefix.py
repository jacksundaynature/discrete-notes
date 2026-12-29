"""Exact midpoint selection and continuous upper bounds by log secants."""
from math import prod
from fractions import Fraction

GRID = 2**32
TIES = [3, 5, 7, 11, 13, 15, 23, 25, 27, 45, 47, 49]


def score(x, nodes):
    return prod(abs(x-y) for y in nodes)


def certify(left, right, values, nodes, limit):
    # The desired inequality is factor * score(x) < target.
    factor, target = limit
    pending = [(left, right, values)]
    while pending:
        a, b, (u, v, w) = pending.pop()
        if factor*v >= target:
            raise ValueError("lower threshold contradicted by sample")
        low = min(u, v, w)
        if factor*v**3 < target*low**2:
            continue
        if (b-a) % 8:
            raise ArithmeticError("grid exhausted")
        h = (b-a)//8
        p, q, r, s = [score(a+i*h, nodes) for i in (1, 3, 5, 7)]
        pending.extend([(a, a+4*h, (p, u, q)), (a+4*h, b, (r, w, s))])


def validate(selected, winner, scores):
    if scores[selected][1] != winner:
        raise ValueError("nonmaximal choice")


def run():
    nodes = [0, GRID]
    scores = {}
    ties = []
    gaps = 0
    for n in range(2, 513):
        ordered = sorted(nodes)
        for a, b in zip(ordered, ordered[1:]):
            if (b-a) % 4:
                raise ArithmeticError("quarter grid")
            m = (a+b)//2
            if m not in scores:
                scores[m] = tuple(score(z, nodes) for z in ((a+m)//2, m, (m+b)//2))
        assert len(scores) == n-1
        best = max(row[1] for row in scores.values())
        choices = sorted(z for z, row in scores.items() if row[1] == best)
        if len(choices) > 1:
            assert len(choices) == 2 and sum(choices) == GRID
            assert ordered == [GRID-y for y in reversed(ordered)]
            ties.append(n)
        chosen = choices[0]
        validate(chosen, best, scores)
        if n == 4:
            try:
                validate(GRID//8, best, scores)
            except ValueError as exc:
                print("control rejected:", exc)
            else:
                raise AssertionError("wrong split accepted")
        if n == 9:
            assert [x*16 for x in nodes] == [GRID*i for i in (0,16,8,4,12,2,14,6,15)]
            assert chosen*16 == GRID
            ratio = Fraction(best * 10**(6*n), prod(abs(38258*GRID-10**6*y) for y in nodes))
            print("n=9 witness ratio", ratio)
            assert ratio < Fraction(8153801, 10**7)
            try:
                certify(0, GRID//8, scores[GRID//16], nodes, (8153801, best*10**7))
            except ValueError as exc:
                print("control rejected:", exc)
            else:
                raise AssertionError("false threshold accepted")
        threshold = 8153800 if n == 9 else 8154000
        for a, b in zip(ordered, ordered[1:]):
            certify(a, b, scores[(a+b)//2], nodes, (threshold, best*10**7))
            gaps += 1
        del scores[chosen]
        for m, row in scores.items():
            t = abs(m-chosen)
            # A surviving gap lies wholly to one side of the inserted node.
            # Recover the offset of its quarters from the midpoint's low bit.
            offset = (m & -m)//2
            scores[m] = (row[0]*abs(m-offset-chosen), row[1]*t, row[2]*abs(m+offset-chosen))
        nodes.append(chosen)
    assert ties == TIES and gaps == 130816
    assert Fraction(chosen, GRID) == Fraction(249, 512)
    print("ties", *ties)
    print("last choice", Fraction(chosen, GRID))
    print("strict lower bounds verified, n=2..512, gaps", gaps)


if __name__ == "__main__":
    run()
