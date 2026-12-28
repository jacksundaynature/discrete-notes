"""Direct finite checks. Each 'reject' test must raise its own AssertionError."""
from itertools import combinations, product


def sets(a):
    return ({i + j for i, j in product(a, repeat=2)},
            {i - j for i, j in product(a, repeat=2)})


def check(condition):
    if not condition:
        raise AssertionError("unexpected result")


def reject(name, condition):
    try:
        check(condition)
    except AssertionError:
        print("rejected:", name)
        return
    raise RuntimeError("control escaped: " + name)


fib = [0, 1]
while fib[-1] <= 233:
    fib.append(sum(fib[-2:]))
F = set(fib)
a = {1, 2, 3, 5, 8, 9, 13, 15, 16}
s, d = sets(a)
check(a - F == {9, 15, 16})
check(s == set(range(2, 33)) - {27})
check(d == set(range(-15, 16)) - {-9, 9})
print("witness", len(s), len(d))
reject("maximum at most five", len(a & F) <= 5)
for extra in [0, 21]:
    sums, diffs = sets(a | {extra})
    print("adjoin", extra, len(sums), len(diffs))
    reject("extension is MSTD", len(sums) > len(diffs))

# One repeated sum can account for four old distances.
b = {0, 2, 3, 5, 13, 55, 233}
x = -8
s, d = sets(b)
j = sum(x + u in s for u in b)
c = len(b) * (len(b) + 1) // 2 - len(s)
old = {u for u in b if x - u in d}
check(b <= F and x not in F and (j, c, old) == (1, 1, {0, 2, 3, 5}))
reject("old endpoint count at most 2j+c", len(old) <= 2*j+c)

# Capping the first index at 2 shifts (F3,F4) to (F2,F3).
reject("first-index cap 2 preserves the midpoint test", (0+2 == 1+1) == (0+3 == 2+2))

# A mixed equality of fresh distances with seven distinct core inputs.
core = {1, 2, 3, 5, 8, 55, 89}
sums, diffs = sets(core)
triple = 1 + 2 - 3
midpoint = (5 + 89) // 2
check(core <= F and triple not in core and midpoint not in core)
check(all(midpoint + a not in sums for a in core))
check(abs(triple - 8) == abs(midpoint - 55) == 8 and 8 not in diffs)
print("mixed comparison", triple, midpoint, abs(triple - 8))

# Direct enumeration, using no filters or index compression.
domain = set(range(-8, 35))
for k in range(6, 10):
    total = wins = 0
    for core in combinations(sorted(domain & F), k):
        for w in combinations(sorted(domain - F), 3):
            plus, minus = sets(core + w)
            total += 1
            if len(plus) > len(minus):
                wins += 1
                if k >= 7:
                    raise AssertionError((core, w))
    print("box", k, total, wins)
    check((wins > 0) == (k == 6))
