"""Exact lattice checks and floating-point diagnostics for the two leading terms."""
from itertools import combinations_with_replacement
from math import hypot
from collections import Counter


def require(ok, message):
    if not ok:
        raise ArithmeticError(message)


def counts(d, b, c, end):
    # b half frequencies, c quarter frequencies, remaining frequencies zero.
    # (1-z^4) F' = ((1+2h)(1+z^2)+(1-4c)z+z^3) F, h=d-2b-c.
    h = d - 2*b - c
    a = [1]
    for n in range(end):
        value = (1+2*h)*a[n]
        if n >= 1:
            value += (1-4*c)*a[n-1]
        if n >= 2:
            value += (1+2*h)*a[n-2]
        if n >= 3:
            value += (n-2)*a[n-3]
        q, rem = divmod(value, n+1)
        require(rem == 0, "noninteger coefficient")
        a.append(q)
    return a


def lattice(d, radius, prefix=()):
    if not d:
        yield prefix
        return
    for x in range(-radius, radius+1):
        yield from lattice(d-1, radius-abs(x), prefix+(x,))


def exact():
    tests = 0
    for d in range(1, 6):
        for m in range(7):
            points = list(lattice(d, m))
            require(len(points) == counts(d, 0, 0, m)[m], "wrong ball size")
            for freq in combinations_with_replacement(range(3), d):
                residues = Counter(sum(x*y for x, y in zip(p, freq)) % 4 for p in points)
                require(residues[1] == residues[3], "imaginary part")
                require(residues[0]-residues[2] == counts(d, freq.count(2), freq.count(1), m)[m],
                        "character sum mismatch")
                tests += 1
    print("Exact ball character sums: d=1..5, M=0..6, sorted quarter-grid representatives:", tests)


def diagnostics():
    for d in (16, 36, 64, 100, 144):
        end = round(d**1.5)
        size = counts(d, 0, 0, end)
        largest = 0
        energy = 0
        for b, c in ((0, 0), (0, 1), (0, d//2), (0, d), (1, 0),
                     (d//2, 0), (d-1, 0), (d-1, 1), (d, 0)):
            values = counts(d, b, c, end)
            total = 0
            for m in range(1, end+1):
                r = m/(hypot(d, m)+d)
                u = 4*r/(1-r)**2
                amp = (1-r)/(1+r)
                center = (1+u)**(-b)*(1+u/2)**(-c)
                opposite = (1+u)**(-(d-b-c))*(1+u/2)**(-c)
                err = values[m]/size[m] - center - (-1)**m*amp*opposite
                total += err**2
                largest = max(largest, d*r*abs(err))
            energy = max(energy, total)
        print(f"d={d}, M=1..{end}, 9 samples: max dr*abs(error)={largest:.6f}, max sum(error^2)={energy:.6f}")
        require(largest < 1 and energy < 2, "diagnostic threshold exceeded")


def controls():
    d, m = 128, 3
    n = counts(d, 0, 0, m)[m]
    parity = counts(d, d, 0, m)[m]/n
    r = m/(hypot(d, m)+d)
    a = (1-r)/(1+r)
    require(abs(parity - a) > 1.8, "missing parity sign escaped")
    require(abs(parity) > 0.9, "missing second term escaped")
    shell = sum(1 for p in lattice(3, 4) if sum(map(abs, p)) == 4)
    require(shell != counts(3, 0, 0, 4)[4], "missing cumulative factor escaped")
    print("Rejected: wrong parity sign, omitted parity term, shell replacing ball.")


exact()
diagnostics()
controls()
