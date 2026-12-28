"""Small independent checks and rejection tests. Standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod
import sys
if not __debug__:
    sys.exit("enable assertions")


def require_rejection(name, actual, corrupted):
    if actual == corrupted:
        raise RuntimeError(name + " escaped detection")
    print("rejected", name)


def law(p, s):
    weights = {(0, 0): 2}
    for x in (-1, 1):
        weights[x, 0] = p + 1 - s
        if s == 2:
            weights[x, 1] = 1
    return {k: Fraction(w, 2*(p+1)) for k, w in weights.items()}


def residue_test(p, s):
    squares = {n*n % p for n in range(1, p)}
    if p == 2:
        residues = [d for d in range(32) if d % 4 == 1 or d % 16 == 12
                    or d % 32 in (8, 24)]
        squares = {1}
    else:
        residues = range(1, p*p)
    counts = Counter()
    wrong = Counter()
    for d in residues:
        x = 0 if d % p == 0 else (1 if d % (8 if p == 2 else p) in squares else -1)
        for k in (range(p) if s == 2 else [1]):
            counts[x, int(x != 0 and k == 0)] += 1
            wrong[x, int(k == 0)] += 1
    assert {key: Fraction(n, sum(counts.values())) for key, n in counts.items()} == law(p, s)
    if s == 2:
        assert counts != wrong


def check_series(s):
    primes = (2, 3, 5, 7)
    failures = [0, 0]
    tested = 0
    for states in product(*(law(p, s) for p in primes)):
        x = dict(zip(primes, states))
        a = [1]*129
        b = [1]*129
        bad_power = [1]*129
        marks = [p for p in primes if x[p][1]]
        for n in range(1, 129):
            m = n
            for p, (sign, mark) in x.items():
                if m % p == 0:
                    b[n] *= 1-p*mark
                while m % p == 0:
                    a[n] *= sign
                    bad_power[n] *= sign*(1-p*mark)
                    m //= p
            if m > 1:
                a[n] = 0
                bad_power[n] = 0
            b[n] *= a[n]
        # Multiply the partial Dirichlet series by each numerator as a polynomial.
        direct = a.copy()
        for p in marks:
            for n in range(128//p, 0, -1):
                direct[n*p] -= p*x[p][0]*direct[n]
        assert direct == b
        failures[0] += direct != a
        failures[1] += direct != bad_power
        tested += 1
    print("family", s, "assignments", tested, "through n = 128")
    if s == 2:
        for label, num in zip(("missing marks", "repeated factors"), failures):
            require_rejection(label, 0, num)
            print("assignments detecting error", num)


def odd_example(q, periods):
    squares = {j*j % q for j in range(1, q)}
    values = [0 if j==q else 1 if j in squares else -1 for j in range(1, q+1)]
    partial = [sum(values[:i]) for i in range(q+1)]
    assert partial[-1] == 0
    t = periods*q
    value = sum(Fraction(n*values[(n-1)%q], n*n+1) for n in range(1, t+1))
    error = Fraction(max(map(abs, partial)), t+1)
    assert abs(value) > error and (value < 0) == (q == 163)
    print("odd conductor", q, "cutoff", t, "partial maximum", max(map(abs, partial)),
          "floor scaled by 10^8", value*10**8//1)


for s in (1, 2):
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31):
        residue_test(p, s)
    check_series(s)
print("local counts through 31 passed, overlap control rejected")
odd_example(3, 10)
odd_example(163, 1)
q = 2689
assert all(q % i for i in range(2, 52)) and q % 8 == 1
assert all(q % p in {i*i % p for i in range(1, p)} for p in (3, 5, 7, 11))
assert Fraction(5, 3)*prod(Fraction(p-1, p) for p in (2, 3, 5, 7, 11)) < Fraction(193, 540)
print("even example modulus", q*2310)
