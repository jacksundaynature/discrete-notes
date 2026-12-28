"""Finite identities used in the covering and simultaneous sieve."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, lcm, prod


def cover():
    for K in (3, 5, 7):
        for length in (2, 3, 4):
            qs = [p for p in [5,7,11,13,17,19,23,29,31] if p > K]
            for excluded in qs:
                pool = [p for p in qs if p != excluded]
                M = prod(pool)
                b = sum(-i*(M//q)*pow(M//q,-1,q)
                        for i,q in enumerate(pool[:length],1)) % M
                e = length+1
                while gcd(b+e, M) > 1:
                    e += 1
                a = (b+e)*pow(2,-1,M) % M
                assert gcd(a,M) == 1
                assert all(gcd(2*a-e+i,M) > 1 for i in range(1,e))
                assert gcd(2*a,2*M) != 1
    print("CRT covers and first free endpoint verified for 3 cutoffs, 3 lengths and all single exclusions")
    print("Control rejected: coprimality after adjoining 2")
    for qs in [(5,7,11), (7,11,13), (11,13,17)]:
        M = prod(qs)
        total = sum(gcd(b+i,M) == 1 for b in range(M) for i in range(1,22))
        assert total == 21*prod(q-1 for q in qs)
        print("average uncovered out of 21", qs, F(total,M))


def sieve():
    # Three roots 0, i/2, l/2, shifted and scaled by the progression.
    for q in [11,13,17,19,23]:
        for i,l in combinations(range(1, 2*q+1),2):
            roots = [z for z in range(q)
                     if (30*z+1)*(60*z+2-i)*(60*z+2-l) % q == 0]
            assert (len(roots) == 3) == (i*l*(l-i) % q != 0)
    print("Control rejected: three roots even when shifts collide")
    for lower, R in product([5,7,11,13],[25,55,90]):
        qs = [q for q in range(lower+1,R+1)
              if all(q % j for j in range(2,q))]
        factors = {1: ()}
        for q in qs:
            factors.update({d*q: fs+(q,) for d,fs in factors.items() if d*q <= R})
        def mu(d):
            return (-1)**len(factors[d])
        def g(d):
            return F(3**sum(d % q == 0 for q in qs), d)
        f = {d: prod(F(3,q-3) for q in fs) for d,fs in factors.items()}
        G = sum(f.values())
        y = {s: mu(s)*f[s]/G for s in factors}
        weights = {d: sum(mu(s//d)*y[s] for s in factors if s%d == 0)/g(d)
                   for d in factors}
        assert weights[1] == 1
        for s in factors:
            assert sum(weights[d]*g(d) for d in factors if d%s == 0) == y[s]
        main = sum(weights[d]*weights[t]*g(lcm(d,t))
                   for d in factors for t in factors)
        false_main = sum(weights[d]*weights[t]*g(d)*g(t)
                         for d in factors for t in factors)
        assert main == 1/G and main != false_main
        print("lower", lower, "R", R, "terms", len(factors), "main", main)
    print("Control rejected in all 12 cases: treating common prime factors as independent")


if __name__ == "__main__":
    cover()
    sieve()
