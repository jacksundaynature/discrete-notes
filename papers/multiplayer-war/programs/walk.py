"""Exact first-step equations on partitions, and checks from labelled steps."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement as hands, product
from math import prod


def successors(x):
    for i in range(len(x)):
        y = [v-1 for v in x]
        y[i] += len(x)
        yield tuple(y)


def estimate(x):
    if 0 in x:
        return Q(0)
    m = len(x)
    p = prod(x)
    k = p - Q(sum(prod(y) for y in successors(x)), m)
    if k <= 0:
        raise ArithmeticError(x)
    return Q(m*(m-1), 4*m-6) * p / k


def bernoulli(x):
    mass = 0
    for flags in product((0, 1), repeat=len(x)):
        if sum(flags) >= 2:
            mass += prod(1 if flag else v-1 for v, flag in zip(x, flags))
    return Q(mass, prod(x))


def drift(x):
    return estimate(x) - sum(map(estimate, successors(x))) / len(x)


def partitions(total, count, start=1):
    if count == 1:
        yield (total,)
        return
    for a in range(start, total//count + 1):
        for tail in partitions(total-a, count-1, a):
            yield (a,) + tail


def solve(m, total):
    states = list(partitions(total, m))
    index = {x: i for i, x in enumerate(states)}
    n = len(states)
    rows = []
    for i, x in enumerate(states):
        row = [Q(0)] * (n+1)
        row[i] = row[-1] = Q(m)
        for y in successors(x):
            if min(y) > 0:
                row[index[tuple(sorted(y))]] -= 1
        rows.append(row)
    for j in range(n):
        pivot = rows[j][j]
        rows[j] = [z / pivot for z in rows[j]]
        for i in range(n):
            if i != j and rows[i][j]:
                factor = rows[i][j]
                rows[i] = [a - factor*b for a,b in zip(rows[i], rows[j])]
    return dict(zip(states, (r[-1] for r in rows)))


def require(ok, witness):
    if not ok:
        raise ValueError(witness)


for m in range(3, 9):
    count = 0
    cm = Q(m*(m-1), 4*m-6)
    for total in range(m, m+13):
        times = solve(m, total)
        for x, t in times.items():
            count += 1
            require(t == 1 + sum(times.get(tuple(sorted(y)), 0)
                                 for y in successors(x))/Q(m), x)
            f = estimate(x)
            q = bernoulli(x)
            require(q*f == cm and x[0] <= t <= x[0]*x[1], x)
            require(Q(1, 2*m-1) <= t*q <= 19*m, x)
            if m == 3:
                require(t == f, x)
            if m == 4:
                require(5*f/8 <= t <= 11*f/6, x)
            if x in [(2,2,2,2), (1,2,2,2)]:
                print(x, "E", t, "f*", f, "drift", drift(x))
    print("players", m, "states", count)

grid = list(hands(range(1, 11), 4))
for x in grid:
    require(Q(6,11) <= drift(x) < Q(8,5), x)
print("four-player drift grid", len(grid))
for x in [(1,1,30,30), (2,2,30,30), (1,102,102,102)]:
    print(x, drift(x))


def reject(label, claim):
    if claim:
        raise ValueError("undetected control: " + label)
    print("rejected", label)


balanced = (2,)*4
single = (1,2,2,2)
reject("E(2,2,2,2) = 9/4", solve(4, 8)[balanced] == Q(9,4))
reject("E always <= f*", solve(4, 8)[balanced] <= estimate(balanced))
reject("E always >= f*", solve(4, 7)[single] >= estimate(single))
reject("drift >= 63/110", drift(balanced) >= Q(63,110))
reject("drift <= 3/2", drift((1,102,102,102)) <= Q(3,2))
