"""Cross-check search files and exact rational bounds for the exponential estimate."""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path


def parse(name):
    answers = {}
    total = 1
    for row in Path(name).read_text().splitlines():
        n, value, cumulative, visited, skipped, *words = row.split()
        k = int(n)
        assert k == len(answers)+1
        total += int(value)
        assert int(cumulative) == total
        assert int(visited)+int(skipped) == factorial(k)
        assert 0 < len(words) <= int(visited)
        winners = [tuple(map(int,w.split(','))) for w in words]
        assert sorted(set(winners)) == winners
        assert all(sorted(w) == list(range(1,k+1)) for w in winners)
        answers[k] = (int(value), winners)
    assert len(answers) == 15
    return answers


first = parse('output/search.txt')
second = parse('output/table.txt')
assert first == second
assert 1+sum(v for v,w in first.values()) == 63220
print('both minima and all ties agree through 15')
# Deleting equality branches would already lose both leaves at size 2.
assert first[2] == (2,[(1,2),(2,1)])
assert first[3][0] == 4 and (2,1,3) in first[3][1]
assert first[12][0] != 3421
print('tie and final-swap controls passed')

def series(x):
    return sum(x**i/factorial(i) for i in range(5))

x = Q(8985,10000)
assert series(x) > Q(100,41)
assert series(Q(9,10)) + Q(1,120)/(1-Q(1,6)) < Q(5,2)
assert (Q(241,200)**2/Q(3,2))**200 < Q(18,100)**3
print('exponential comparisons passed')
