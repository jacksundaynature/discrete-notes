"""Rational certificates. Parameters are ordered as zero, plus, minus."""
from fractions import Fraction as F


def bracket(plus):
    def G(t):
        return (1 + 9*t**25)/10
    a, b, r = F(3, 20), F(7, 25), F(2, 5)
    return G(1-r*b) < a and G(1-plus-r*a) > b


def contracts(delta):
    d, pi = 25, F(9, 10)
    main = pi*(pi+delta)**(d-1) * d**d / (d+1)**(d-1)
    budget = 1 - delta*(d*pi)**2
    return budget > 0 and main**(d+1) < budget**d


def scalar_check():
    pi = F(849,1000)
    threshold = F(8**6,7**7)
    def excess(zero):
        return zero*pi*(1-F(1,100000)-(1-pi)*zero)**6-threshold
    assert excess(F(946,1000)) > 0 > excess(F(9999,10000))
    print("Scalar degree-seven signs passed")


def binary(zero, plus, minus):
    if zero + plus + minus != 200:
        return False
    q, a, b = (F(x, 200) for x in (zero, plus, minus))

    def step(x):
        i, j, k, l = x
        return ((b + q*(1-i) + a*(1-j))**2,
                (b + q*(1-k) + a*(1-l))**2,
                (b*(1-i) + q*(1-j))**2,
                (b*(1-k) + q*(1-l))**2)

    low = tuple(F(t, 100000) for t in (32298, 89701, 889, 33477))
    high = tuple(F(t, 100000) for t in (36298, 89720, 899, 33487))
    left = step(step(low))
    right = step(step(high))
    if not all(0 <= l < x < y < r <= 1
               for l, x, y, r in zip(left, low, high, right)):
        return False
    print("Binary lower slack times 10^18:", *(int((x-l)*10**18) for x,l in zip(low,left)))
    print("Binary upper slack times 10^18:", *(int((r-y)*10**18) for r,y in zip(right,high)))
    print("Draw bounds times 10^5:", *(int((y-x)*10**5) for x,y in zip(low,high)))
    return True


def clears(m):
    q = F(m, 1000)
    return 4*q*q < 3


def mixed():
    q = F(173, 200)
    lo, hi = F(33, 100), F(34, 100)
    assert q*q*(1-lo)**2 > lo and q*q*(1-hi)**2 < hi
    c = q + (1-q)*(1-hi)
    assert c > q**3
    x = 0
    floors = []
    for _ in range(8):
        n = int(1000*(c-q**3*(1-x)**2)**2)
        floors.append(n)
        x = F(n, 1000)
    assert x >= F(4, 5) and 4*q**3/5 < 1
    print("Mixed-state lower bounds times 1000:", *floors)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    assert bracket(F(1,1000)) and contracts(F(1,2500))
    print("Interior bracket and contraction passed")
    for d in range(2, 9):
        feasible = (d+1)**(d-1) < (d-1)**d
        assert feasible == (d >= 7)
    print("Degree comparison for 2 through 8 passed")
    scalar_check()
    assert binary(171,27,2) and clears(865)
    mixed()
    assert not bracket(F(1,100))
    assert not contracts(F(1,500))
    assert not binary(173,27,0)
    assert not clears(867)
    print("Rejected four controls: larger plus mass, loose contraction, boundary witness, larger safe mass")
