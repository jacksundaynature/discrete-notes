"""Compare the two summands separately using integer arithmetic."""
from math import comb
from functools import lru_cache


@lru_cache(None)
def associated(n, k):
    if n == 0:
        return int(k == 0)
    if k <= 0 or 2*k > n:
        return 0
    return k*associated(n-1, k) + (n-1)*associated(n-2, k-1)


def choose(a, b):
    return comb(a, b) if 0 <= b <= a else 0


def check(limit):
    row = [1]
    shifted = omitted = pairs = 0
    for m in range(limit+1):
        for r in range(-2, m+1):
            n, b = 2*m+1-r, m+1-r
            first, second = associated(n, b), associated(n-1, b-1)
            def count(s):
                return sum(e*choose(m-j-1, s) for j, e in enumerate(row))
            lhs = sum(e*choose(m-j, r) for j, e in enumerate(row))
            assert lhs == first + second
            if m:
                assert (count(r-1), count(r)) == (first, second)
            if r >= 0:
                pairs += 1
                shifted += count(r) != lhs
                omitted += first != lhs
            if (n, b) == (7, 3):
                assert (row, lhs, first, second) == ([1, 22, 58, 24, 0], 130, 105, 25)
                print('example', row, lhs, first, second)
        prev = [0] + row + [0]
        row = [(j+1)*prev[j+1] + (2*m+1-j)*prev[j] for j in range(m+2)]
    print('order 0..%d, r=-2..m, cases %d' % (limit, pairs+2*(limit+1)))
    print('controls on r=0..m:', pairs, 'shifted failures', shifted, 'omitted failures', omitted)
    assert (pairs, shifted, omitted) == (861, 821, 821)


if __name__ == '__main__':
    check(40)
