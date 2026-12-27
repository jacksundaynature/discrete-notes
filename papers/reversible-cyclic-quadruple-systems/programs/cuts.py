"""Exclude both ranges of a hypothetical one-edge boundary."""
from math import factorial, gcd, prod


def small():
    # Keep the full product. The trace of the matrix power is Lucas(n).
    f, g = 0, 1
    tests = 0
    for n in range(1, 2001):
        f, g = g, f + g
        if n % 6 != 3:
            continue
        trace = 2*g - f
        product = prod(i*(n-i)-1 for i in range(1, n))
        d = gcd(trace - n*f, product - 1)
        assert d > 0
        base = factorial(2*n + 6)
        while d != 1:
            common = gcd(d, base)
            assert common > 1, (n, d)
            d //= common
        tests += 1
    print("small lengths", tests)


def large():
    # All possible prime divisors greater than 1 are at most 3999**2/8.
    bound = 3999**2 // 8
    divisor = [0] * (bound+1)
    for i in range(2, bound+1):
        if divisor[i] == 0:
            for j in range(i, bound+1, i):
                divisor[j] = i
    count = 0
    worst = 0
    for u in range(3, 2000):
        for w in range(1, 4000-2*u, 2):
            m = 2*u + w
            if m % 12 not in (1, 5):
                continue
            value = u*w - 2
            while value > 1:
                p = divisor[value]
                while value % p == 0:
                    value //= p
                n = (p-m)//2
                if p % 12 not in (7, 11) or n <= 2000 or n % 6 != 3:
                    continue
                count += 1
                # Y consists of [u+1,u+n] and [p-u-n+1,p-u].
                # Scan from the low end until membership differs.
                for x in range(1, 13):
                    y = pow(x, -1, p)
                    if (u < x <= u+n or p-u-n < x <= p-u) != (
                            u < y <= u+n or p-u-n < y <= p-u):
                        worst = max(worst, x)
                        break
                else:
                    raise AssertionError((p, u, n))
    print("large candidates", count, "largest first witness", worst)


def control():
    p = 71
    z = set(range(6, 15)) | set(range(58, 67))
    assert z == {pow(x, -1, p) for x in z} == {(1-x) % p for x in z}
    assert len(z ^ {-x % p for x in z}) == 4
    roots = sorted(x for x in z if (x*x+x-1) % p == 0)
    assert roots and (2*55 - 10*34) % p != 0
    print("loop control p=71, roots in Y", roots)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    small()
    large()
    control()
