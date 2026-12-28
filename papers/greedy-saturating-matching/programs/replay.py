"""Replay a four-coordinate construction by direct comparison to every restriction."""
from itertools import combinations, product


def accepts(table):
    rows = set(product("01", repeat=4)) - {tuple("1111")}
    used = set()
    for word, domain in table:
        x = tuple(word)
        if x not in rows:
            return False
        samples = [tuple((i, x[i]) for i in coords)
                   for j in range(5) for coords in combinations(range(4), j)]
        chosen = tuple((i, x[i]) for i in domain)
        if chosen not in samples or chosen in used:
            return False
        if any(len(t) < len(chosen) and t not in used for t in samples):
            return False
        rows.remove(x)
        used.add(chosen)
    return not rows


witness = [("0001", ()), ("1001", (0,)), ("0101", (1,)), ("0011", (2,)),
           ("0111", (0,)), ("1011", (1,)), ("1101", (2,)), ("1110", (3,)),
           ("1000", (1, 2)), ("0100", (0, 2)), ("0010", (0, 1)),
           ("0110", (0, 3)), ("1010", (1, 3)), ("1100", (2, 3)),
           ("0000", (0, 1, 2))]
if not accepts(witness):
    raise ValueError("four-cube construction failed")
print("15 rows, cost 3, accepted")
for label, changed in [
    ("unused cheaper singleton", witness[:7] + [("1110", (0, 1))] + witness[8:]),
    ("reused row", witness[:1] + [("0001", (0,))] + witness[2:]),
    ("duplicate sample", witness[:5] + [("1011", (0,))] + witness[6:]),
    ("missing vertex", witness[:7] + [("1111", (3,))] + witness[8:])
]:
    if accepts(changed):
        raise ValueError("accepted a bad assignment")
    print("rejected", label)
