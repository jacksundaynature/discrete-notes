"""Stand-alone checker (no SAT, no shared code): explicit words and the rotation colouring."""
import sys
from fractions import Fraction as F
from math import ceil

def ok(k, w):
    """w[1..N]: R,B sum-free and no x+y+(k-2)z=t entirely green."""
    N = len(w) - 1
    for x in range(1, N + 1):
        for y in range(x, N + 1 - x):
            if w[x] == w[y] == w[x + y] and w[x] != "G":
                return False
            if w[x] == w[y] == "G":
                for z in range(1, (N - x - y) // (k - 2) + 1):
                    if w[z] == "G" and w[x + y + (k - 2) * z] == "G":
                        return False
    return True

def colour(theta):
    theta %= 1
    if theta >= F(5, 6) or theta < F(1, 6):
        return "G"
    if F(1, 3) <= theta < F(2, 3):
        return "R"
    return "B"

def alpha(k):
    j = ceil(F(k - 2, 12) - F(1, 2))
    return F(2 * j + 1, 2 * (k - 2))

def rotation(k, N, a):
    return " " + "".join(colour(n * a) for n in range(1, N + 1))

if __name__ == "__main__":
    S = lambda k: 9 * k - (5 if k % 5 == 1 else 4)
    seen = []
    for line in open(sys.argv[1]):
        k, w = int(line.split()[0]), line.split()[1]
        assert len(w) == S(k) and ok(k, " " + w), k
        seen.append(k)
    print("words of length S_k verified for k =", seen)
    for k in range(50, 241):
        a = alpha(k)
        assert F(1, 12) <= a < F(5, 48)
        assert ok(k, rotation(k, 10 * k - 19, a)), k
    print("rotation colouring of [10k-19] verified for 50<=k<=240")
    # controls: things that must fail
    k = 60
    assert not ok(k, rotation(k, 10 * k - 19, F(1, 12) - F(1, 100)))
    assert not ok(k, rotation(k, 10 * k - 19, alpha(k) + F(1, 2 * (k - 2))))
    w = list(rotation(k, S(k), alpha(k))); w[2] = "B" if w[2] != "B" else "R"
    assert not ok(k, "".join(w))
    print("controls: wrong window, (k-2)alpha=0 mod 1, one recoloured point all rejected")
