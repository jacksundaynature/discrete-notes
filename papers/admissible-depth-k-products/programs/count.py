"""Compare the exact tree with the cyclicity test on every integer."""
from array import array
from math import gcd, prod

primes = [2, 3, 5, 7, 11, 13]
cases = [(k, prod(primes[:k]) * base**k)
         for base, last in [(2, 6), (3, 5)] for k in range(2, last + 1)]
limit = max(bound for k, bound in cases)
phi = array("I", range(limit + 1))
omega = bytearray(limit + 1)
for p in range(2, limit + 1):
    if phi[p] == p:
        for n in range(p, limit + 1, p):
            phi[n] -= phi[n] // p
            omega[n] += 1


def nodes(k, bound, ignore_double=False):
    def visit(prefix, product):
        left = k - len(prefix)
        if left == 0:
            yield product
            return
        q = prefix[-1] + 1 if prefix else 3
        while product * q**left <= bound:
            if phi[q] == q - 1 and all(
                    (q - 1) % p or (ignore_double and q == 2*p + 1)
                    for p in prefix):
                yield from visit(prefix + [q], product*q)
            q += 1
    return sorted(visit([], 1))


def require_equal(actual, expected):
    if actual != expected:
        raise ValueError("different lists")


def reject(actual, expected):
    try:
        require_equal(actual, expected)
    except ValueError:
        print("rejected extra products", sorted(set(actual) - set(expected)))
        return
    raise RuntimeError("control accepted")


print("k bound total with_3 with_3_and_5")
for k, bound in cases:
    direct = [n for n in range(1, bound + 1)
              if omega[n] == k and gcd(n, phi[n]) == 1]
    require_equal(nodes(k, bound), direct)
    print(k, bound, len(direct), sum(n % 3 == 0 for n in direct),
          sum(n % 15 == 0 for n in direct))
    if (k, bound) == (3, 810):
        print("multiples of 3", [n for n in direct if n % 3 == 0])
    if (k, bound) == (2, 24):
        reject(nodes(k, bound, True), direct)
        reject(nodes(k, bound + 9), direct)
