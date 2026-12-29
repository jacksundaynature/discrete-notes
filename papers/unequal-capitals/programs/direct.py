"""Check the target-four example by rational one-child outcome probabilities."""
from fractions import Fraction as F


def matrix(numbers):
    return [[F(n, 100000) for n in row] for row in numbers]


a = matrix([[29829, 31485, 34606], [25363, 29491, 32943], [619, 24939, 29033]])
b = matrix([[30059, 33934, 90798], [28162, 29877, 34313], [24695, 25974, 29117]])


def evaluate(x, i, j):
    def opponent_wins(delta):
        capital = i + delta
        if capital == 0:
            return 1
        if capital == 4:
            return 0
        return 1 - x[j-1][capital-1]

    t = (opponent_wins(-1) + 48*opponent_wins(0) + opponent_wins(1))/50
    return (3*t**2 + 2*t**20)/5


def check(left, right):
    slack_a, slack_b = [], []
    for i in range(1, 4):
        for j in range(1, 4):
            slack_a.append(left[i-1][j-1] - evaluate(right, i, j))
            slack_b.append(evaluate(left, i, j) - right[i-1][j-1])
    return min(slack_a), min(slack_b)


s, t = check(a, b)
if s <= F(9, 10**7) or t <= F(35, 10**7):
    raise ValueError("insufficient slack")
print("inner margins in units of 1e-9, rounded down:", int(s*10**9), int(t*10**9))
lower = b[1][0] - a[1][0]
lo = [[F(0)]*3]*3
hi = [[F(1)]*3]*3
scale = 10**10
for _ in range(600):
    next_lo, next_hi = [], []
    for i in range(1, 4):
        next_lo.append([F(int(scale*evaluate(hi, i, j)), scale) for j in range(1, 4)])
        next_hi.append([1-F(int(scale*(1-evaluate(lo, i, j))), scale) for j in range(1, 4)])
    lo, hi = next_lo, next_hi
upper = hi[0][1]-lo[0][1]
if not upper < F(2461, 100000) < lower:
    raise ValueError("insufficient separation")
print("d12 upper bound", upper, "d21 lower bound", lower)
bad = [[v-F(1, 200) for v in row] for row in a]
if check(bad, b)[0] >= 0:
    raise ValueError("invalid certificate accepted")
print("shift by -1/200 rejected")
