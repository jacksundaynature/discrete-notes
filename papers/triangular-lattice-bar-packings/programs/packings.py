"""Upper bounds (integers only). Reads data/packings.json: bars [direction, first residue] modulo n, where (x,y) -> x + a*y,
so the directions 1, 2, 3 are the steps 1, a, a+1. Checks from the definition that the bars are disjoint and that every
window of k cells is blocked. Then the same for the two bars of Proposition 9, for 2 <= k <= 60. Control: remove one bar."""
import json, os
from fractions import Fraction as F
HERE = os.path.dirname(os.path.abspath(__file__))

def load():
    P = [(p['k'], p['n'], p['a'], [tuple(b) for b in p['bars']]) for p in json.load(open(os.path.join(HERE, '..', 'data', 'packings.json')))]
    return P

def square(k):
    return (k, k*k+1, k-1, [(3, 0), (1, k*k-k+1)])

def covered(k, n, a, bars):
    step = {1: 1, 2: a, 3: a+1}
    return [(x + u*step[d]) % n for d, x in bars for u in range(k)]

def maximal(k, n, a, bars):
    C = covered(k, n, a, bars)
    S = set(C)
    return len(S) == len(C) and all(any((x + u*s) % n in S for u in range(k)) for s in (1, a, a+1) for x in range(n))

if __name__ == '__main__':
    bad = ctl = tot = 0
    for k, n, a, B in load() + [square(k) for k in range(2, 61)]:
        g = maximal(k, n, a, B)
        bad += not g
        if n <= 101 and k <= 6:
            print('packing k %d n %d density %s valid %s' % (k, n, F(k*len(B), n), g))
        for j in range(len(B)):
            tot += 1
            ctl += not maximal(k, n, a, B[:j] + B[j+1:])
    print('packings: invalid %d, controls detected %d of %d' % (bad, ctl, tot))
