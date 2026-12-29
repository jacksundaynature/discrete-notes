"""Prove bounds using rational sample points and log curvature on each lobe."""
from fractions import Fraction as Q
from math import prod

SCALE = 10**28


def samples():
    yield 0, []
    with open('output/expand.txt') as f:
        next(f)
        next(f)
        for n in range(1,7):
            index, estimate, residual, *coords = next(f).split()
            if int(index) != n:
                raise ValueError('incorrect index')
            yield n, [int(x) for x in coords]


def enclosure(n, nodes):
    if len(nodes) != n+1 or nodes[-1] != 1 or not all(
            a < b for a,b in zip([0]+nodes, nodes)):
        raise ValueError('bad contact list')
    roots = nodes[1:n:2]
    peaks = nodes[::2]
    upper = []
    values = []
    for x in peaks:
        value = 2*x*(1-x*x)**(n%2)*prod((1-x*x/(v*v))**2 for v in roots)
        values.append(value)
        if x == 1:
            upper.append(value)
            continue
        slope = 1/x - 2*x*(n%2)/(1-x*x) + sum(4*x/(x*x-v*v) for v in roots)
        if slope*slope >= 2:
            raise ValueError('slope too large')
        upper.append(value/(1-slope*slope/2))
    return min(values), max(upper)


def check(n, nodes, low, high):
    a,b = enclosure(n, nodes)
    if not low < a <= b < high:
        raise ValueError('invalid interval')


if __name__ == '__main__':
    print('Strict bounds, denominator', SCALE)
    for n, row in samples():
        nodes = [Q(k,10**32) for k in row]+[Q(1)]
        a,b = enclosure(n, nodes)
        low = -((-a*SCALE)//1)-1
        high = (b*SCALE)//1+1
        if high-low > 2:
            raise ValueError('wide interval')
        check(n, nodes, Q(low,SCALE), Q(high,SCALE))
        print(n, low, high)
        for test, left, right in [(nodes, high, high+1), (nodes, low-1, low),
                                  (nodes[:-1]+[Q(99,100)], low, high)]:
            try:
                check(n, test, Q(left,SCALE), Q(right,SCALE))
            except ValueError:
                continue
            raise RuntimeError('invalid control passed')
    print('21 negative controls rejected')
