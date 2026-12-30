"""Outward rational bounds. Python integers throughout."""
from fractions import Fraction as Q


def log_upper(x):
    # 2 atanh(t), with a geometric bound for the remainder.
    t = Q(x - 1, x + 1)
    return 2 * (sum(t**j / j for j in range(1, 26, 2))
                + t**27 / (27 * (1 - t*t)))


def universal():
    m = 4096
    log_two = log_upper(2)
    total = Q()
    for k in range(1, m + 1):
        a = k.bit_length() - 1
        log_k = a * log_two + log_upper(Q(k, 2**a))
        term = (2 - Q(1, k) + log_k) / k**2
        total += Q(1 + (10**16 * term) // 1, 10**16)
    total += (3 + 12 * log_two) / m
    assert total < Q('3.02536')
    print("Upper series through 4096 plus integral tail < 3.02536")


def binary():
    cutoff = 5000
    unit = 10**20
    d = [0] + [2 * unit // (4*i*i - 1) for i in range(1, 2*cutoff+1)]
    low = unit
    error = 0
    terms = 0
    for k in range(2, cutoff+1):
        for n in range(k, cutoff+1, k):
            r = n // k
            fixed = (1+r)*d[n] + r*d[n+k] - (1+2*r)
            for j in range(1, k):
                numerator = fixed - (1+r)*d[n+j] - r*d[n+k-j]
                low += numerator // j
            error += (k-1) * (3+4*r)
            terms += k-1
    c = 1 + Q(1, 2*cutoff+1)
    tail = Q(5, 3) * (c**3 + Q(3, 2)*c**4) / cutoff
    high = Q(low+error, unit) + tail
    assert Q('1.57626') < Q(low, unit) < high < Q('1.57710')
    print("Binary triples with kr <= 5000:", terms)
    print("Lower numerator including baseline, denominator 10^20:", low)
    print("Rounding allowance in units of 10^-20:", error)
    print("Certified binary interval: (1.57626, 1.57710)")


if __name__ == "__main__":
    universal()
    binary()
