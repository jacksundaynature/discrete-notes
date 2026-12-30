"""Exact checks for the kernel estimates and deliberately bad bounds."""
from fractions import Fraction as Q


def check(label, condition):
    if not condition:
        raise ArithmeticError(label)
    print("PASS", label)


# pi > 31/10 by the inscribed regular dodecagon, pi < 22/7.
check("polygon lower bound", (2 - (Q(31, 60))**2)**2 > 3)
check("first sine interval", Q(18, 5) - Q(31, 10) <= Q(1, 2))
check("sine integral at 8/5", Q(8, 5) - Q(8, 5)**3 / 18 > Q(4, 3))
check("sine integral at 2 pi", Q(31, 20) - Q(5, 31) > Q(4, 3))
check("slope at u=2", -Q(3, 8) + Q(13, 48) < 0)
check("energy for d >= 4", 2 * (Q(3, 8)**2 + Q(7, 9)**2 / 7) < Q(49, 100))
check("energy for d = 2", 2 * (Q(17, 16)*Q(9, 40)**2 + Q(19, 18)**2/4)**2 < Q(47, 100)**2)
check("cost for d >= 4", Q(7, 10)**8 * Q(2, 3)**4 * Q(4, 3)**8 * 8 < 1)
factor = Q(47, 100)**8 * Q(2, 3)**4 * Q(16, 9)**8
check("cost for d = 2", factor * 192 / Q(31, 10)**2 < 1)
check("control: weaker gamma bound fails", factor * 3 * Q(31, 10) * Q(5, 4)**4 > 1)
check("control: truncating Si after the cubic at 1.5 is insufficient",
      Q(3, 2) - Q(3, 2)**3 / 18 < Q(4, 3))
