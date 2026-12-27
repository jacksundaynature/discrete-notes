"""Exact arithmetic for the decimation and the compressed columns."""
from itertools import combinations_with_replacement, product


def counts(word, lag):
    # Accumulate directly in Z[w], where w^2 = -1-w.
    a = b = 0
    for i, char in enumerate(word):
        diff = (int(char) - int(word[(i + lag) % len(word)])) % 3
        a += (1, 0, -1)[diff]
        b += (0, 1, -1)[diff]
    return a, b


def require(condition):
    if not condition:
        raise ValueError("certificate or control failed")


def valid(x, y):
    for lag in range(1, len(x)):
        a, b = counts(x, lag)
        c, d = counts(y, lag)
        if (a + c, b + d) != (-2, 0):
            return False
    return True


word = "02100020121200021210200012021221111112212"
require(len(word) == 41 and [word.count(c) for c in "012"] == [13, 14, 14])
partner = "".join(word[3*j % 41] for j in range(41))
require(partner == "00220210122111200101002111221012022002112")
require(valid(word, partner))
for value in (5, -7, -1):
    print(value, [s for s in range(1, 21) if counts(word, s) == (value, 0)])
require(not valid(word, word))
changes = 0
for x, y in ((word, partner), (partner, word)):
    for j, old in enumerate(x):
        for digit in "012":
            if digit != old:
                require(not valid(x[:j] + digit + x[j+1:], y))
                changes += 1
print("40 lags passed, duplicate rejected, mutations rejected", changes)

columns = ["".join(p) for p in combinations_with_replacement("012", 2)]
residue = {c: sum(3**int(d) for d in c) % 13 for c in columns}
require(len(set(residue.values())) == 6)
require(next(k for k in range(1, 19) if pow(13, k, 19) == 1) == 18)
print("columns", sorted(residue.items()))
for u in (5, 8):
    allowed = [(p, q) for p, q in product(columns, repeat=2)
               if (residue[p] - 2 + u*(residue[q] - 2)) % 13 == 0]
    require(len(allowed) == 3)
    require(all((p if u == 5 else q).count("2") % 2 == 0 for p, q in allowed))
    print(u, allowed)
