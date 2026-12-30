"""Binary ranks by pivot elimination. Check subexchanges and the penalty profile."""
from itertools import combinations
from check import axiom, subsets

def rank(columns, subset):
    pivots = {}
    for e in sorted(subset):
        w = columns[e]
        while w:
            j = w.bit_length()-1
            if j not in pivots:
                pivots[j] = w
                break
            w ^= pivots[j]
    return len(pivots)

E = frozenset(range(8))
cols = [1,2,4,8,7,10,9,11]
A = {0,1,2,7}
assert rank(cols,A) == rank(cols,E-A) == 4
print('subexchange and ranks')
for size in (1,2,3):
    for u in subsets({0,1,2},size):
        for v in subsets({4,5,6},size):
            if 0 in u and 4 in v:
                D = (A-u)|v
                ranks = rank(cols,D),rank(cols,E-D)
                print(sorted(u),sorted(v),*ranks)
                assert (ranks == (4,4)) == (size == 3)
D = (A-{0,2})|{4,3}
assert rank(cols,D) == rank(cols,E-D) == 4
print('alternative',sorted(D),sorted(E-D))
cols = [1,2,4,8,14,11,6,1]
values = {s:rank(cols,s) for s in subsets(E,4)}
assert axiom(values)
profile = {}
for t in combinations([2,3,6,7],2):
    D = frozenset(t)|{4,5}
    k = len(D-{0,1,2,3})
    a,b = values[D],values[E-D]
    print(sorted(D),k,a,b)
    profile[k] = max(profile.get(k,0),a+b)
assert profile == {2:7,3:7,4:8}
assert 2*profile[3] < profile[2]+profile[4]
print('Linear interpolation fails as required.')

# A good first exchange can leave only another mark as a partner.
cols = [1, 2, 4, 8, 18, 17, 16, 6, 10, 5]
ground = frozenset(range(10))
initial = frozenset(range(5))
marks = {0, 1, 5, 6}
first = {0, 1, 5, 7, 8}
assert rank(cols, initial) == rank(cols, ground - initial) == 5
assert rank(cols, marks) == 3
assert rank(cols, ground - marks) == 5
for mark in (5, 6):
    assert rank(cols, {0, 1, mark}) == 3
assert rank(cols, first) == rank(cols, ground - first) == 5
print('partner and ranks')
partners = []
for partner in sorted(ground - first):
    trial = (first - {5}) | {partner}
    ranks = rank(cols, trial), rank(cols, ground - trial)
    print(partner, *ranks)
    if ranks == (5, 5):
        partners.append(partner)
assert partners == [6]
solution = {0, 1, 4, 8, 9}
assert rank(cols, solution) == rank(cols, ground - solution) == 5
print('prescribed solution', sorted(solution), sorted(ground - solution))
