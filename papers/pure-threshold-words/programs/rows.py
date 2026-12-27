"""Finite stress tests for the row argument. Python 3, no dependencies."""
from itertools import product


def require(condition):
    if not condition:
        raise ValueError("test failed")


def rows(h):
    pad = ("", "011011", "01", "011", "0101")[h % 5]
    return ["".join(bits) + pad for bits in
            product(("01011", "01101"), repeat=(h - len(pad)) // 5)]


def witness(h, bits):
    # Initial row = queue in emission order. The supplied input starts after it.
    letters = list(range(h))
    spare = h
    for i, bit in enumerate(bits):
        old = letters[i]
        if bit == "1":
            old, spare = spare, old
        letters.append(old)
    for t in range(h):
        for p in range(1, 3*h + 7):
            r = max(2, (p+h-1)//h)
            if letters[t:t+r] == letters[t+p:t+p+r]:
                return t, p, r
    return None


for h in range(12, 17):
    choices = rows(h)
    for bits in product(choices, repeat=4):
        require(witness(h, "".join(bits)) is None)
    print("h=%d inputs=%d starts=%d periods=1..%d failures=0" %
          (h, len(choices)**4, h, 3*h+6))
    broken = "00" + (choices[0]*4)[2:]
    require(witness(h, broken) == (0, h, 2))
print("Control: 00 at the first two input positions rejected for all five h")

for h in range(639, 10001):
    R = (h+1)//2
    K = 2*h*h
    M = 2*(h+2)
    W = M*(K-R+1) + M*M*(R-1)
    m = (R-6)//5
    require(2*(1 << m) > M*M*(2*K)**2 + W*W)
    require((h+1)*(R+h-1) <= K+1 and h*(2*R-2+h) < K)
    # Minimum coin count over all phases of a row, including wraparound.
    # The shortest count is bounded analytically in the paper.
    if h <= 700:
        padding = (0, 6, 2, 3, 4)[h % 5]
        row = ([0, 0, 1, 0, 0] * ((h-padding)//5) + [0]*padding) * 2
        require(min(sum(row[i:i+R]) for i in range(h)) >= m)
print("Integer bounds: h=639..10000; all window phases: h=639..700")
