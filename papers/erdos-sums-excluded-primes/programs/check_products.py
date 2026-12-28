"""Finite Euler factors, pole coefficients, and sign tests. Exact arithmetic."""
from fractions import Fraction as Q
from itertools import product
from math import prod, factorial


def require(condition):
    if not condition:
        raise ArithmeticError("identity failed")


def series(primes, s, degree):
    # Scaled product by successively dividing by linear polynomials.
    b = [Q(1)] + [Q(0)]*degree
    for p in primes:
        for m in range(1, degree+1):
            b[m] += Q(2, p**s)*b[m-1]
    return b


def check_products():
    primes = (2, 3, 5, 7, 11)
    cases = missing = unit = 0
    for flags in product((0, 1), repeat=len(primes)):
        allowed = [p for p, flag in zip(primes, flags) if flag]
        odd = [p for p in allowed if p > 2]
        for s in (2, 3, 4):
            raw = [Q(0)]*10
            for exponents in product(range(10), repeat=len(allowed)):
                k = sum(exponents)
                if k <= 9:
                    n = prod(p**j for p, j in zip(allowed, exponents))
                    raw[k] += Q(2**k, n**s)
            b = series(odd, s, 9)
            for k in range(10):
                value = b[k]
                if 2 in allowed:
                    value = sum(b[k-j]*Q(2, 2**s)**j for j in range(k+1))
                    if k:
                        require(value - Q(2, 2**s)**k != raw[k])
                        missing += 1
                require(value == raw[k])
                cases += 1
        # Critical value of the regularized product at w=1.
        value = prod(Q(p-1, p)**2 for p in primes) / prod(1-Q(2,p) for p in odd)
        full = Q(1,4)*prod(Q((p-1)**2, p*(p-2)) for p in primes[1:])
        multiplier = prod(1-Q(2,p) for p in primes[1:] if p not in odd)
        require(value == full*multiplier)
        if multiplier != 1:
            require(value != full)
            unit += 1
    print("Euler coefficients:", cases, "pure-power omissions rejected:", missing)
    print("Critical products:", 32, "unit multipliers rejected:", unit)


def check_signs():
    # H_n - J(n) integrates a positive difference. Test the stated upper
    # estimate at rational points using an upper Taylor polynomial for exp(-v).
    count = 0
    for i in range(1, 21):
        v = Q(i, 20)
        lo = sum((-v)**j / factorial(j) for j in range(8))
        hi = lo + v**8/factorial(8)
        for n in range(2, 21):
            require(lo**n > (1-v)**n)
            require(hi**n - (1-v)**n <= n*hi**(n-1)*v*v/2)
            count += 1
    # Check the sign certificate with two Taylor cutoffs.
    partial = lambda m: sum(Q(20, 3)**i / factorial(i) for i in range(m+1))
    require(partial(20) > 720)
    require(partial(8) < 720)
    print("Harmonic comparison: reversed signs rejected:", count)
    print("Exponential certificate: degree 20 passes, degree 8 insufficient.")


check_products()
check_signs()
