"""Exhaustive finite test of the weak inequalities with exact jump partitions."""
from fractions import Fraction
from itertools import product
from math import ceil, floor, gcd

grid = (-18, -12, -9, -8, -6, -3, 0, 3, 6, 8, 9, 12, 18)
scale = 12


def mean(a, b, rounding):
    low, high = sorted((Fraction(a, scale), Fraction(b, scale)))
    if low == high:
        return Fraction(rounding(low))
    cuts = [low] + list(range(floor(low)+1, ceil(high))) + [high]
    return sum((r-l)*rounding((l+r)/2) for l, r in zip(cuts, cuts[1:]))/(high-low)


def check():
    unit = 1
    pairs = list(product(grid, repeat=2))
    for a, b in pairs:
        v = mean(a, b, ceil)
        unit = unit*v.denominator//gcd(unit, v.denominator)
    rows = [(a,b,int(unit*mean(a,b,ceil)),int(unit*mean(a,b,floor)),a == b and a%scale == 0)
            for a, b in pairs]
    feasible = exceptional = omitted = floor_errors = strict = 0
    quarter_strict = quarter_bad = 0
    minimum = 10*unit
    for (a,b,x,f,i), (c,d,y,g,j), (e,h,z,l,k) in product(rows, repeat=3):
        gains = (2*a+2*d+e+h, 2*c+2*h+a+b, 2*e+2*b+c+d)
        total = x+y+z
        if all(t % 3 == 0 and abs(t) <= 12 for t in (a,b,c,d,e,h)):
            quarter_strict += min(gains) > 0
            quarter_bad += total < unit and sum(t > 0 for t in gains) == 2 and min(gains) < 0
        if min(gains) < 0:
            if gains[0] < 0 < min(gains[1:]) and total < unit:
                omitted += 1
            continue
        feasible += 1
        strict += min(gains) > 0
        if i and j and k and a+c+e == 0:
            exceptional += 1
            if total != 0 or any(gains):
                raise AssertionError("bad exception")
            continue
        minimum = min(minimum, total)
        floor_errors += f+g+l < unit
        if total < unit:
            raise AssertionError((a,b,c,d,e,h))
    if minimum != unit or min(exceptional, omitted, floor_errors, strict) <= 0:
        raise AssertionError("control did not distinguish the variants")
    if (quarter_strict, quarter_bad) != (107163, 2442):
        raise AssertionError("quarter grid tallies differ")
    print("endpoint numerators over 12:", *grid)
    print("tested, feasible, strictly feasible:", len(rows)**3, feasible, strict)
    print("quarter grid strict and two-positive counterexamples:", quarter_strict, quarter_bad)
    print("exceptions, minimum outside exceptions:", exceptional, Fraction(minimum,unit))
    print("violations allowing a negative first gain and two positive gains:", omitted)
    print("floor violations among feasible nonexceptions:", floor_errors)


check()
